<#
.SYNOPSIS
    Markdown にナビ用 HTML/CSS/JS を追加するか、-CssOnly で共通 CSS ブロックのみ先頭に埋め込むスクリプト

.NOTES
    ★ 通常の使い方：
      このスクリプトは単体で直接実行することはありません（可能ですが）。
      通常は同じフォルダにある「md_with_navi_prompt.md」をプロンプトとして
      Cursor（AI）に指示することでこのスクリプトが呼び出されて自動実行されます。

      【Cursorでの使い方】
        チャットで以下のように参照するだけでAIが自動的にこのスクリプトを実行します：
          @md_with_navi_prompt.md @[変換対象のmdファイル].md

.DESCRIPTION
    既定（-CssOnly なし）では以下を1回の実行で行う：
      1. CSS/JavaScriptの追加（md_with_navi_style.html から取得）
      2. サイドメニュー用HTML構造（div.flex-wrap / div.sub / div.main）の追加
      3. sectionタグの追加（level-X / chapter-X-Y クラス・ID付き）
      4. 目次（TOC）の自動生成（#chapter-X へのリンク付き）

    -CssOnly 指定時は、assets\md_common_markdown_style.html があればその全文を、なければ StyleFile 内の
      「通常Markdown共通スタイル」（▼〜▲）相当を抽出し、識別用 HTML コメントで囲んで本文の先頭へ埋め込む。
      ナビ用 div/section/TOC/目次用 JS は付与しない。
      出力先省略時は [元ファイル名]_css.md として生成（入力ファイルは変更しない）。
      入力ファイルが既に _css.md の場合は同一ファイルを上書き（冪等）。

    ★ 冪等性：ナビモードは既存ナビ HTML を除去してから再構築。CssOnly は毎回入力 .md から _css.md を再生成（入力が _css.md の場合は上書き）。

.PARAMETER InputFile
    処理対象のMarkdownファイルパス
.PARAMETER StyleFile
    ナビ専用 CSS/JS ファイルパス（省略時：assets\md_with_navi_style.html）
.PARAMETER CommonStyleFile
    通常Markdown共通スタイル（省略時：StyleFile と同じフォルダの md_common_markdown_style.html）。存在する場合は分割資産モード。
.PARAMETER OutputFile
    出力ファイルパス（省略時：[入力ファイル名]_navi.md ※既に _navi.md なら同一ファイルを上書き。CssOnly 時は省略で入力ファイルに上書き）
.PARAMETER CssOnly
    ナビ用 HTML/JS を付けず、md_with_navi_style.html 内「通常Markdown共通スタイル」ブロックのみを先頭に埋め込む（冪等）
.EXAMPLE
    .\md_with_navi.ps1 -InputFile "接続識別番号一覧画面_設計書.md"
    .\md_with_navi.ps1 -InputFile "C:\docs\設計書.md" -OutputFile "C:\docs\設計書_navi.md"
    .\md_with_navi.ps1 -InputFile "C:\docs\手順書.md" -StyleFile "...\assets\md_with_navi_style.html" -CssOnly
#>
param(
    [Parameter(Mandatory=$true)]
    [string]$InputFile,
    [string]$StyleFile = "",
    [string]$CommonStyleFile = "",
    [string]$OutputFile = "",
    [switch]$CssOnly
)

