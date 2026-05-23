# 新規スキルテンプレート

新しいAgent Skillを作成する際のベーステンプレート。
`[...]` の部分をスキルの内容に合わせて置き換えること。

---

## 最小構成テンプレート（シンプルなスキル向け）

```markdown
---
name: [skill-name]
description: >-
  [機能の説明（三人称）]. Use when [英語トリガー条件].
  「[日本語トリガーワード1]」「[日本語トリガーワード2]」などの指示を受けたときに使用する。
---

# [スキル名]

[スキルの簡潔な説明。1〜2文。]

## クイックスタート

[最も重要な手順を箇条書きで。冗長な説明は省く。]

1. [ステップ1]
2. [ステップ2]
3. [ステップ3]

## 落とし穴（Gotchas）

- [環境固有の落とし穴1]
- [エージェントが誤りやすいポイント]
```

---

## 中規模テンプレート（参照ファイルあり）

````markdown
---
name: [skill-name]
description: >-
  [機能の説明]. Use when [トリガー条件].
  「[日本語キーワード]」などの指示を受けたときに使用する。
compatibility: [必要な環境・ツール。不要なら削除]
---

# [スキル名]

[概要説明]

> **重要**: [重要な注意事項があれば記載。なければ削除]

---

## フェーズ1：[最初のフェーズ名]

[フェーズの説明]

### 確認事項

```
□ [確認項目1]
□ [確認項目2]
□ [確認項目3]
```

---

## フェーズ2：[次のフェーズ名]

[フェーズの説明]

---

## 落とし穴（Gotchas）

- [落とし穴1]
- [落とし穴2]

---

## 参照ファイル

- [説明] → [references/file.md](references/file.md)
  （[いつこのファイルを読むかの条件]）
- [テンプレート] → [assets/template.md](assets/template.md)
  （[出力フォーマットが必要なときに読む]）
````

---

## スクリプトを含むテンプレート

````markdown
---
name: [skill-name]
description: >-
  [機能の説明]. Use when [トリガー条件].
---

# [スキル名]

## 利用可能なスクリプト

- **`scripts/validate.py`** — [スクリプトの説明]
- **`scripts/process.py`** — [スクリプトの説明]

## ワークフロー

1. バリデーション実行：
   ```
   python scripts/validate.py [INPUT]
   ```

2. 処理実行：
   ```
   python scripts/process.py --input [INPUT] --output [OUTPUT]
   ```

3. 結果確認：[確認手順]

## 落とし穴（Gotchas）

- [落とし穴]
````

---

## ディレクトリ構造テンプレート

```
[skill-name]/
├── SKILL.md
├── references/
│   └── [詳細ドキュメント].md
├── assets/
│   └── [テンプレート].md
└── scripts/
    └── [スクリプト].py
```

---

## フロントマターフィールド一覧（参考）

```yaml
---
name: skill-name                          # 必須：ディレクトリ名と一致
description: "..."                        # 必須：1024文字以内
license: MIT                              # 任意：ライセンス
compatibility: Requires Python 3.10+      # 任意：環境要件
metadata:                                 # 任意：追加メタデータ
  author: your-name
  version: "1.0"
allowed-tools: Read Write Shell           # 任意（実験的）：事前承認ツール
disable-model-invocation: false           # 任意：trueでスラッシュコマンドのみ
---
```
