#!/usr/bin/env python3
"""Filter normalized Cursor session JSONL by date range or keyword."""

from __future__ import annotations

import argparse
import json
from datetime import datetime, timedelta
from pathlib import Path


def parse_date(value: str) -> datetime | None:
    for fmt in ("%Y-%m-%d", "%Y_%m_%d"):
        try:
            return datetime.strptime(value, fmt)
        except ValueError:
            continue
    return None


def main() -> int:
    parser = argparse.ArgumentParser(description="Filter normalized Cursor session JSONL")
    parser.add_argument("input", help="Input JSONL file")
    parser.add_argument("--output", help="Output JSONL file; defaults to stdout")
    parser.add_argument("--days", type=int, default=None, help="Keep only the last N days based on record date")
    parser.add_argument("--keyword", action="append", default=[], help="Keyword that must appear in title or text")
    args = parser.parse_args()

    cutoff = None
    if args.days is not None:
        cutoff = datetime.now() - timedelta(days=args.days)

    input_path = Path(args.input).expanduser()
    out_fh = open(args.output, "w", encoding="utf-8") if args.output else None

    kept = 0
    total = 0
    try:
        with input_path.open("r", encoding="utf-8") as fh:
            for line in fh:
                line = line.strip()
                if not line:
                    continue
                total += 1
                record = json.loads(line)

                if cutoff is not None:
                    raw_date = record.get("date")
                    if raw_date:
                        dt = parse_date(raw_date)
                        if dt and dt < cutoff:
                            continue

                haystack = f"{record.get('title', '')}\n{record.get('text', '')}".lower()
                if args.keyword and not all(k.lower() in haystack for k in args.keyword):
                    continue

                payload = json.dumps(record, ensure_ascii=False)
                if out_fh:
                    out_fh.write(payload + "\n")
                else:
                    print(payload)
                kept += 1
    finally:
        if out_fh:
            out_fh.close()

    target = args.output or "stdout"
    print(f"Kept {kept} of {total} records -> {target}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