$_prevEAP = $ErrorActionPreference
$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
$scriptDir = $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path }
try {

Write-Host "========================================" -ForegroundColor Cyan
if ($CssOnly) {
    Write-Host " md_with_navi - Markdown共通CSS のみ埋め込み" -ForegroundColor Cyan
} else {
    Write-Host " md_with_navi - Markdown HTML構造変換" -ForegroundColor Cyan
}
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# --- ファイルパス解決 ---
$InputFile = (Resolve-Path $InputFile).ProviderPath

if ($CssOnly) {
    if ($OutputFile -eq "") {
        $inputDir  = Split-Path -Parent $InputFile
        $inputName = [System.IO.Path]::GetFileNameWithoutExtension($InputFile)
        if ($inputName -match '_css$') {
            $OutputFile = $InputFile  # _css.md を入力したときは上書き（冪等）
        } else {
            $OutputFile = Join-Path $inputDir "${inputName}_css.md"
        }
    }
} elseif ($OutputFile -eq "") {
    $inputDir = Split-Path -Parent $InputFile
    $inputName = [System.IO.Path]::GetFileNameWithoutExtension($InputFile)
    if ($inputName -match '_navi$') {
        $OutputFile = $InputFile
    } else {
        $OutputFile = Join-Path $inputDir "${inputName}_navi.md"
    }
}

if ($StyleFile -eq "") {
    $StyleFile = Join-Path (Join-Path $scriptDir "..") "assets\md_with_navi_style.html"
}

$StyleFile = (Resolve-Path -LiteralPath $StyleFile).ProviderPath

if ($CommonStyleFile -eq "") {
    $CommonStyleFile = Join-Path (Split-Path -Parent $StyleFile) "md_common_markdown_style.html"
}

$hasSplitAssets = (Test-Path -LiteralPath $CommonStyleFile)
if ($hasSplitAssets) {
    $CommonStyleFile = (Resolve-Path -LiteralPath $CommonStyleFile).ProviderPath
}

if (-not (Test-Path -LiteralPath $InputFile)) {
    Write-Host "エラー: 入力ファイルが見つかりません: $InputFile" -ForegroundColor Red
    exit 1
}
if (-not (Test-Path -LiteralPath $StyleFile)) {
    Write-Host "エラー: スタイルファイルが見つかりません: $StyleFile" -ForegroundColor Red
    exit 1
}
# --- UNCパス・ネットワークドライブ検出 → 一時フォルダ経由処理 ---
$tempDir = $null
$origInputFile  = $InputFile
$origOutputFile = $OutputFile
$origStyleFile  = $StyleFile
$origCommonFile = if ($hasSplitAssets) { $CommonStyleFile } else { "" }

$needsTemp = $InputFile.StartsWith("\\") -or $OutputFile.StartsWith("\\") -or $StyleFile.StartsWith("\\") -or $scriptDir.StartsWith("\\")
if ($hasSplitAssets) {
    $needsTemp = $needsTemp -or $CommonStyleFile.StartsWith("\\")
}

# ドライブレター形式のネットワークドライブも検出（WMI で確認）
if (-not $needsTemp -and $InputFile -match '^([A-Za-z]):') {
    $driveLetter = $Matches[1] + ":"
    try {
        $driveInfo = Get-WmiObject Win32_LogicalDisk -Filter "DeviceID='$driveLetter'" -ErrorAction SilentlyContinue
        if ($driveInfo -and $driveInfo.DriveType -eq 4) { $needsTemp = $true }
    } catch {}
}

if ($needsTemp) {
    Write-Host "ネットワークパス検出 - ローカル一時フォルダ経由で処理します" -ForegroundColor Yellow
    $tempDir = Join-Path $env:TEMP ("md_with_navi_" + [System.IO.Path]::GetRandomFileName().Replace(".", ""))
    New-Item -ItemType Directory -Path $tempDir -Force | Out-Null

    $tempInputFile  = Join-Path $tempDir ([System.IO.Path]::GetFileName($InputFile))
    $tempStyleFile  = Join-Path $tempDir ([System.IO.Path]::GetFileName($StyleFile))
    $tempOutputFile = Join-Path $tempDir ([System.IO.Path]::GetFileName($OutputFile))

    Write-Host "  一時フォルダ: $tempDir"
    Write-Host "  入力をコピー中..."
    [System.IO.File]::WriteAllBytes($tempInputFile, [System.IO.File]::ReadAllBytes($InputFile))
    $InputFile  = $tempInputFile
    $OutputFile = $tempOutputFile

    if ($CssOnly -and $hasSplitAssets) {
        $tempCommonFile = Join-Path $tempDir ([System.IO.Path]::GetFileName($CommonStyleFile))
        [System.IO.File]::WriteAllBytes($tempCommonFile, [System.IO.File]::ReadAllBytes($CommonStyleFile))
        $CommonStyleFile = $tempCommonFile
    } elseif ($CssOnly) {
        [System.IO.File]::WriteAllBytes($tempStyleFile, [System.IO.File]::ReadAllBytes($StyleFile))
        $StyleFile = $tempStyleFile
    } else {
        [System.IO.File]::WriteAllBytes($tempStyleFile, [System.IO.File]::ReadAllBytes($StyleFile))
        $StyleFile = $tempStyleFile
        if ($hasSplitAssets) {
            $tempCommonFile = Join-Path $tempDir ([System.IO.Path]::GetFileName($CommonStyleFile))
            [System.IO.File]::WriteAllBytes($tempCommonFile, [System.IO.File]::ReadAllBytes($CommonStyleFile))
            $CommonStyleFile = $tempCommonFile
        }
    }

    Write-Host "  コピー完了" -ForegroundColor Green
    Write-Host ""
}

Write-Host "入力:     $origInputFile"
Write-Host "スタイル: $origStyleFile"
if ($hasSplitAssets) { Write-Host "共通CSS: $origCommonFile" }
Write-Host "出力:     $origOutputFile"
if ($tempDir) { Write-Host "一時DIR:  $tempDir" -ForegroundColor DarkGray }
Write-Host ""

# ============================================================
# CssOnly: 通常Markdown共通スタイルのみ先頭へ（ナビ HTML/JS なし）
# ============================================================
if ($CssOnly) {
    if ($hasSplitAssets) {
        $commonStyleSnippet = [System.IO.File]::ReadAllLines($CommonStyleFile, $utf8NoBom)
    } else {
        $assetLines = [System.IO.File]::ReadAllLines($StyleFile, $utf8NoBom)
        $idxStart = -1
        $idxEnd = -1
        for ($i = 0; $i -lt $assetLines.Count; $i++) {
            $al = $assetLines[$i]
            if ($al -match '通常Markdown共通スタイル' -and $al -match '▼') { $idxStart = $i }
            elseif ($al -match '通常Markdown共通スタイル' -and $al -match '▲') { $idxEnd = $i; break }
        }
        if ($idxStart -lt 0 -or $idxEnd -lt 0 -or $idxEnd -lt $idxStart) {
            Write-Host "エラー: 共通スタイルが見つかりません。md_common_markdown_style.html を配置するか、単一ファイル md_with_navi_style.html（▼〜▲ 付き）を渡してください: $origStyleFile" -ForegroundColor Red
            if ($tempDir) { Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue }
            exit 1
        }
        $commonStyleSnippet = @($assetLines[$idxStart..$idxEnd])
    }

    $CSS_BLOCK_START = '<!-- start:md_with_navi-generator Markdown共通CSS -->'
    $CSS_BLOCK_END = '<!-- end:md_with_navi-generator Markdown共通CSS -->'

    $docLines = [System.IO.File]::ReadAllLines($InputFile, $utf8NoBom)
    Write-Host "入力行数: $($docLines.Count)"

    $stripped = New-Object System.Collections.ArrayList
    $skip = $false
    foreach ($line in $docLines) {
        $t = $line.Trim()
        if (-not $skip -and $t -eq $CSS_BLOCK_START) { $skip = $true; continue }
        if ($skip -and $t -eq $CSS_BLOCK_END) { $skip = $false; continue }
        if ($skip) { continue }
        [void]$stripped.Add($line)
    }
    while ($stripped.Count -gt 0 -and [string]::IsNullOrWhiteSpace([string]$stripped[0])) { $stripped.RemoveAt(0) }

    $outCss = New-Object System.Collections.ArrayList
    [void]$outCss.Add($CSS_BLOCK_START)
    [void]$outCss.Add('')
    foreach ($l in $commonStyleSnippet) { [void]$outCss.Add($l) }
    [void]$outCss.Add('')
    [void]$outCss.Add($CSS_BLOCK_END)
    [void]$outCss.Add('')
    foreach ($l in $stripped) { [void]$outCss.Add($l) }
    while ($outCss.Count -gt 0 -and [string]::IsNullOrWhiteSpace([string]$outCss[$outCss.Count - 1])) {
        $outCss.RemoveAt($outCss.Count - 1)
    }
    [void]$outCss.Add('')

    $bakTargetCss = if ($tempDir) { $origOutputFile } else { $OutputFile }
    if (Test-Path -LiteralPath $bakTargetCss) {
        $bakCss = $bakTargetCss + ".bak"
        [System.IO.File]::Copy($bakTargetCss, $bakCss, $true)
        Write-Host "  バックアップ: $bakCss" -ForegroundColor DarkGray
    }

    [System.IO.File]::WriteAllLines($OutputFile, $outCss, $utf8NoBom)

    if ($tempDir) {
        Write-Host "  ネットワーク出力先にコピー中..." -ForegroundColor Yellow
        [System.IO.File]::WriteAllBytes($origOutputFile, [System.IO.File]::ReadAllBytes($OutputFile))
        Write-Host "  コピー完了: $origOutputFile" -ForegroundColor Green
        Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "  一時フォルダ削除完了: $tempDir" -ForegroundColor DarkGray
    }

    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host " 共通CSS 埋め込み完了（$($outCss.Count) 行）" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "出力: $origOutputFile"
    Write-Host ""
    exit 0
}

# --- ファイル読み込み ---
$lines = [System.IO.File]::ReadAllLines($InputFile, $utf8NoBom)
Write-Host "入力行数: $($lines.Count)"

# --- CSS/JSヘッダー読み込み（分割資産時は共通＋ナビを連結） ---
if ($hasSplitAssets) {
    $commonLines = [System.IO.File]::ReadAllLines($CommonStyleFile, $utf8NoBom)
    $navOnlyLines = [System.IO.File]::ReadAllLines($StyleFile, $utf8NoBom)
    $cssJsHeader = $commonLines + @('') + $navOnlyLines
} else {
    $cssJsHeader = [System.IO.File]::ReadAllLines($StyleFile, $utf8NoBom)
}
Write-Host "CSS/JS:   $($cssJsHeader.Count) 行"

# ============================================================
# Phase 1: 既存HTML構造の除去（冪等性保証）
# ============================================================
Write-Host ""
Write-Host "[Phase 1] 既存HTML構造の除去..." -ForegroundColor Yellow

$h1Index = -1
$inCode = $false
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i].Trim() -match '^```') { $inCode = -not $inCode }
    if (-not $inCode -and $lines[$i] -match '^# [^#]') {
        $h1Index = $i
        break
    }
}
if ($h1Index -lt 0) {
    Write-Host "エラー: h1見出し（# ）が見つかりません" -ForegroundColor Red
    exit 1
}
Write-Host "  h1検出: $($h1Index)行目"

