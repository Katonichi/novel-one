#!/usr/bin/env python3
"""Best-effort extraction of Cursor chat-like records from a local SQLite database.

The schema used by Cursor can vary. This script avoids hard-coding one layout and instead:
1. inspects tables and text-like columns
2. searches for chat-related keywords in row payloads
3. emits JSONL records that are easier to inspect downstream

It is meant for mining and triage, not perfect reconstruction.
"""

from __future__ import annotations

import argparse
import json
import sqlite3
from pathlib import Path
from typing import Any, Iterable

KEYWORDS = (
    "chat",
    "aichat",
    "composer",
    "prompt",
    "message",
    "bubble",
    "agent",
)


def iter_tables(conn: sqlite3.Connection) -> list[str]:
    cur = conn.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name")
    return [row[0] for row in cur.fetchall()]


def table_columns(conn: sqlite3.Connection, table: str) -> list[str]:
    cur = conn.execute(f"PRAGMA table_info({json.dumps(table)})")
    return [row[1] for row in cur.fetchall()]


def stringify(value: Any) -> str:
    if value is None:
        return ""
    if isinstance(value, bytes):
        try:
            return value.decode("utf-8", errors="replace")
        except Exception:
            return repr(value)
    return str(value)


def row_matches(text: str) -> bool:
    lowered = text.lower()
    return any(keyword in lowered for keyword in KEYWORDS)


def main() -> int:
    parser = argparse.ArgumentParser(description="Extract likely Cursor chat records from SQLite")
    parser.add_argument("db", help="Path to state.vscdb or another Cursor SQLite database")
    parser.add_argument("--output", required=True, help="Output JSONL path")
    parser.add_argument("--limit-per-table", type=int, default=500, help="Maximum matching rows per table")
    args = parser.parse_args()

    db_path = Path(args.db).expanduser()
    out_path = Path(args.output).expanduser()
    out_path.parent.mkdir(parents=True, exist_ok=True)

    conn = sqlite3.connect(str(db_path))
    conn.row_factory = sqlite3.Row

    total = 0
    summaries: list[dict[str, Any]] = []

    with out_path.open("w", encoding="utf-8") as out:
        for table in iter_tables(conn):
            columns = table_columns(conn, table)
            if not columns:
                continue

            col_expr = ", ".join([f'"{c}"' for c in columns])
            try:
                cur = conn.execute(f"SELECT rowid, {col_expr} FROM \"{table}\"")
            except sqlite3.Error:
                continue

            matched = 0
            scanned = 0
            for row in cur:
                scanned += 1
                payload_map = {col: stringify(row[col]) for col in columns}
                joined = "\n".join(f"{k}: {v}" for k, v in payload_map.items())
                if not row_matches(joined):
                    continue

                record = {
                    "source": "cursor-local-sqlite",
                    "db": str(db_path),
                    "table": table,
                    "rowid": row["rowid"],
                    "session_id": f"{table}:{row['rowid']}",
                    "title": f"{table}:{row['rowid']}",
                    "text": joined,
                }
                out.write(json.dumps(record, ensure_ascii=False) + "\n")
                matched += 1
                total += 1
                if matched >= args.limit_per_table:
                    break

            if matched:
                summaries.append({"table": table, "matched": matched, "scanned": scanned})

    print(f"Wrote {total} extracted records to {out_path}")
    if summaries:
        print("Summary by table:")
        for item in summaries:
            print(f"- {item['table']}: matched={item['matched']} scanned={item['scanned']}")
    else:
        print("No matching records found. Try a different database or exported Markdown chats.")

    conn.close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
