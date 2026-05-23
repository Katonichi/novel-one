---
name: md-with-navi-generator
description: Markdownの設計書ファイルにサイドバー目次付きHTMLナビゲーション構造を追加した _navi.md を生成する。「@md_with_navi_prompt.md @[設計書].md」という形式で参照されたとき、または「ナビ版にして」「_naviを生成」「この設計書も同様に」「再度実行」「もう1回」などの指示を受けたときに使用する。
---

# md_with_navi 設計書ナビ版生成

## クイックデフォルト

変換対象の `.md` ファイルが特定できたら、すぐに以下のコマンドを実行する。

```powershell
$skillRoot = Join-Path (Get-Location) ".cursor\skills\md-with-navi-generator"
& "$skillRoot\scripts\md_with_navi.ps1" `
  -InputFile "[変換対象の絶対パス]" `
  -StyleFile "$skillRoot\assets\md_with_navi_style.html"
```

## ワークフロー

### ステップ1：変換対象ファイルを特定する

以下のいずれかで対象ファイルを判断する：

- `@md_with_navi_prompt.md @[ファイル].md` と一緒に参照された `.md` ファイル
  - ただし `md_with_navi_prompt.md` 自身は変換対象から**除外**する
- 「この設計書も同様にして」→ 直前の会話で扱っていた設計書ファイル
- 「再度実行」「もう1回」→ 同じセッション内で直前に変換したファイル
- ファイルパスが明示されている場合→ そのパス

### ステップ2：PowerShellスクリプトを実行する

```powershell
$skillRoot = Join-Path (Get-Location) ".cursor\skills\md-with-navi-generator"
& "$skillRoot\scripts\md_with_navi.ps1" `
  -InputFile "[変換対象の絶対パス]" `
  -StyleFile "$skillRoot\assets\md_with_navi_style.html"
```

- `$skillRoot` はワークスペースルートからの相対解決のため、どのプロジェクトに配置しても動作する
- `-InputFile` には変換対象ファイルの **絶対パス** を渡すこと
- `-StyleFile` は `scripts/` と `assets/` が別ディレクトリのため **必ず明示**すること

### ステップ3：結果を報告する

以下のフォーマットで報告する：

| 項目 | 内容 |
|------|------|
| 出力ファイル | `[出力された _navi.md の絶対パス]` |
| 入力行数 | XX行 |
| 出力行数 | XX行 |
| 目次エントリ | XX個 |

上書き更新だった場合は「前回の `_navi.md` は `.bak` としてバックアップ済み」と一言添える。

## ゴッチャ（落とし穴）

### 変換対象の判断
- `@md_with_navi_prompt.md` 自体は変換しない。参照ファイルが2つある場合、プロンプトファイル**以外**の `.md` が対象。

### `_navi.md` を入力した場合
- `[ファイル名]_navi.md` が入力されたときは、そのファイル自身を上書き更新する。
- `[ファイル名]_navi_navi.md` は生成されない（スクリプトが自動判定する）。

### 複数ファイルを変換する場合
- 1ファイルずつ順番に実行する。一度のコマンドでまとめて変換はしない。

### エンコーディング
- 出力は UTF-8（BOMなし）。Shift_JIS環境でもブラウザ表示は問題ない。

### `md_with_navi_prompt.md` を @参照せずに依頼された場合
- 「ナビ版にして」「_naviを生成して」「再度実行」など、このスキルに該当すると判断した場合は、`@md_with_navi_prompt.md` の明示がなくても同じ手順で実行してよい。

## バリデーション

実行後に以下を確認する：

1. PowerShellコマンドが **exit code 0** で完了しているか
2. 出力ファイル（`_navi.md`）が存在するか
3. 出力行数が入力行数より**大幅に多い**か（CSS/JSが追加されるため通常は2〜3倍になる）
4. 目次エントリ数が **1以上** か（0の場合は見出し構造がなく変換が意味をなさない可能性がある）

## 使用例

```
# 基本パターン
@md_with_navi_prompt.md @設計書_契約商品登録ダイアログ.md

# スキルが既に認識されているセッション内での追加変換
「この設計書も同様にして」
「5_設計書_契約商品登録ダイアログ.md も同じように」

# 設計書更新後の再生成
「再度実行」「もう1回」
```

## スキルに同梱されているファイル

```
md-with-navi-generator/
  ├── SKILL.md                        ← このスキル定義（AIへの指示）
  ├── scripts/
  │   └── md_with_navi.ps1            ← 変換スクリプト本体
  └── assets/
      └── md_with_navi_style.html     ← CSS/JSスタイル定義
```