$cleanLines = New-Object System.Collections.ArrayList
$inCode = $false
$inToc = $false
$stripped = 0

for ($i = $h1Index; $i -lt $lines.Count; $i++) {
    $line = $lines[$i]
    $t = $line.Trim()

    if ($t -match '^```') {
        $inCode = -not $inCode
        [void]$cleanLines.Add($line)
        continue
    }
    if ($inCode) {
        [void]$cleanLines.Add($line)
        continue
    }

    # 目次ブロック除去
    if ($t -eq '<div class="sub">') { $inToc = $true; $stripped++; continue }
    if ($inToc -and $t -match '^</div><!-- end of sub -->') { $inToc = $false; $stripped++; continue }
    if ($inToc) { $stripped++; continue }

    # 構造HTMLタグの除去（エンコーディング非依存: 'start' + 'HTML' + '<!--' で判定）
    $skip = $false
    if ($t -match '^<!--' -and $t -match 'HTML' -and ($t -match 'start' -or $t -match 'end')) { $skip = $true }
    if ($t -match '^<div class="(flex-wrap|main)">$') { $skip = $true }
    if ($t -match '^</div><!-- end of (flex-wrap|main) -->$') { $skip = $true }
    if ($t -match '^<section class="level-\d+ chapter-[\d-]+"') { $skip = $true }
    if ($t -match '^</section>(\s*<!-- end of chapter-[\d-]+ -->)?$') { $skip = $true }
    if ($skip) { $stripped++; continue }

    [void]$cleanLines.Add($line)
}

