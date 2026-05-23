---
name: cursor-skill-manager
description: >-
  Creates, modifies, and optimizes Agent Skills for Cursor following the
  agentskills.io open standard and Cursor-specific best practices. Use when
  asked to create a new skill, update or improve an existing SKILL.md, optimize
  a skill description for better triggering, or restructure a skill's files.
  Trigger on: 'スキル作成', 'スキル追加', 'スキル修正', 'スキル最適化',
  'SKILL.md', 'create skill', 'new skill', 'update skill', 'optimize skill',
  'スキルを作って', 'スキルを改善', 'スキルを変更'. Always gathers missing
  requirements before writing — never guesses at user intent.
compatibility: Cursor専用。Claude Code固有構文（! コマンド、$ARGUMENTS）は使用禁止。
---

# Cursor Agent Skill Manager

Cursor上でAgent Skillsを**新規作成・変更・最適化**するためのスキル。
[agentskills.io](https://agentskills.io) オープン標準 と Cursor公式ドキュメントのベストプラクティスに準拠する。

> **重要**: 不足情報があれば推測せず、必ずユーザーに確認すること。

---

## フェーズ1：要件収集（Discovery）

作成スキルの作業を開始する前に、以下を必ず確認する。

### 必須確認項目

```
□ 目的・スコープ：スキルが解決する具体的なタスクは何か
□ 保存場所：
     プロジェクト → .cursor/skills/  または  .agents/skills/
     ユーザー全体 → ~/.cursor/skills/ または ~/.agents/skills/
□ name（ディレクトリ名）：小文字英数字・ハイフンのみ、最大64文字
□ トリガー条件：エージェントがいつ自動起動すべきか
□ 既存の作成スキルがある場合 → そのパスと現状の問題点
□ スクリプト・参照ファイルが必要か
□ Cursor以外のエージェントでも使用予定か（compatibility設定に影響）
```

### 確認が特に必要なケース

- フィールドマッピングや変換ロジックが不明なとき → **必ずユーザーに質問**
- 複数の実装方法がある場合 → デフォルト1つを提示してユーザーに確認
- 既存スキルの修正の場合 → 修正前のSKILL.mdを必ず読んでから提案

---

## フェーズ2：設計（Design）

### nameフィールドのルール

| 制約 | 詳細 |
|------|------|
| 最大64文字 | 超過不可 |
| 使用可能文字 | 小文字英字・数字・ハイフン（`-`）のみ |
| ハイフン禁止位置 | 先頭・末尾・連続（`--`）は不可 |
| ディレクトリ名と一致 | `name: my-skill` → フォルダ名も `my-skill/` |

### descriptionフィールドの設計

エージェントがスキルを自動検出するための最重要フィールド（最大1024文字）。

**効果的なdescriptionの条件：**

1. **三人称で記述**（システムプロンプトに注入されるため）
   - ✅ `Processes Excel files and generates reports`
   - ❌ `I can help you` / `You can use this`

2. **WHATとWHENの両方を含める**
   - WHAT：具体的な機能・できること
   - WHEN：どんな言葉・状況でトリガーすべきか（日本語キーワードも含める）

3. **押しつけがましいくらい明示的に**
   - `even if they don't explicitly mention 'CSV'` のように境界線を明確化

4. **imperativeフレーミング**
   - `Use this skill when...` / `〜のときに使用する` 形式が有効

**descriptionテンプレート（日本語スキル向け）：**
```yaml
description: >-
  [機能の説明（英語または日本語）]. Use when [英語トリガー].
  「[日本語トリガーワード群]」などの指示を受けたときに使用する。
```

### ディレクトリ構造の設計

```
skill-name/
├── SKILL.md              # 必須：メイン指示（500行・5000トークン以内）
├── references/           # 任意：詳細ドキュメント（オンデマンド読み込み）
│   └── best-practices.md
├── assets/               # 任意：テンプレート・設定ファイル等
│   └── skill-template.md
└── scripts/              # 任意：エージェントが実行するスクリプト
    └── validate.py
```

**Progressive Disclosure の原則：**
- `name` + `description` のみ → 起動時に全スキル分ロード（約100トークン/スキル）
- `SKILL.md` 本文 → スキル起動時にロード（5000トークン以内推奨）
- `references/` `assets/` → 必要なときだけロード

---

## フェーズ3：実装（Implementation）

### SKILL.md の構成パターン

#### 基本構成（最小スキル）

````markdown
---
name: skill-name
description: [WHAT] [WHEN] 「[日本語トリガー]」などの指示を受けたときに使用する。
---

# スキル名

## クイックスタート
[必須手順のみ・簡潔に]

## 手順
1. ステップ1
2. ステップ2

## 注意点（Gotchas）
- 環境固有の落とし穴
- エージェントが誤りやすいポイント

## スキルに同梱されているファイル

```text
skill-name/
  └── SKILL.md  ← このスキル定義（AIへの指示）
```
````

#### 大規模スキル（Progressive Disclosure使用）

````markdown
---
name: skill-name
description: ...
---

# スキル名

## クイックスタート
[コアな手順のみ。詳細は下記参照ファイルへ]

## 主要ワークフロー
[フェーズ分けした手順]

## 参照ファイル
- 詳細なAPIリファレンス → [references/api.md](references/api.md)
  （API呼び出しエラーが発生した場合に読む）
- テンプレート → [assets/template.md](assets/template.md)
  （出力フォーマットが必要なときに読む）

## スキルに同梱されているファイル

```text
skill-name/
  ├── SKILL.md              ← このスキル定義（AIへの指示）
  ├── references/
  │   └── api.md            ← 詳細なAPIリファレンス
  └── assets/
      └── template.md       ← 出力フォーマットテンプレート
```
````

> 参照ファイルへのリンクは**1段階まで**。深くネストしない。
> ファイルを読む**条件（いつ読むか）**を明記すること。

### Cursorで禁止されている記述

| 禁止 | 理由 |
|------|------|
| `! コマンド` 構文 | Claude Code固有。Cursorでは動作しない |
| `$ARGUMENTS` 変数 | Claude Code固有。Cursorでは動作しない |
| Windowsスタイルパス（`scripts\helper.py`） | スラッシュ（`scripts/helper.py`）を使う |

### スクリプトの設計原則（scripts/ディレクトリ）

- **インタラクティブプロンプト禁止**：エージェントはTTY入力に応答できない
- **`--help`フラグを実装**：エージェントがインターフェースを学ぶための主要手段
- **構造化出力**（JSON/CSV）を stdout に、診断情報は stderr に
- **冪等性**：エージェントはコマンドをリトライする可能性がある
- **明示的エラーメッセージ**：`Error: --env is required. Options: dev, staging, prod`

---

## フェーズ4：品質検証（Verification）

### 完成チェックリスト

完成したスキルに対して[assets/verification-checklist.md](assets/verification-checklist.md)を参照して確認する。

### description最適化テスト

descriptionのトリガー精度を確認する場合：
1. **should-trigger クエリ**（8〜10件）：スキルが発動すべき多様なフレーズ
2. **should-not-trigger クエリ**（8〜10件）：似ているが違うタスク（near-miss）
3. Cursorのチャットで実際に試してトリガーされるか確認

---

## Anti-Patterns（やってはいけないこと）

| パターン | 問題 | 正しい対処 |
|----------|------|-----------|
| あいまいな選択肢を多数提示 | エージェントが迷う | デフォルト1つ＋escape hatch |
| 時限的情報を書く | 陳腐化する | "Old patterns"セクションをdetailsタグで隠す |
| 術語を混在させる | 混乱を招く | 用語を1つに統一して全体で使い続ける |
| 推測でスキルを作る | 誤ったコンテキストを注入 | ユーザーに確認してから作成 |
| LLMの一般知識だけで作る | 曖昧で価値が低い | 実際の作業・ドメイン知識を素材にする |
| SKILL.mdを500行超にする | コンテキストを圧迫 | 詳細はreferences/へ移動 |

---

## 参照ファイル

- ベストプラクティス詳細 → [references/best-practices.md](references/best-practices.md)
  （スキル設計で迷ったとき、または上級者向けの最適化を行うときに読む）
- 完成チェックリスト → [assets/verification-checklist.md](assets/verification-checklist.md)
  （スキル完成後に必ず確認する）
- 新規スキルテンプレート → [assets/skill-template.md](assets/skill-template.md)
  （新規スキル作成時のベースとして使用する）
