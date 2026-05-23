---
name: git-workflow
description: >-
  Standardized git commit and push workflow with secret-file guardrails and
  Windows PowerShell support. Use when committing, pushing, or performing any
  git operations.
  「コミット」「プッシュ」「git操作」「ステージング」「git add」「git commit」
  「git push」などの指示を受けたときに使用する。
compatibility: Cursor専用。Claude Code固有構文（! コマンド、$ARGUMENTS）は使用禁止。
---

# Git ワークフロー

## コミット前チェック

`.cursor/skills/work-log/SKILL.md` が存在する場合、コミット実行前にそのスキルに従い変更内容をログに記録してからコミットを実行する。存在しない場合はログ記録不要。

## コミット実行の前提条件（絶対ルール）

コミットは **以下のどちらかを満たす場合にのみ** 実行する。

| 状況 | 対応 |
|------|------|
| ユーザーが明示的に「コミットして」「git commit して」等と指示した | 直ちにコミット手順を実行してよい |
| AIが自分の判断でコミットすべきと考えた（作業の区切り、フェーズ完了等） | **まずユーザーに提案し、承認を得てから** コミットを実行する |

### AIが自発的にコミットを提案する場合の手順

1. コミット内容の要約（対象ファイル・変更の概要・コミットメッセージ案）をテキストで提示する
2. 「コミットしてよいですか？」とユーザーの意思を確認する
3. ユーザーが承認（「はい」「OK」「どうぞ」等）した場合のみ、以降の手順へ進む
4. ユーザーが断った場合はコミットを行わず、その旨を伝える

**承認なしでコミットを実行してはならない。**

---

## 機密ファイルのガードレール（絶対ルール）

**以下に該当するファイルは、いかなる状況でも `git add` してはならない。**

### 禁止パターン

- `.env` / `.env.*` — 環境変数
- `*.local` / `*.local.*` — ローカル設定（API キー等）
- `*secret*` / `*credential*` / `*token*` — 名前に機密を示す語を含むファイル
- `*api*key*` / `*apikey*` — AIモデル・外部サービスのAPIキーを含むファイル
- `*.pem` / `*.key` / `*.p12` / `*.pfx` — 秘密鍵・証明書
- `*password*` — パスワード情報
- プロジェクトの `.gitignore` に記載されているパターン

### 必須チェック手順

1. `git add` の前に、対象ファイルに機密情報が含まれていないか確認する
2. 新しい機密ファイルが追加される場合、先に `.gitignore` へパターンを追加する
3. `git status` の出力で上記パターンに一致するファイルが staged されていたら、即座に `git reset HEAD <file>` で除外し、ユーザーに警告する

### 新規プロジェクト初期化時

`.gitignore` に最低限以下を含めること:

```
.env
.env.*
*.local
```

機密ファイルにテンプレートを用意する場合は `*.example` や `*.template` の接尾辞を使う（例: `.env.example`）。

## コミットメッセージ（Windows PowerShell 環境）

PowerShell では `-m` フラグの日本語が文字化けする場合がある。以下の手順で回避する。

### 手順

0. **【必須・スキップ禁止】WORK_LOG の末尾を Read ツールで確認する**
   - **記憶・推測での判断禁止。必ず Read ツールで `.cursor/docs/WORK_LOG.md` の末尾20行を開くこと**
   - 直前の `###` エントリがコミット対象の変更をカバーしているか目視確認する
   - カバー済みの場合でも「確認済み」と自分の返答に1行書いてから次へ進む
   - カバーされていない場合は `.cursor/skills/work-log/SKILL.md` を Read して追記する
   - **このステップを完了するまで、git add / git commit を実行してはならない**
   - WORK_LOG.md は追記の有無に関わらず必ず `git add` 対象に含める
1. Write ツールで `commit_message.tmp` にメッセージを書き出す（UTF-8）
2. コミット実行:
   ```powershell
   git commit -F commit_message.tmp
   ```
   直前のコミットを修正する場合（`--amend`）:
   ```powershell
   git commit --amend -F commit_message.tmp
   ```
   ※ `--amend` はまだリモートにpushしていないコミットのみ使用すること
3. コミット後に `commit_message.tmp` を削除する

`commit_message.tmp` は `.gitignore` に含めておくこと。

### メッセージ書式

```
<type>: <簡潔な説明>

- 変更点1
- 変更点2
```

type: `feat` / `fix` / `refactor` / `docs` / `style` / `test` / `chore`

## プッシュ前チェックリスト

1. WORK_LOG.md にコミット内容が記録済みか確認（手順 0 が完了しているか）
2. `git status` で意図しないファイルが含まれていないか確認
3. 機密ファイルが staged されていないことを確認（ガードレール参照）
4. `git log` でコミットメッセージの文字化けがないことを確認
5. 適切なブランチにいることを確認