# 連続する空行を最大2行に正規化
$normalized = New-Object System.Collections.ArrayList
$blankRun = 0
foreach ($line in $cleanLines) {
    if ($line.Trim() -eq '') {
        $blankRun++
        if ($blankRun -le 2) { [void]$normalized.Add($line) }
    } else {
        $blankRun = 0
        [void]$normalized.Add($line)
    }
}
$cleanLines = $normalized

Write-Host "  除去: $stripped 行 → クリーン: $($cleanLines.Count) 行"

# ============================================================
# Phase 2: 見出し解析
# ============================================================
Write-Host ""
Write-Host "[Phase 2] 見出し解析..." -ForegroundColor Yellow

$h1Text = ''
$h1Idx = -1
$inCode = $false
for ($i = 0; $i -lt $cleanLines.Count; $i++) {
    if ($cleanLines[$i].Trim() -match '^```') { $inCode = -not $inCode; continue }
    if (-not $inCode -and $cleanLines[$i].Trim() -match '^# ([^#].*)$') {
        $h1Text = $Matches[1].Trim()
        $h1Idx = $i
        break
    }
}
Write-Host "  h1: $h1Text"

$content = New-Object System.Collections.ArrayList
for ($i = $h1Idx + 1; $i -lt $cleanLines.Count; $i++) {
    [void]$content.Add($cleanLines[$i])
}