> `.cursor/TOOLS/md_with_navi_prompt.md` は旧来の手動利用向け説明ファイル。
> このスキルが代替するため、新規利用には不要。
---
name: md-with-navi-generator
description: Markdown形式の文書に、(1) サイドバー目次付きHTMLナビ付きの _navi.md を生成する、または (2) ナビなしで共通スタイルのみ先頭に埋め込む。スタイルは assets の md_common_markdown_style.html（共通）と md_with_navi_style.html（ナビ専用）の2ファイル。ナビ「ナビ付けて」等／CSSのみ「CSSだけ」等／曖昧な「再度実行」等は直近モードへ、無ければナビ既定。
---

# md_with_navi Markdownナビ版 / 共通CSS埋め込み

## ▼ 最重要：パス導出ルール

`Join-Path (Get-Location) "..."` は **絶対に使わない**。  
Get-Location はShellのローカルCWDを返すため、UNCワークスペースでは必ずパスが壊れる。

**スキルのパスは、このSKILL.mdファイルを読み込んだときに判明している絶対パスから導出する。**

```
このSKILL.mdの絶対パス:  [X]\\.cursor\\skills\\md-with-navi-generator\\SKILL.md
PS1スクリプト:           [X]\\.cursor\\skills\\md-with-navi-generator\\scripts\\md_with_navi.ps1
ナビ用スタイル:          [X]\\.cursor\\skills\\md-with-navi-generator\\assets\\md_with_navi_style.html
共通スタイル:            [X]\\.cursor\\skills\\md-with-navi-generator\\assets\\md_common_markdown_style.html
```

`[X]` = SKILL.md の親フォルダ3つ上（= ワークスペースルート）。  
エージェントはSKILL.mdを読み込んだ際に上記パスがすべて確定できる。

---

## スタイル資産（2ファイル）

- `assets\md_common_markdown_style.html` … 通常Markdown向け共通 `<style>`。
- `assets\md_with_navi_style.html` … サイドバー目次ナビ用 CSS/JS。
- ナビモード: `-StyleFile` に `md_with_navi_style.html` を指定（PS1が `md_common_markdown_style.html` を自動連結）。

---

## モードの判断

| モード | 内容 | 典型トリガー |
|--------|------|-------------|
| **ナビ** | `_navi.md` 生成（目次・section・共通CSS＋ナビCSS/JSを先頭連結） | ナビ付けて、_navi、ナビ版 |
| **CSSのみ** | 共通CSSのみ先頭に埋め込んだ `[元ファイル名]_css.md` を生成（入力ファイルは変更しない） | CSSだけ、CSSを付けて |

「同様にして」「再度実行」等は **確認せず直前のモード**（判定不能ならナビ）で実行。

---

## ワークフロー

### ステップ1：対象ファイルとモードを確定する

- 会話に `.md` パスが明示 → そのパスを使う。
- ナビ / CSSのみ → 上記モード表で判断。

### ステップ2：PS1を実行する（UNC・ローカル共通）

**パス導出の手順**（必ず「▼ 最重要：パス導出ルール」に従う）:

1. SKILL.md の絶対パスから `scripts\md_with_navi.ps1` と `assets\md_with_navi_style.html` の絶対パスを導出する。
2. 下記コマンドを Shell で実行する（パスは必ずクォート）。

> **【重要】`powershell -NoProfile -File` で実行すること**  
> `& "ps1"` で呼び出すと Cursor の永続セッションが汚染されて2回目以降が無音 exit 0 になる。  
> `powershell -NoProfile -File` は毎回独立したプロセスを起動するため汚染が原理的に起きない。

> **【UNC環境】実行前に `Set-Location $env:TEMP;` を前置すること**  
> Cursor の Shell セッションの CWD が UNC パスのままだと PowerShell サブプロセスの起動に失敗することがある。  
> `Set-Location $env:TEMP;` を先頭に付けることで確実にローカルパスから起動できる。

**ナビモード:**
```powershell
Set-Location $env:TEMP; powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "[SKILL.mdから導出したPS1の絶対パス]" -InputFile "[変換対象.mdの絶対パス]" -StyleFile "[SKILL.mdから導出したmd_with_navi_style.htmlの絶対パス]"
```

**CSSのみモード:**
```powershell
Set-Location $env:TEMP; powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "[SKILL.mdから導出したPS1の絶対パス]" -InputFile "[変換対象.mdの絶対パス]" -StyleFile "[SKILL.mdから導出したmd_with_navi_style.htmlの絶対パス]" -CssOnly
```

