#!/usr/bin/env python3
"""Normalize exported Cursor chat markdown files into JSONL sessions.

This parser is intentionally forgiving. It preserves the full markdown body while also
trying to infer a title and timestamp from the file name or front matter-like lines.
"""

from __future__ import annotations

import argparse
import json
import re
from pathlib import Path
from typing import Iterable

TITLE_RE = re.compile(r"^#\s+(.+?)\s*$", re.MULTILINE)
DATE_RE = re.compile(r"(20\d{2}[-_/]\d{2}[-_/]\d{2})")


def iter_markdown_files(paths: Iterable[str]) -> list[Path]:
    found: list[Path] = []
    for raw in paths:
        path = Path(raw).expanduser()
        if path.is_dir():
            found.extend(sorted(path.rglob("*.md")))
            found.extend(sorted(path.rglob("*.markdown")))
        elif path.is_file():
            found.append(path)
    # de-dup while preserving order
    seen: set[Path] = set()
    unique: list[Path] = []
    for path in found:
        if path not in seen:
            seen.add(path)
            unique.append(path)
    return unique


def infer_title(text: str, path: Path) -> str:
    m = TITLE_RE.search(text)
    if m:
        return m.group(1).strip()
    stem = path.stem.replace("_", " ").replace("-", " ").strip()
    return stem or "untitled cursor chat"


def infer_date(text: str, path: Path) -> str | None:
    for source in (path.name, text[:1000]):
        m = DATE_RE.search(source)
        if m:
            return m.group(1).replace("_", "-").replace("/", "-")
    return None


def main() -> int:
    parser = argparse.ArgumentParser(description="Normalize exported Cursor chat markdown files")
    parser.add_argument("paths", nargs="+", help="Markdown files or directories")
    parser.add_argument("--output", required=True, help="Output JSONL path")
    args = parser.parse_args()

    files = iter_markdown_files(args.paths)
    out_path = Path(args.output).expanduser()
    out_path.parent.mkdir(parents=True, exist_ok=True)

    count = 0
    with out_path.open("w", encoding="utf-8") as out:
        for path in files:
            try:
                text = path.read_text(encoding="utf-8")
            except UnicodeDecodeError:
                text = path.read_text(encoding="utf-8", errors="replace")

            record = {
                "source": "cursor-export-markdown",
                "file": str(path),
                "session_id": path.stem,
                "title": infer_title(text, path),
                "date": infer_date(text, path),
                "text": text,
                "char_count": len(text),
            }
            out.write(json.dumps(record, ensure_ascii=False) + "\n")
            count += 1

    print(f"Wrote {count} sessions to {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
