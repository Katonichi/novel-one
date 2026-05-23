#!/usr/bin/env python3
"""Automated collection path: local SQLite -> JSONL -> Markdown files.

This does NOT press Cursor's UI "Export chat" (no public API for that).
It mirrors the goal of "having Markdown to normalize" by generating .md files
from extract_cursor_sqlite.py output, then you can run normalize_cursor_exports.py.

Typical chain:
  python auto_collect_cursor_history.py --jsonl-out /tmp/h.jsonl --md-out /tmp/md
  python normalize_cursor_exports.py /tmp/md --output /tmp/h.normalized.jsonl
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path


def candidate_roots() -> list[Path]:
    import os

    home = Path.home()
    roots: list[Path] = []
    appdata = os.environ.get("APPDATA")
    if appdata:
        roots.append(Path(appdata) / "Cursor" / "User")
    roots.append(home / "Library" / "Application Support" / "Cursor" / "User")
    roots.append(home / ".config" / "Cursor" / "User")
    seen: set[Path] = set()
    out: list[Path] = []
    for r in roots:
        if r not in seen:
            seen.add(r)
            out.append(r)
    return out


def find_workspace_state_dbs() -> list[Path]:
    found: list[Path] = []
    for root in candidate_roots():
        if not root.exists():
            continue
        ws = root / "workspaceStorage"
        if not ws.is_dir():
            continue
        for path in ws.rglob("state.vscdb"):
            found.append(path)
    return found


def find_all_state_dbs() -> list[Path]:
    found: list[Path] = []
    for root in candidate_roots():
        if not root.exists():
            continue
        for path in root.rglob("state.vscdb"):
            found.append(path)
    return found


def pick_default_db(prefer_workspace: bool) -> Path | None:
    dbs = find_workspace_state_dbs() if prefer_workspace else find_all_state_dbs()
    if not dbs and prefer_workspace:
        dbs = find_all_state_dbs()
    if not dbs:
        return None
    dbs.sort(key=lambda p: p.stat().st_mtime, reverse=True)
    return dbs[0]


def safe_filename(name: str, max_len: int = 80) -> str:
    s = re.sub(r'[<>:"/\\|?*\n\r\t]', "_", name).strip()
    s = s[:max_len] if len(s) > max_len else s
    return s or "session"


def jsonl_to_markdown(jsonl_path: Path, md_dir: Path) -> int:
    md_dir.mkdir(parents=True, exist_ok=True)
    count = 0
    used: set[str] = set()
    with jsonl_path.open(encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            rec = json.loads(line)
            base = safe_filename(str(rec.get("session_id", f"row{count}")))
            name = base
            n = 0
            while name in used:
                n += 1
                name = f"{base}_{n}"
            used.add(name)
            title = str(rec.get("title", name)).replace("\n", " ")
            text = str(rec.get("text", ""))
            body = f"# {title}\n\n{text}"
            (md_dir / f"{name}.md").write_text(body, encoding="utf-8")
            count += 1
    return count


def main() -> int:
    script_dir = Path(__file__).resolve().parent
    parser = argparse.ArgumentParser(
        description="Auto: pick Cursor workspace DB, extract JSONL, emit Markdown for normalize_cursor_exports.py"
    )
    parser.add_argument(
        "--db",
        help="Path to state.vscdb (if omitted, pick newest under workspaceStorage)",
    )
    parser.add_argument(
        "--jsonl-out",
        required=True,
        help="Intermediate JSONL from extract_cursor_sqlite.py",
    )
    parser.add_argument(
        "--md-out",
        required=True,
        help="Directory to write generated .md files",
    )
    parser.add_argument(
        "--no-prefer-workspace",
        action="store_true",
        help="When auto-picking DB, do not filter to workspaceStorage paths",
    )
    parser.add_argument(
        "--list-dbs",
        action="store_true",
        help="Print candidate workspace state.vscdb paths and exit",
    )
    args = parser.parse_args()

    if args.list_dbs:
        dbs = find_workspace_state_dbs()
        label = "workspaceStorage"
        if not dbs:
            dbs = find_all_state_dbs()
            label = "all User tree"
        if not dbs:
            print("No state.vscdb files found under Cursor User directories.")
            return 1
        dbs.sort(key=lambda p: p.stat().st_mtime, reverse=True)
        print(f"({label}, newest first)")
        for p in dbs:
            print(p)
        return 0

    db_path: Path | None
    if args.db:
        db_path = Path(args.db).expanduser()
    else:
        db_path = pick_default_db(prefer_workspace=not args.no_prefer_workspace)

    if not db_path or not db_path.is_file():
        print("ERROR: No database found. Pass --db or run with --list-dbs.", file=sys.stderr)
        return 1

    jsonl_path = Path(args.jsonl_out).expanduser()
    md_dir = Path(args.md_out).expanduser()

    extract_script = script_dir / "extract_cursor_sqlite.py"
    cmd = [sys.executable, str(extract_script), str(db_path), "--output", str(jsonl_path)]
    print("Running:", " ".join(cmd))
    subprocess.run(cmd, check=True)

    n = jsonl_to_markdown(jsonl_path, md_dir)
    print(f"Wrote {n} markdown file(s) under {md_dir}")
    print(f"Next: python normalize_cursor_exports.py {md_dir} --output <normalized.jsonl>")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
