#!/usr/bin/env python3
"""
count_chars.py — novel-one スキル用 文字数カウントスクリプト

Markdown ファイルの文字数を計測し、JSON 形式で標準出力に返す。
novel-one スキルの Phase 7 にて各章の文字数確認に使用する。

使用方法:
    python scripts/count_chars.py <file1.md> [file2.md ...]
    python scripts/count_chars.py output/chapter-01.md
    python scripts/count_chars.py output/chapter-*.md

出力形式（JSON）:
    {
        "files": [
            {
                "file": "output/chapter-01.md",
                "chars_total": 4218,
                "chars_no_space": 3891,
                "lines": 120,
                "ok": true,
                "note": "✅ 最低文字数（3,500字）をクリア"
            }
        ],
        "summary": {
            "total_chars": 4218,
            "total_chars_no_space": 3891,
            "file_count": 1
        }
    }
"""

import sys
import json
import re
import os

# Windows環境での日本語出力対応
if sys.stdout.encoding and sys.stdout.encoding.lower() in ("cp932", "shift_jis", "mbcs"):
    sys.stdout.reconfigure(encoding="utf-8")
if sys.stderr.encoding and sys.stderr.encoding.lower() in ("cp932", "shift_jis", "mbcs"):
    sys.stderr.reconfigure(encoding="utf-8")

MIN_CHARS = 3500


def strip_markdown(text: str) -> str:
    """Markdown 記法を除去して本文テキストを返す。"""
    # コードブロック除去
    text = re.sub(r"```[\s\S]*?```", "", text)
    text = re.sub(r"`[^`]+`", "", text)
    # 見出し記号除去
    text = re.sub(r"^#{1,6}\s+", "", text, flags=re.MULTILINE)
    # リンク・画像除去
    text = re.sub(r"!\[.*?\]\(.*?\)", "", text)
    text = re.sub(r"\[.*?\]\(.*?\)", "", text)
    # 強調記号除去
    text = re.sub(r"[*_]{1,3}(.*?)[*_]{1,3}", r"\1", text)
    # 水平線除去
    text = re.sub(r"^[-*_]{3,}\s*$", "", text, flags=re.MULTILINE)
    # HTML タグ除去
    text = re.sub(r"<[^>]+>", "", text)
    # 先頭・末尾の空白除去
    text = text.strip()
    return text


def count_file(filepath: str) -> dict:
    """1ファイルの文字数を計測して dict を返す。"""
    if not os.path.isfile(filepath):
        print(f"Error: ファイルが見つかりません: {filepath}", file=sys.stderr)
        sys.exit(1)

    try:
        with open(filepath, encoding="utf-8") as f:
            raw = f.read()
    except Exception as e:
        print(f"Error: ファイル読み込みに失敗しました: {filepath} — {e}", file=sys.stderr)
        sys.exit(1)

    text = strip_markdown(raw)
    chars_total = len(text)
    chars_no_space = len(re.sub(r"\s", "", text))
    lines = len(raw.splitlines())

    ok = chars_no_space >= MIN_CHARS
    if ok:
        note = f"✅ 最低文字数（{MIN_CHARS:,}字）をクリア"
    else:
        diff = MIN_CHARS - chars_no_space
        note = f"⚠️  最低文字数（{MIN_CHARS:,}字）に {diff:,}字 不足 → 加筆が必要です"

    return {
        "file": filepath,
        "chars_total": chars_total,
        "chars_no_space": chars_no_space,
        "lines": lines,
        "ok": ok,
        "note": note,
    }


def print_help():
    print(__doc__)
    print("オプション:")
    print("  --help    このヘルプを表示して終了")
    print()
    print("例:")
    print("  python scripts/count_chars.py output/chapter-01.md")
    print("  python scripts/count_chars.py output/chapter-01.md output/chapter-02.md")


def main():
    args = sys.argv[1:]

    if not args or "--help" in args or "-h" in args:
        print_help()
        sys.exit(0)

    results = []
    for filepath in args:
        results.append(count_file(filepath))

    summary = {
        "total_chars": sum(r["chars_total"] for r in results),
        "total_chars_no_space": sum(r["chars_no_space"] for r in results),
        "file_count": len(results),
    }

    output = {"files": results, "summary": summary}
    print(json.dumps(output, ensure_ascii=False, indent=2))

    # 1ファイルでも基準未達があれば非ゼロ終了コード
    if any(not r["ok"] for r in results):
        sys.exit(2)


if __name__ == "__main__":
    main()