**UNCパスの扱い**: PS1スクリプト内にUNC検出→一時フォルダ経由処理（`WriteAllBytes`/`ReadAllBytes`）が組み込まれているため、UNCパスをそのまま渡してよい。`-StyleFile` 省略不可（省略すると `$PSScriptRoot` 相対パスになり UNC で失敗する場合がある）。

### ステップ3：実行結果を確認する

Shell の出力に以下が表示されれば成功:
```
======================================== （緑）
 変換完了！
========================================
出力: [パス] (XXXX 行)
```

**失敗した場合**（エラーメッセージが出た場合）→ ステップ4-Aへ。  
**0ms・無出力で exit 0 の場合** → Shell汚染が発生している（`Write-Host 'test'` を実行して無出力なら確定）。  
　→ **回復方法：Cursor のターミナルを新規に開き（＋ボタン）、そこで再実行する。** 汚染したセッションは以降使用不可なので新規ターミナルに切り替える。  
　→ ステップ2のコマンドが `powershell -NoProfile -File` 形式であれば、新規ターミナルでは汚染が再発しない。

### ステップ4-A（エラーメッセージあり）：原因を確認して再実行

PS1がエラーを出した場合、まず以下を確認する。

**チェックリスト:**
1. `Set-Location $env:TEMP;` が先頭に付いているか（UNC CWD 問題）
2. `-NonInteractive` フラグが付いているか
3. `-StyleFile` に絶対パスが渡されているか（省略していないか）

上記を確認した上でも失敗する場合（例: `ReadAllBytes` そのものが失敗する等）は手動でローカルコピーして実行:

```powershell
$work = Join-Path $env:TEMP ("mdnav_" + [guid]::NewGuid().ToString("n"))
New-Item -ItemType Directory -Path $work -Force | Out-Null
[System.IO.File]::WriteAllBytes((Join-Path $work ([System.IO.Path]::GetFileName("[入力.mdの絶対パス]"))), [System.IO.File]::ReadAllBytes("[入力.mdの絶対パス]"))
[System.IO.File]::WriteAllBytes((Join-Path $work "md_with_navi_style.html"), [System.IO.File]::ReadAllBytes("[md_with_navi_style.htmlの絶対パス]"))
[System.IO.File]::WriteAllBytes((Join-Path $work "md_common_markdown_style.html"), [System.IO.File]::ReadAllBytes("[md_common_markdown_style.htmlの絶対パス]"))
$tmpInput  = Join-Path $work ([System.IO.Path]::GetFileName("[入力.mdのパス]"))
$tmpStyle  = Join-Path $work "md_with_navi_style.html"
powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "[PS1の絶対パス]" -InputFile $tmpInput -StyleFile $tmpStyle
$basename  = [System.IO.Path]::GetFileNameWithoutExtension("[入力.mdのパス]")
$tmpOutput = Join-Path $work "${basename}_navi.md"
[System.IO.File]::WriteAllBytes("[入力.mdと同じフォルダ]\${basename}_navi.md", [System.IO.File]::ReadAllBytes($tmpOutput))
Remove-Item $work -Recurse -Force
```

### ステップ5：結果報告

| 項目 | 内容 |
|------|------|
| 出力ファイル | 絶対パス |
| 入力行数 | XX行 |
| 出力行数 | XX行 |
| 目次エントリ数 | XX個（ナビのみ） |

---

## ゴッチャ（落とし穴）

- `$skillRoot = Join-Path (Get-Location) "..."` **絶対に使わない**（CWDが違う）。
- `-StyleFile` は常に絶対パスで明示する（省略すると `$PSScriptRoot` 相対になり壊れることがある）。
- `@md_with_navi_prompt.md` 自体は変換しない。
- `[名前]_navi.md` を入力した場合はそのファイルを上書き更新する（`_navi_navi.md` は作らない）。
- 複数ファイルは1ファイルずつ順番に処理する。

---

## スキルに同梱されているファイル

```
md-with-navi-generator/
  ├── SKILL.md                        ← このスキル定義（AIへの指示）
  ├── scripts/
  │   └── md_with_navi.ps1            ← 変換スクリプト本体（ナビ / -CssOnly）
  └── assets/
      ├── md_common_markdown_style.html  ← 通常Markdown共通スタイル
      └── md_with_navi_style.html        ← ナビ専用 CSS/JS
```