$headings = New-Object System.Collections.ArrayList
$ctr = @{}
for ($l = 2; $l -le 6; $l++) { $ctr[$l] = 0 }
$inCode = $false

for ($i = 0; $i -lt $content.Count; $i++) {
    $t = $content[$i].Trim()
    if ($t -match '^```') { $inCode = -not $inCode; continue }
    if ($inCode) { continue }

    if ($t -match '^(#{2,6}) (.+)$') {
        $level = $Matches[1].Length
        $text = $Matches[2]

        $ctr[$level]++
        for ($l = $level + 1; $l -le 6; $l++) { $ctr[$l] = 0 }

        $parts = @()
        for ($l = 2; $l -le $level; $l++) { $parts += $ctr[$l] }
        $chapId = "chapter-" + ($parts -join "-")

        [void]$headings.Add([PSCustomObject]@{
            Idx    = $i
            Level  = $level
            SecLvl = $level - 1
            Text   = $text
            ChapId = $chapId
        })
    }
}

Write-Host "  見出し数: $($headings.Count)"

# ============================================================
# Phase 3: sectionタグ挿入
# ============================================================
Write-Host ""
Write-Host "[Phase 3] sectionタグ挿入..." -ForegroundColor Yellow

$hMap = @{}
foreach ($h in $headings) { $hMap[$h.Idx] = $h }

$main = New-Object System.Collections.ArrayList
$stack = New-Object System.Collections.Stack

