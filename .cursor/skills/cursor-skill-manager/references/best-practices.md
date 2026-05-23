# ベストプラクティス詳細リファレンス

> このファイルは `SKILL.md` の補足資料です。
> スキル設計で迷ったとき、または上級者向けの最適化を行うときに参照してください。

## 出典

- [Cursor公式ドキュメント（日本語）](https://cursor.com/ja/docs/skills)
- [agentskills.io specification](https://agentskills.io/specification)
- [agentskills.io best-practices](https://agentskills.io/skill-creation/best-practices)
- [agentskills.io optimizing-descriptions](https://agentskills.io/skill-creation/optimizing-descriptions)
- [agentskills.io using-scripts](https://agentskills.io/skill-creation/using-scripts)

---

## 1. スキルディレクトリの保存場所

Cursorが認識するスキルディレクトリ（優先度順）：

| 場所 | スコープ | 備考 |
|------|----------|------|
| `.agents/skills/` | プロジェクト | agentskills.io標準（推奨） |
| `.cursor/skills/` | プロジェクト | Cursor互換 |
| `~/.agents/skills/` | ユーザー全体 | agentskills.io標準（推奨） |
| `~/.cursor/skills/` | ユーザー全体 | Cursor互換 |

> **注意**: `~/.cursor/skills-cursor/` はCursor内部の組み込みスキル用ディレクトリ。
> ユーザーはここにスキルを作成しないこと。

互換性のためCursorは `.claude/skills/`、`.codex/skills/`、`~/.claude/skills/`、`~/.codex/skills/` も読み込む。

---

## 2. SKILL.mdフロントマター全フィールド

| フィールド | 必須 | 制約 | 用途 |
|-----------|------|------|------|
| `name` | ✅ | 最大64文字、小文字英数字・ハイフン、ディレクトリ名と一致必須 | 識別子 |
| `description` | ✅ | 最大1024文字、非空 | エージェントのトリガー判定に使用 |
| `license` | ❌ | 自由形式 | ライセンス名またはファイル参照 |
| `compatibility` | ❌ | 最大500文字 | 環境要件（対象製品、必要パッケージ等） |
| `metadata` | ❌ | 任意のkey-valueマップ | 追加メタデータ |
| `allowed-tools` | ❌ | スペース区切りの文字列（実験的） | 事前承認済みツール |
| `disable-model-invocation` | ❌ | boolean | `true`にするとスラッシュコマンドとしてのみ動作 |

### `disable-model-invocation: true` の使いどころ

エージェントが自動適用せず、ユーザーが `/skill-name` と明示的に入力したときだけ起動させたい場合に使用。
スラッシュコマンド的な用途（ユーザーが意図的に呼び出すもの）に適している。

---

## 3. Progressive Disclosure の詳細

```
起動時（全スキル分）
  └─ name + description のみロード（~100トークン/スキル）

スキル起動時
  └─ SKILL.md 本文をロード（5000トークン以内推奨、500行以内）

必要なとき（オンデマンド）
  └─ references/ assets/ scripts/ 内のファイルをロード
     ※ いつ読むかをSKILL.md内に明記すること
```

### 参照ファイルの書き方（SKILL.md内）

```markdown
## 参照ファイル

- APIエラーが発生した場合 → [references/api-errors.md](references/api-errors.md) を読む
- 出力フォーマットが必要な場合 → [assets/template.md](assets/template.md) を読む
```

> **条件を明記する**ことが重要。「see references/ for details」のような曖昧な参照は効果が低い。

---

## 4. descriptionの最適化テスト手法

### テストクエリの設計

**should-trigger クエリ（8〜10件）** - バリエーションを持たせる：

| 軸 | 例 |
|----|-----|
| フォーマル vs カジュアル | `スキルを作成してください` vs `スキル作って` |
| 明示的 vs 暗示的 | `SKILL.mdを作って` vs `Cursorに新しいワークフローを覚えさせたい` |
| 詳細あり vs 簡潔 | ファイルパス・具体的な内容付き vs 一言 |
| 単一タスク vs 複合タスク | `説明文を改善して` vs `全体的に最適化して` |

**should-not-trigger クエリ（8〜10件）** - near-missを重視：

- Cursorの設定変更（スキルとは別の概念）
- Cursor rulesの作成（スキルではなくルール）
- 一般的なコーディングタスク

### 最適化ループ

1. Train set（60%）でdescriptionを評価・修正
2. Validation set（40%）で汎化確認
3. 最大5イテレーション

**失敗パターン別の対処：**
- should-triggerが失敗 → descriptionのスコープが狭い → キーワード・文脈を追加
- should-not-triggerが誤発動 → descriptionが広すぎる → 除外条件を追加

---

## 5. コンテキストを賢く使う原則

### エージェントが知らないことだけ書く

```markdown
<!-- 悪い例：エージェントが当然知っていること -->
PDFとはPortable Document Formatの略で、テキストと画像を含む...

<!-- 良い例：スキル固有の知識だけ -->
pdfplumberでテキスト抽出、スキャン済みPDFはpdf2image+pytesseractを使う。
```

### 効果的なGotchasセクション

環境固有の事実・落とし穴を具体的に列挙する（一般的なアドバイスはNG）：

```markdown
## 落とし穴（Gotchas）

- usersテーブルはソフトデリート。クエリには必ず `WHERE deleted_at IS NULL` を加えること
- user_id（DB）/ uid（認証サービス）/ accountId（請求API）は同じ値の別名
- /health エンドポイントはDBダウンでも200を返す。サービス全体の確認は /ready を使う
```

### デフォルト＋escape hatch パターン

```markdown
<!-- 悪い例：等価な選択肢を並べる -->
pypdf、pdfplumber、PyMuPDF、pdf2imageのいずれかを...

<!-- 良い例：デフォルト1つ＋例外的な代替 -->
テキスト抽出にはpdfplumberを使う。
スキャンPDF（OCRが必要）の場合はpdf2image + pytesseractを使う。
```

---

## 6. スクリプト設計の詳細

### 依存関係の自己完結化（Python/PEP 723）

```python
# scripts/extract.py
# /// script
# dependencies = [
#   "beautifulsoup4>=4.12,<5",
# ]
# requires-python = ">=3.10"
# ///

from bs4 import BeautifulSoup
# ...
```

実行：`uv run scripts/extract.py`（uvが必要）

### --helpの実装例

```python
#!/usr/bin/env python3
"""
Usage: scripts/process.py [OPTIONS] INPUT_FILE

Options:
  --format FORMAT    Output format: json, csv, table (default: json)
  --output FILE      Write to FILE instead of stdout
  --dry-run          Preview without executing

Examples:
  scripts/process.py data.csv
  scripts/process.py --format csv --output report.csv data.csv
"""
```

### 出力設計

```python
import sys
import json

# データは stdout（構造化）
print(json.dumps(result))

# 診断・進捗は stderr
print("Processing...", file=sys.stderr)
```

---

## 7. スキルの反復改善

### 実行後の改善サイクル

1. エージェントの実行トレースを確認（最終出力だけでなく途中の判断も）
2. 無駄な試行・誤ったステップを特定
3. 原因を分析：
   - 指示が曖昧 → より具体的な手順に
   - 不要な指示が発動 → 条件を絞る
   - 選択肢が多すぎ → デフォルトを決める
4. Gotchasセクションに具体的な失敗事例を追記

### スキル改善の提案フロー（ユーザー確認必須）

```
実際の作業で新しい知見が得られた場合：

1. 作業完了後（または会話の区切りで）改善案を提示
2. ユーザーの承認を得てからのみSKILL.mdを更新
3. 更新後「スキルを更新しました」と報告
```

---

## 8. よくある名前付けの例

| ❌ 避けるべき | ✅ 推奨 |
|-------------|--------|
| `helper` | `processing-pdfs` |
| `utils` | `analyzing-spreadsheets` |
| `tools` | `git-commit-helper` |
| `my-skill` | `code-review-team-standards` |
| `skill1` | `data-migration-sql-server-to-pg` |
