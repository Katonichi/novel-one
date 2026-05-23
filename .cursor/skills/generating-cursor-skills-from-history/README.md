# 参考「generating-cursor-skills-from-history ができるまで」
- 作成日：2026/03/31
- 概要：前述Claude Code向けのメタスキルをCursor向けに変えるまでの作業  

--- 

## 前提：元にしたスキル

下記サイトで紹介されている Claude Code向けのスキル生成メタスキルをベースにした  
※参照：https://zenn.dev/takiko/articles/claude-code-skill-from-logs  
※元ファイル：https://github.com/shutootaki/skills  

--- 

## ChatGPTで原型生成

ChatGPTのプロジェクトに上記スキルをアップロードして、Cursor向けに動作するように変更依頼した内容  

### 参照
- Cursor公式のスキル作成ベストプラクティス
https://cursor.com/ja/docs/skills
- Agent Skillsのスキル作成ベストプラクティス
https://agentskills.io/skill-creation/best-practices

### ① スキルの目的を変えた
Claude Code向けのスキル生成メタスキルを、Cursor向けに目的ごと置き換えた。

### ② 履歴の収集元を切り替えた
`~/.claude/history.jsonl` を捨て、Cursorのエクスポートチャットとローカル履歴SQLiteを対象にした。

### ③ 生成先を変えた
`.claude/skills/` から `.cursor/skills/<skill-name>/` に変更した。

### ④ Claude固有の記述を全削除した
本文中のClaude Code・`.claude`・Claude向けツール名をすべて排除した。

### ⑤ ツール前提の記述を汎用手順に書き直した
`Read`・`Bash`等のツール名依存の記述を「何を・どの順で・どう」という手順中心の表現に変えた。

### ⑥ パターン抽出ロジックをCursorスキル発見向けに再定義した
WHAT/HOW/FLOWの3軸は活かしつつ、「Cursorで繰り返している作業をスキル化すべきか判定する」分析として整理し直した。

### ⑦ 品質基準をCursor用スキルの完成度に合わせた
triggerしやすい説明・scope・再利用しやすい手順・粒度などをCursor前提で再定義した。

### ⑧ 補助ファイル群をCursor履歴用に差し替えた
Claude用の補助スクリプトを、Cursorの履歴収集・正規化・抽出・絞り込み用のスクリプトと資料に作り直した。

### ⑨ 「履歴を読むスキル」から「スキルを自動生成するメタスキル」に仕上げ直した
候補提示で終わらず、Cursor用の完成したスキルを生成するところまで一気通貫で行う構成にした。

---

## Cursor上で調整

上記の原型スキルをCursorの特定ワークスペースに配置して、実際に動作させながら少し調整  

### ⑩ スキルを実際に動かして候補を分析した
実際のプロジェクトの31件のトランスクリプトを分析し、WHAT/HOW/FLOWでパターンを抽出、7候補をランキング形式で提示した。

### ⑪ ディレクトリ構造ルールを追加した
`scripts/`・`assets/`・`references/` へのファイル分類ルールと、`skill-quality-checklist.md` への対応チェック項目を追記した。

### ⑫ 汎用スキル／固有スキルの分類ルールを追加した
Core rulesの後に「Skill scope」セクションを新設し、汎用/固有の定義・判断フローチャート・絶対パス禁止ルール・判断に迷った場合の質問テンプレートを追記した。Phase 5・6・チェックリストにも連動して追記した。

---

## 補足：Cursorの「/create-skill」コマンドについて

Cursorには、標準でスキルを生成するためのコマンドである「/create-skill」がある。
ただし、「/create-skill」は、既存のルールや短い指示をサクッとスキル化するのには便利だが、長大なプロンプトや複雑な指示に対しては下記などの致命的な問題が発生しやすい。

### /create-skill の問題

- 「段階的開示 (Progressive Disclosure)」の原則に反する
- コンテキストウィンドウの圧迫とAIのパフォーマンス低下
- Cursor独自の仕様や制約への未対応

よって、今回は /create-skill は使用しなかった

### よくあるスキルのベストプラクティス

一方で、標準的なAgent Skills仕様だったり、Cursor公式サイトに記載されているCursor用スキルのベストプラクティスなども参照させたり、一般公開されているような「Cursor用の最強スキル作成用メタスキル」みたいなスキルを活用した方が下記などが考慮されるので、より高品質なスキルを作成することができる。

- ディレクトリ構造の最適化
- メタデータ（Description）の最適化
- トークン効率を考慮したプロンプト
- Cursor独自の仕様や制約