for ($i = 0; $i -lt $content.Count; $i++) {
    if ($hMap.ContainsKey($i)) {
        $h = $hMap[$i]

        while ($stack.Count -gt 0 -and $stack.Peek().Level -ge $h.Level) {
            $c = $stack.Pop()
            [void]$main.Add('')
            if ($c.SecLvl -eq 1) {
                [void]$main.Add("</section><!-- end of $($c.ChapId) -->")
            } else {
                [void]$main.Add('</section>')
            }
        }

        [void]$main.Add('')
        [void]$main.Add("<section class=`"level-$($h.SecLvl) $($h.ChapId)`" id=`"$($h.ChapId)`">")
        [void]$main.Add('')
        [void]$main.Add($content[$i])

        $stack.Push($h)
    } else {
        [void]$main.Add($content[$i])
    }
}

while ($stack.Count -gt 0) {
    $c = $stack.Pop()
    [void]$main.Add('')
    if ($c.SecLvl -eq 1) {
        [void]$main.Add("</section><!-- end of $($c.ChapId) -->")
    } else {
        [void]$main.Add('</section>')
    }
}

while ($main.Count -gt 0 -and $main[0].Trim() -eq '') { $main.RemoveAt(0) }

Write-Host "  メインコンテンツ: $($main.Count) 行"

# ============================================================
# Phase 4: 目次（TOC）生成
# ============================================================
Write-Host ""
Write-Host "[Phase 4] 目次生成..." -ForegroundColor Yellow

function Get-MdAnchor($text) {
    $a = $text.ToLower()
    $a = $a -replace '[&]', ''
    $a = $a -replace '\s+', '-'
    $a = $a -replace '[^\w\u3000-\u9fff\u30a0-\u30ff\u3040-\u309f\uff00-\uffef-]', ''
    $a = $a.Trim('-')
    $a = $a -replace '-{2,}', '-'
    return $a
}

$toc = New-Object System.Collections.ArrayList
[void]$toc.Add("- [$h1Text](#$(Get-MdAnchor $h1Text))")

foreach ($h in $headings) {
    $indent = '  ' * $h.SecLvl
    [void]$toc.Add("${indent}- [$($h.Text)](#$($h.ChapId))")
}

Write-Host "  目次エントリ: $($toc.Count) 件"

# ============================================================
# Phase 5: 最終出力の組み立て
# ============================================================
Write-Host ""
Write-Host "[Phase 5] 最終組み立て..." -ForegroundColor Yellow

# 構造マーカー
$markerStart = '<!-- start:サイドメニュー用HTML構造 -->'
$markerEnd   = '<!-- end:サイドメニュー用HTML構造 -->'

$out = New-Object System.Collections.ArrayList

foreach ($l in $cssJsHeader) { [void]$out.Add($l) }
[void]$out.Add('')

[void]$out.Add($markerStart)
[void]$out.Add('')
[void]$out.Add('<div class="flex-wrap">')
[void]$out.Add('')

[void]$out.Add("# $h1Text")
[void]$out.Add('')

[void]$out.Add('<div class="sub">')
[void]$out.Add('')
foreach ($l in $toc) { [void]$out.Add($l) }
[void]$out.Add('')
[void]$out.Add('</div><!-- end of sub -->')
[void]$out.Add('')

[void]$out.Add('<div class="main">')
[void]$out.Add('')
foreach ($l in $main) { [void]$out.Add($l) }
[void]$out.Add('')
[void]$out.Add('</div><!-- end of main -->')
[void]$out.Add('')
[void]$out.Add('</div><!-- end of flex-wrap -->')
[void]$out.Add('')
[void]$out.Add($markerEnd)

# ============================================================
# Phase 6: 正規化・バックアップ・書き込み
# ============================================================
Write-Host ""
Write-Host "[Phase 6] 正規化・書き込み..." -ForegroundColor Yellow

$final = New-Object System.Collections.ArrayList
$blankRun = 0
foreach ($l in $out) {
    if ($l.Trim() -eq '') {
        $blankRun++
        if ($blankRun -le 2) { [void]$final.Add($l) }
    } else {
        $blankRun = 0
        [void]$final.Add($l)
    }
}

while ($final.Count -gt 0 -and $final[$final.Count - 1].Trim() -eq '') {
    $final.RemoveAt($final.Count - 1)
}
[void]$final.Add('')

# バックアップ（ネットワーク経由の場合は実際の出力先ファイルをバックアップ）
$bakTargetOutput = if ($tempDir) { $origOutputFile } else { $OutputFile }
$bakTargetInput  = if ($tempDir) { $origInputFile  } else { $InputFile  }
if ((Test-Path $bakTargetOutput) -and ($bakTargetOutput -eq $bakTargetInput -or $bakTargetInput -match '_navi\.md$')) {
    $bak = $bakTargetOutput + ".bak"
    [System.IO.File]::Copy($bakTargetOutput, $bak, $true)
    Write-Host "  バックアップ: $bak"
}

[System.IO.File]::WriteAllLines($OutputFile, $final, $utf8NoBom)

# ネットワーク経由の場合、一時フォルダから実際の出力先にコピーして後始末
if ($tempDir) {
    Write-Host ""
    Write-Host "  ネットワーク出力先にコピー中..." -ForegroundColor Yellow
    [System.IO.File]::WriteAllBytes($origOutputFile, [System.IO.File]::ReadAllBytes($OutputFile))
    Write-Host "  コピー完了: $origOutputFile" -ForegroundColor Green
    Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  一時フォルダ削除完了: $tempDir" -ForegroundColor DarkGray
}

# ファイルハンドル・メモリの確実な解放（UNC環境でのセッション安定性向上）
[System.GC]::Collect()
[System.GC]::WaitForPendingFinalizers()

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host " 変換完了！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "出力: $origOutputFile ($($final.Count) 行)"
Write-Host ""
} finally {
    $ErrorActionPreference = $_prevEAP
}
