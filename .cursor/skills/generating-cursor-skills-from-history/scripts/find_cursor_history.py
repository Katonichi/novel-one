#!/usr/bin/env python3
"""Locate likely Cursor local history databases.

Searches common Cursor data directories for state.vscdb files and prints a compact report.
This is a discovery helper, not a parser.
"""

from __future__ import annotations

import argparse
import os
import platform
from pathlib import Path
from typing import Iterable


def candidate_roots() -> list[Path]:
    home = Path.home()
    roots: list[Path] = []

    appdata = os.environ.get("APPDATA")
    if appdata:
        roots.append(Path(appdata) / "Cursor" / "User")

    roots.append(home / "Library" / "Application Support" / "Cursor" / "User")
    roots.append(home / ".config" / "Cursor" / "User")

    seen: set[Path] = set()
    unique: list[Path] = []
    for root in roots:
        if root not in seen:
            seen.add(root)
            unique.append(root)
    return unique


def find_state_dbs(roots: Iterable[Path]) -> list[Path]:
    matches: list[Path] = []
    for root in roots:
        if not root.exists():
            continue
        for path in root.rglob("state.vscdb"):
            matches.append(path)
    return sorted(matches)


def format_scope(path: Path) -> str:
    s = str(path)
    if "workspaceStorage" in s:
        return "workspace"
    if "globalStorage" in s:
        return "global"
    return "unknown"


def main() -> int:
    parser = argparse.ArgumentParser(description="Find likely Cursor history databases")
    parser.add_argument("--show-missing", action="store_true", help="Show roots even if they do not exist")
    args = parser.parse_args()

    roots = candidate_roots()
    print(f"Platform: {platform.system()}")
    print("Candidate roots:")
    for root in roots:
        suffix = " [missing]" if not root.exists() else ""
        if args.show_missing or root.exists():
            print(f"- {root}{suffix}")

    matches = find_state_dbs(roots)
    print("\nFound databases:")
    if not matches:
        print("- none")
        return 0

    for path in matches:
        try:
            size = path.stat().st_size
        except OSError:
            size = -1
        print(f"- {path} | scope={format_scope(path)} | bytes={size}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
