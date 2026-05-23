<!-- md_common_markdown_style.html: 通常Markdown共通スタイル（CssOnly は本ファイルのみ。ナビ時は md_with_navi_style.html と連結） -->
<!-- ▼通常Markdown共通スタイル（style.cssと同等） -->
<style>
/* Google Fontsのインポート */
@import url('https://fonts.googleapis.com/css2?family=Noto+Sans+JP:wght@100..900&family=Noto+Sans:ital,wght@0,100..900;1,100..900&display=swap');

/* 基本スタイル */
body {
    font-family: 'Noto Sans JP', -apple-system, BlinkMacSystemFont, "Segoe WPC", "Segoe UI", "Ubuntu", "Droid Sans", sans-serif; 
    padding: 0 12px;
    margin: 0 auto;
    font-size: 1rem; /* 基本フォントサイズを16pxに設定 */
    line-height: 1.5;
}

html {
    min-width: 200px;
    max-width: 1200px;
    margin: 0 auto; /* 中央寄せ */
}

a {
	text-decoration: none;
}

a:hover {
	text-decoration: underline;
}

/* 見出しスタイル */
h1, h2, h3 {
	font-weight: normal;
    margin-left: -0.6em;
}

h2 {
    margin-top: 3rem;
}
h3 {
    margin-top: 3rem;
}
h4 {
    margin-top: 2.5rem;
}
h5 {
    margin-top: 1.8rem;
}
h6 {
    margin-top: 1.6rem;
}
h2 + section > h3,
h2 + h3 {
    margin-top: 2rem;
}
h3 + section > h4,
h3 + h4 {
    margin-top: 2rem;
}
h4 + section > h5,
h4 + h5 {
    margin-top: 1.5rem;
}

h1 {
	font-size: 1.5em;
	padding: 0 0 0.3em 0.5em;
	line-height: 1.2;
    margin-bottom: 1em;
}

h2 {
	font-weight: normal;
	font-size: 2em;
	padding: 0 0 0.3em 0.2em;
	border-bottom-width: 2px;
	border-bottom-style: solid;
    margin-bottom: 0.9em;
}

h3 {
    font-size: 1.6em;
    background: #e4e6f6;
    padding: 0.35em 0.7em 0.2em;
    margin-bottom: 1em;
    border-radius: 6px;
}

h4 {
    font-size: 1.35em;
	border-left: 8px solid #8496d6;
    color :#4a5cc0;
    padding-left: 0.5em;
    margin-left: -0.2em;
    margin-bottom: 1.5rem;
}

h5 {
    font-size: 1.2em;
    margin-left: 0.5em;
    margin-bottom: 1em;
    padding-bottom: 0.3em;
    padding-left: 0.2em;
    border-bottom: 2px solid #8496d6;
}

h6 {
    font-size: 1.1em;
    margin-left: 1.2em;
    color :#4a5cc0;
    margin-bottom: 0.9em;
}
h6:before {
    content: "◆ ";
    color: #8496d6;
}

p {
    line-height: 1.4;
    margin-bottom: 0.5em;
}

ul, ol {
    padding-left: 46px;
	margin-bottom: 1.5em;
    margin-top: 0.5em;
}

li {
    padding-left: 0em;
    margin-bottom: 0.3em;
    list-style-position: outside;
    line-height: 1.45;
}
ol li {
    padding-left: 0.5em;
    margin-bottom: 0.5em;
}
/* 子リストの位置を調整 */
li ul {
    margin-top: 0.6em; 
    margin-left: 1em;
    padding-left: 25px;
    list-style-type: disclosure-closed;
}
li ol {
    margin-top: 0.6em; 
    padding-left: 25px;
}
li ul li,
li ol li{
    margin-top: 0.5em;
    margin-bottom: 0.5em;
}
li ul li:last-child,
li ol li:last-child{
    margin-bottom: 1.1em;
}

li > p {
    margin-bottom: 0.5em;
    margin-top: 0;
    margin-left: 1.2em;
}

/* 引用スタイル */
blockquote {
	background: #f6f8ff;
	border-left: 7px solid #9aacf0;
	margin: 1.5em 2em 2em 3.5em;
	padding: 1em 1em 1em 2.5em;
	font-size: 0.95em;
}
blockquote > p {
    margin: 0.5em 0 0.5em 0;
}
blockquote > p:first-child {
	margin-top: 0;
}
blockquote > p:last-child {
	margin-bottom: 0;
}

/* コードスタイル */
code {
	font-family: Menlo, Monaco, Consolas, "Droid Sans Mono", "Courier New", monospace, "Droid Sans Fallback";
	line-height: 1.357em;
}

pre {
    background-color: #FAFAFA; 
    border: 1px solid #cccccc;
    border-radius: 3px;
    overflow-x: auto;
    white-space: pre-wrap;
    overflow-wrap: break-word;
    padding: 12px; 
    line-height: 19px;
    font-size: 1em;
    margin: 1.5em 0px;
}

pre:not(.hljs) {
	padding: 10px; 
}

pre code {
	color: black;
	tab-size: 4;
}

/* **字下げまとめ（※見出し以外）** */
ul, ol {margin-left: 1.8em;}
p      {margin-left: 3.3em; text-indent: -1em;}
table  {margin-left: 2.7em;}
pre    {margin-left: 3.2em;}

/* ページブレーク */
.page {
	page-break-after: always;
}

/* 画像スタイル */
img {
	max-width: 60%;
    height: auto;
	max-height: 60%;
	display: block; 
	border: 2px solid #BBB;
    padding: 5px;
    margin: 1em 0.5em 1.5em; 
}

/* 表 */
table {
	margin-bottom: 2em;
    margin-top: 1.2em;
    font-size: 0.95em;
}
table thead {
	background-color: #F0f0f0;
}
table td, table th {
	border: 1px solid #CCC;
}

/* その他のスタイル */
.emoji {
	height: 1.4em;
}

/* インラインコードスタイル */
:not(pre):not(.hljs) > code {
	color: #e94E35; 
	font-size: 0.9em;
	font-weight: bold;
}

/* Mermaidコードブロックのスタイル */
pre > code.language-mermaid > .mermaid {
	text-align: center;
	margin: 0 auto; 
	border: 0px; 
}

/* 見切れ対策 */
.mermaid svg foreignObject {
	overflow: visible !important;
}
.mermaid svg p {
	text-indent: 0;
}
.mermaid svg .edgeLabel p {
	padding: 0.3em 0.5em 0.2em;
	font-weight: bold;
}


body.wordWrap pre {
	white-space: pre-wrap;
}

body > hr {
	display: none;
}

hr {
    margin: 1.5em 0;
}

</style>
<!-- ▲通常Markdown共通スタイル（style.cssと同等） -->

<!-- md_with_navi_style.html: サイドバー目次ナビ用スタイル＋JS。共通スタイルは md_common_markdown_style.html（スクリプトが先に連結） -->

<!-- ▼HTML目次メニュー用スタイル＋JS -->
<style>
/* CSS Reset & Basics（HTMLメニュー用CSS） */
:root { --sidebar-width: 420px; --main-max-width: 1520px; --primary-color: #2563eb; --text-color: #334155; --bg-color: #ffffff; --sidebar-bg: #ffffff; }

/* Force Reset html/body to override style.css */
html { 
  scroll-behavior: auto !important; /* JS handles smooth scroll to avoid conflict */
  max-width: none !important; 
  margin: 0 !important; 
  padding: 0 !important;
  width: 100%;
}
body { 
  margin: 0 !important; 
  padding: 0 !important; 
  font-family: "Helvetica Neue", Arial, "Hiragino Kaku Gothic ProN", "Hiragino Sans", Meiryo, sans-serif; 
  color: var(--text-color); 
  background: var(--bg-color); 
  line-height: 1.6; 
  overflow-x: hidden; 
  width: 100%;
  max-width: none !important;
}
* { box-sizing: border-box; }

/* Sidebar (.sub) */
.sub {
  position: fixed; top: 0; left: 0; bottom: 0;
  width: var(--sidebar-width);
  background: var(--sidebar-bg);
  border-right: 1px solid #e2e8f0;
  overflow-y: auto;
  z-index: 100;
  padding: 62px 20px 40px; /* Top padding for toggle button */
  transform: translateX(0);
  transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 4px 0 24px rgba(0,0,0,0.02);
}
.sub.closed { transform: translateX(calc(var(--sidebar-width) * -1)); }

/* Sidebar Content Styles */
.sub h2 { font-size: 1.25rem; margin: 0 0 1.5rem; padding-bottom: 0.5rem; border-bottom: 2px solid #e2e8f0; color: #1e293b; }
.sub ul { list-style: none; padding: 0; margin: 0; }
.sub ul ul { padding-left: 1.2rem; margin-top: 0.25rem; }
.sub li {  }
.sub li  {
  margin-top: 0.2em;
  margin-bottom: 0.2em;
}
/* 目次タイトル */
.sub>ul>li>a  {
  margin-bottom: 1em;
}
/* 最上位レベル */
.sub>ul>li>ul>li>a  {
  font-weight: bold;
  font-size: 1rem;
  background: #d2d8e0;
  padding: 0.7rem 0.8rem 0.5rem;
}
/* 二階層レベル */
.sub>ul>li>ul>li>ul>li>a  {
  font-weight: bold;
  font-size: 0.95rem;
}
.sub a {
  display: block; padding: 0.4rem 0.8rem 0.3rem;
  text-decoration: none; 
  /* color: #64748b; */
  color: #34445b;
  font-size: 0.9rem; border-radius:3px;
  transition: all 0.1s ease;
  border-left: 3px solid transparent;
  background: #F4F6F8; 
  line-height: 1.3;
}
.sub a:focus { 
  outline: none;
}
.sub a:active { 
    position: relative;
    top: 1px;
}
.sub a:hover { 
  background: #e3f0ff; color: var(--primary-color);
  /* color: #0f172a;  */
}
.sub li.active > a {
  background: #eff6ff; color: var(--primary-color);
  border-left-color: var(--primary-color);
  font-weight: 600;
}

/* h1 */
h1 {
  margin-left: var(--sidebar-width);
  padding: 5px 20px 10px;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}
/* Main Content (.main) */
.main {
  max-width: var(--main-max-width);
  /* Default state: pushed by sidebar */
  margin-left: var(--sidebar-width);
  padding: 0 60px 40px;
  transition: margin-left 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  min-height: 100vh;
  box-sizing: border-box;
}

/* Centering Logic for Wide Screens */
@media (min-width: 1550px) { /* 1100px (main) + 420px (sidebar) + padding buffer */
  .main {
    /* Center in the remaining space: (100vw - sidebar) / 2 - (main / 2) + sidebar 
       = 50vw - 210 + 420 - 550 = 50vw - 340 ... complicated.
       
       Easier:
       margin-left: auto; margin-right: auto;
       But we need to respect the sidebar space.
       
       Method: 
       padding-left: sidebar-width (on body or wrapper) and main is centered? 
       No, sidebar is fixed.
       
       We can set margin-left to:
       calc(var(--sidebar-width) + (100vw - var(--sidebar-width) - var(--main-max-width)) / 2)
    */
    margin-left: calc(var(--sidebar-width) + max(0px, (100vw - var(--sidebar-width) - var(--main-max-width)) / 2));
    margin-right: auto; /* Ensure right margin is auto to balance if needed, though formula handles left */
  }
}

h1.expanded    { margin-left: 0; padding-left: 80px;}
.main.expanded { 
  margin-left: auto !important; 
  margin-right: auto !important; 
  max-width: var(--main-max-width);
}

/* Toggle Button */
.menu-toggle {
  position: fixed; top: 7px; left: 18px;
  width: 44px; height: 44px;
  background: #fff; border: 1px solid #e2e8f0;
  border-radius: 8px; cursor: pointer;
  display: flex; flex-direction: column;
  justify-content: center; align-items: center;
  gap: 5px; z-index: 1000;
  box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
  transition: all 0.2s ease;
}
.menu-toggle:hover { background: #f8fafc; transform: translateY(-1px); box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1); }
.menu-toggle span {
  display: block; width: 20px; height: 2px;
  background: #334155; border-radius: 2px;
  transition: all 0.3s ease;
}
/* Toggle Active State */
.menu-toggle.active span:nth-child(1) { transform: translateY(7px) rotate(45deg); }
.menu-toggle.active span:nth-child(2) { opacity: 0; }
.menu-toggle.active span:nth-child(3) { transform: translateY(-7px) rotate(-45deg); }

/* Back to Top Button */
.back-to-top {
  position: fixed; bottom: 30px; right: 30px;
  width: 50px; height: 50px;
  background: var(--primary-color); color: #fff;
  border-radius: 50%;
  display: flex; align-items: center; justify-content: center;
  cursor: pointer; opacity: 0; visibility: hidden;
  transform: translateY(20px);
  transition: all 0.3s ease;
  box-shadow: 0 10px 15px -3px rgba(37, 99, 235, 0.3);
  z-index: 9999;
}
.back-to-top.visible { opacity: 1; visibility: visible; transform: translateY(0); }
.back-to-top:hover { transform: translateY(-4px); box-shadow: 0 20px 25px -5px rgba(37, 99, 235, 0.4); }
.back-to-top svg { width: 24px; height: 24px; fill: none; stroke: currentColor; stroke-width: 2.5; stroke-linecap: round; stroke-linejoin: round; }

</style>

<script>
document.addEventListener('DOMContentLoaded', () => {
  // --- UI Generation ---
  const toggleBtn = document.createElement('div');
  toggleBtn.className = 'menu-toggle active';
  toggleBtn.innerHTML = '<span></span><span></span><span></span>';
  document.body.appendChild(toggleBtn);

  const topBtn = document.createElement('div');
  topBtn.className = 'back-to-top';
  topBtn.innerHTML = '<svg viewBox="0 0 24 24"><path d="M12 19V5M5 12l7-7 7 7"/></svg>';
  document.body.appendChild(topBtn);

  // --- State & Layout ---
  const h1 = document.querySelector('h1');
  const sub = document.querySelector('.sub');
  const main = document.querySelector('.main');
  const isMobile = window.innerWidth <= 768;
  let isMenuOpen = !isMobile;
  let isClickScrolling = false;
  
  const setMenuState = (isOpen) => {
    isMenuOpen = isOpen;
    if (isOpen) {
      sub.classList.remove('closed');
      sub.classList.add('open');
      if(main) main.classList.remove('expanded');
      if(h1) h1.classList.remove('expanded');
      toggleBtn.classList.add('active');
    } else {
      sub.classList.add('closed');
      sub.classList.remove('open');
      if(main) main.classList.add('expanded');
      if(h1) h1.classList.add('expanded');
      toggleBtn.classList.remove('active');
    }
  };
  setMenuState(isMenuOpen);

  toggleBtn.addEventListener('click', () => setMenuState(!isMenuOpen));

  // --- Helper: Normalize String for Matching ---
  // Removes ALL non-alphanumeric chars (including spaces, dots, symbols) and lowercases.
  // This is the most aggressive normalization to match "1.4.2" with "142" etc.
  const normalize = (str) => {
    return (str || '').replace(/[^a-zA-Z0-9\u4e00-\u9faf\u3040-\u309f\u30a0-\u30ff]/g, '').toLowerCase();
  };

  // --- Helper: Find Target Element from Link ---
  // Strategy: 
  // 1. Try ID (exact, decoded, fuzzy)
  // 2. Try Text Content Matching (exact, fuzzy)
  const getTargetFromLink = (link) => {
    const href = link.getAttribute('href');
    if (!href || !href.startsWith('#')) return null;
    
    const rawId = href.substring(1);
    const linkText = link.textContent;
    let decodedId = rawId;
    try { decodedId = decodeURIComponent(rawId); } catch(e){}

    // 1. ID Search
    let target = document.getElementById(rawId) || document.getElementById(decodedId);
    if (target) return target;

    // 2. Text Content Search (Primary Strategy for Broken IDs)
    const headers = document.querySelectorAll('h1, h2, h3, h4, h5, h6');
    const linkTextNorm = normalize(linkText);
    const idNorm = normalize(decodedId);

    for (const h of headers) {
      const hTextNorm = normalize(h.textContent);
      const hIdNorm = normalize(h.id);

      // Match by Text Content (Exact Normalized)
      if (hTextNorm === linkTextNorm) return h;
      
      // Match by ID (Exact Normalized)
      if (hIdNorm === idNorm) return h;

      // Partial Match (for tricky cases like "Q5-1..." vs "Q51...")
      // If one contains the other and length difference is small, it's likely a match
      if (linkTextNorm.length > 2 && hTextNorm.includes(linkTextNorm)) return h;
      if (hTextNorm.length > 2 && linkTextNorm.includes(hTextNorm)) return h;
    }
    
    return null;
  };

  // --- Smooth Scroll Logic ---
  // Using scrollIntoView for better compatibility with sticky elements/padding
  const smoothScrollToElement = (element) => {
    if (!element) return;
    const headerOffset = 80;
    const elementPosition = element.getBoundingClientRect().top;
    const offsetPosition = elementPosition + window.pageYOffset - headerOffset;

    // Custom smooth scroll for speed control
    const startPosition = window.pageYOffset;
    const distance = offsetPosition - startPosition;
    const duration = 600; // Duration in ms (smaller = faster)
    let start = null;

    const step = (timestamp) => {
      if (!start) start = timestamp;
      const progress = timestamp - start;
      const percent = Math.min(progress / duration, 1);
      
      // Ease-out cubic function: 1 - pow(1 - x, 3)
      const ease = 1 - Math.pow(1 - percent, 3);
      
      window.scrollTo(0, startPosition + distance * ease);

      if (progress < duration) {
        window.requestAnimationFrame(step);
      }
    };

    window.requestAnimationFrame(step);
  };

  // --- Navigation & TOC Logic ---
  const tocLinks = document.querySelectorAll('.sub a');
  const linkToTargetMap = new Map(); // Link -> Target Element

  tocLinks.forEach(link => {
    const target = getTargetFromLink(link);
    if (target) {
      linkToTargetMap.set(link, target);
      
      // Assign ID if missing (for potential reverse lookup or stability)
      if (!target.id) target.id = 'gen-' + Math.random().toString(36).substr(2, 9);

      link.onclick = (e) => {
        e.preventDefault();
        if (window.innerWidth <= 768) setMenuState(false);

        isClickScrolling = true;

        document.querySelectorAll('.sub li').forEach(li => li.classList.remove('active'));
        let cur = link.parentElement;
        while (cur && (cur.tagName === 'LI' || cur.tagName === 'UL')) {
          if (cur.tagName === 'LI') cur.classList.add('active');
          cur = cur.parentElement;
          if (cur.classList.contains('sub')) break;
        }

        smoothScrollToElement(target);

        setTimeout(() => { isClickScrolling = false; }, 700);
      };
    }
  });

  // --- Scroll Spy (Intersection Observer) ---
  const observerCallback = (entries) => {
    if (isClickScrolling) return;

    const visibleEntries = entries.filter(e => e.isIntersecting);
    if (visibleEntries.length === 0) return;

    // Sort by vertical position (top) to find the top-most visible header
    visibleEntries.sort((a, b) => a.boundingClientRect.top - b.boundingClientRect.top);
    
    const targetEntry = visibleEntries[0];
    const targetElement = targetEntry.target;

    // Find corresponding link
    let activeLink = null;
    for (const [link, target] of linkToTargetMap.entries()) {
      if (target === targetElement) {
        activeLink = link;
        break;
      }
    }

    if (activeLink) {
      // Remove all active classes
      document.querySelectorAll('.sub li').forEach(li => li.classList.remove('active'));
      
      // Add active to current and parents
      let current = activeLink.parentElement; // li
      while (current && (current.tagName === 'LI' || current.tagName === 'UL')) {
         if (current.tagName === 'LI') current.classList.add('active');
         current = current.parentElement;
         if (current.classList.contains('sub')) break;
      }

      // Auto-scroll sidebar
      const menuRect = sub.getBoundingClientRect();
      const linkRect = activeLink.getBoundingClientRect();
      if (linkRect.top < menuRect.top + 50 || linkRect.bottom > menuRect.bottom - 50) {
         activeLink.scrollIntoView({ behavior: 'smooth', block: 'center' });
      }
    }
  };

  const observer = new IntersectionObserver(observerCallback, {
    rootMargin: '-10% 0px -70% 0px',
    threshold: 0 // Trigger as soon as any part is visible
  });

  // Observe all identified targets
  linkToTargetMap.forEach(target => observer.observe(target));

  // --- Back to Top ---
  topBtn.addEventListener('click', () => {
    // Custom smooth scroll for speed control
    const startPosition = window.pageYOffset;
    const distance = -startPosition;
    const duration = 400; // Duration in ms (smaller = faster)
    let start = null;

    const step = (timestamp) => {
      if (!start) start = timestamp;
      const progress = timestamp - start;
      const percent = Math.min(progress / duration, 1);
      
      const ease = 1 - Math.pow(1 - percent, 3);
      
      window.scrollTo(0, startPosition + distance * ease);

      if (progress < duration) {
        window.requestAnimationFrame(step);
      }
    };

    window.requestAnimationFrame(step);
  });

  const handleScroll = () => {
    const scrollY = window.scrollY || document.documentElement.scrollTop;
    if (scrollY > 300) {
      topBtn.classList.add('visible');
    } else {
      topBtn.classList.remove('visible');
    }
  };
  
  window.addEventListener('scroll', handleScroll, { passive: true });
});
</script>
<!-- ▲HTML目次メニュー用スタイル＋JS -->

<!-- start:サイドメニュー用HTML構造 -->

<div class="flex-wrap">

# `novel-one` スキル作成プラン

<div class="sub">

- [`novel-one` スキル作成プラン](#novel-one-スキル作成プラン)
  - [1. プロジェクトのゴールとスコープ](#chapter-1)
    - [ゴール](#chapter-1-1)
    - [スキルのスコープ外](#chapter-1-2)
    - [体験原則](#chapter-1-3)
  - [2. ユーザー確認済みの確定設計判断](#chapter-2)
  - [3. 共通執筆ルール・設定情報の取り扱い](#chapter-3)
    - [方針](#chapter-3-1)
    - [配置](#chapter-3-2)
    - [優先順位](#chapter-3-3)
  - [4. スキルのディレクトリ構成](#chapter-4)
    - [各ファイルの目的（progressive disclosure）](#chapter-4-1)
  - [5. メインワークフロー（SKILL.md に集約）](#chapter-5)
    - [Phase 0: 起動・スコープ識別](#chapter-5-1)
    - [Phase 1: 小説フォルダのセットアップ](#chapter-5-2)
    - [Phase 2: バリデーション](#chapter-5-3)
    - [Phase 3: 資料読み込み・追加調査確認](#chapter-5-4)
    - [Phase 4: 物語方向性の提案](#chapter-5-5)
    - [Phase 5: 執筆直前の最終確認](#chapter-5-6)
    - [Phase 6: アウトライン生成](#chapter-5-7)
    - [Phase 7: 章ごとの執筆（per_chapter_confirm）](#chapter-5-8)
    - [Phase 8: 完了処理](#chapter-5-9)
  - [6. `scripts/count_chars.py` 仕様](#chapter-6)
  - [7. SKILL.md の design（要点）](#chapter-7)
  - [8. ファイル別の主要記載内容（実装時の指針）](#chapter-8)
    - [`SKILL.md`](#chapter-8-1)
    - [`references/common-writing-rules.md`](#chapter-8-2)
    - [`references/workflow-detail.md`](#chapter-8-3)
    - [`assets/novel-rules-template.md`](#chapter-8-4)
    - [`assets/outline-template.md`](#chapter-8-5)
    - [`assets/proposal-template.md`](#chapter-8-6)
    - [`scripts/count_chars.py`](#chapter-8-7)
  - [9. 実装ステップ（着手後の作業順序）](#chapter-9)
  - [10. 【最終フェーズ】要件カバレッジ・チェックリスト](#chapter-10)
    - [10.1 メタ要件](#chapter-10-1)
    - [10.2 共通設定ファイル](#chapter-10-2)
    - [10.3 小説ごとのフォルダ管理](#chapter-10-3)
    - [10.4 インプット資料](#chapter-10-4)
    - [10.5 バリデーション](#chapter-10-5)
    - [10.6 執筆ルール・設定](#chapter-10-6)
    - [10.7 物語の進行・表現提案シーケンス](#chapter-10-7)
    - [10.8 執筆直前の最終確認シーケンス](#chapter-10-8)
    - [10.9 アウトライン生成](#chapter-10-9)
    - [10.10 文字数カウント](#chapter-10-10)
    - [10.11 アウトプット](#chapter-10-11)
    - [10.12 生成小説の中身要件](#chapter-10-12)
    - [10.13 備忘録メモ](#chapter-10-13)
    - [10.14 スキル作成ベストプラクティス遵守（`cursor-skill-manager`）](#chapter-10-14)

</div><!-- end of sub -->

<div class="main">

実在の著名人について、伝記的事実をベースに脚色を許容した**エンターテイメント小説**を、Cursor 上で対話的に汎用生成するためのスキルを設計する。本プランは実装着手前の最終設計図であり、最終フェーズに**要件カバレッジ・チェックリスト**を含む。

---


<section class="level-1 chapter-1" id="chapter-1">

## 1. プロジェクトのゴールとスコープ


<section class="level-2 chapter-1-1" id="chapter-1-1">

### ゴール
- ユーザーが指定した著名人について、`@docs/` のイーロン・マスク編サンプルと同等以上の品質・没入感の小説を、汎用的に生成できる Cursor Agent Skill を構築する。
- 読者は楽しみながら読み終えた結果、その人物の事実・思想・専門知識を自然に理解できる状態になる。


</section>

<section class="level-2 chapter-1-2" id="chapter-1-2">

### スキルのスコープ外
- **DeepResearch そのもの** はスキル範囲外（ユーザーが手動実施し、結果ファイルを所定フォルダへ投入する前提）。


</section>

<section class="level-2 chapter-1-3" id="chapter-1-3">

### 体験原則
- **ユーザーは何も考えなくてよい**：プロンプト工夫不要、対話式で具体的に指示される。
- **デフォルト設定優先・固有設定で上書き可**：共通ルールは固定参照ファイル、各小説固有の決定は小説フォルダ直下の固有ルールファイル。

---


</section>

</section><!-- end of chapter-1 -->

<section class="level-1 chapter-2" id="chapter-2">

## 2. ユーザー確認済みの確定設計判断

下記はすべて、本プラン作成前のユーザー回答に基づく確定事項。

| # | 項目 | 決定 | 根拠 |
|---|------|------|------|
| 1 | スキル保存場所 | **個人スキル** `~/.cursor/skills/novel-one/` | ユーザー回答「personal」。他ワークスペースから再利用可能。 |
| 2 | 章ごとの生成フロー | **1章生成 → 文字数報告 → ユーザー OK で次章へ** | ユーザー回答「per_chapter_confirm」。品質コントロール最重視。 |
| 3 | 文字数カウントスクリプト言語 | **Python** | ユーザー回答「python」。Windows でも標準的に存在、Markdown 読み込みが平易。 |
| 4 | インターネット追加調査 | **AI が必要と判断したら自動使用、参照 URL を出力にログ記録** | ユーザー回答「auto_with_log」。利便性と透明性の両立。 |
| 5 | デフォルト文字数 | **1章 3,500〜4,500字 / 全体3〜4万字（中編）** | ユーザー回答「keep_elon_default」。サンプル小説と同条件で再現性を担保。 |

---


</section><!-- end of chapter-2 -->

<section class="level-1 chapter-3" id="chapter-3">

## 3. 共通執筆ルール・設定情報の取り扱い


<section class="level-2 chapter-3-1" id="chapter-3-1">

### 方針
- ベースは `@docs/小説執筆ルール・設定情報.md` を**まずコピー**し、それをスキル用に汎用化する（ユーザー指示「ベースにするのは、『…』。まずはこのファイル自体をコピーしてしまい、それを今回の汎用スキルに最適な状態に訂正していく」に従う）。
- イーロン・マスクに特化した記述（例：『暗闇の蝋燭を護る者』、プレトリア、救済願望と支配欲、調査レポート2点固有名、2026年5月時点の事実、マークの胃薬・エミリーといった**役割を超えた個別キャラ詳細**）は、**削除または汎用記述化**する。
- 一方、汎用ルールとして成立する記述（事実との整合性、創作の許可、会話劇重視、ブレ禁止、自然な組み込み、1章あたり文字数規定、自己検証など）は**そのまま継承**する。
- ユーザー指示で**役割と名前が固定**されている下記は、汎用ルールに**verbatim** で組み込む：
  - 名前：**マーク・レノックス**
  - 役割：**読者の代弁者・観測者。彼との対話を通じて、主人公の個性や専門知識を読者に自然に解説する。**
  - 通常は幼少期は登場しなくてよい等の補足ルール。


</section>

<section class="level-2 chapter-3-2" id="chapter-3-2">

### 配置
- 共通ルールファイル：`~/.cursor/skills/novel-one/references/common-writing-rules.md`
- スキル起動時に毎回参照（SKILL.md から `references/` への 1 段階リンク）。


</section>

<section class="level-2 chapter-3-3" id="chapter-3-3">

### 優先順位
1. **小説ごとの固有設定**（小説フォルダ直下の `[コードネーム]_writing-rules.md`）が最優先
2. その次に **common-writing-rules.md**
3. その次にAIの一般知識

---


</section>

</section><!-- end of chapter-3 -->

<section class="level-1 chapter-4" id="chapter-4">

## 4. スキルのディレクトリ構成

```text
~/.cursor/skills/novel-one/
├── SKILL.md                              # 起動指示・ワークフロー全体オーケストレーション
├── references/
│   ├── common-writing-rules.md           # 共通執筆ルール・設定情報（汎用化版・常時参照）
│   └── workflow-detail.md                # フェーズごとの詳細手順・対話テンプレ（必要時のみ参照）
├── assets/
│   ├── novel-rules-template.md           # 小説固有ルール・設定ファイルのテンプレ
│   ├── outline-template.md               # アウトライン Markdown テンプレ
│   └── proposal-template.md              # 物語方向性「複数案+融合案」提示用テンプレ
└── scripts/
    └── count_chars.py                    # 章 Markdown の文字数カウント (Python)
```


<section class="level-2 chapter-4-1" id="chapter-4-1">

### 各ファイルの目的（progressive disclosure）
- **SKILL.md（500行以内）**：起動直後のオーケストレーション・フェーズ進行・主要ルール集約。
- **references/common-writing-rules.md**：起動時に常時参照される共通ルールの本体。
- **references/workflow-detail.md**：各フェーズの具体的対話例・分岐パターン（必要時のみ参照、容量節約のため）。
- **assets/\***：実際に生成物のテンプレートとして読み込んで複製・改変するソース。
- **scripts/count_chars.py**：実行型ユーティリティ。`--help` 実装、Markdown ファイルパスを引数で受け取り標準出力に文字数を返す。

---


</section>

</section><!-- end of chapter-4 -->

<section class="level-1 chapter-5" id="chapter-5">

## 5. メインワークフロー（SKILL.md に集約）

スキル起動時に下記フェーズで進む。**各フェーズの開始時に必ず判断根拠を明示**するルールを SKILL.md に明記する。


<section class="level-2 chapter-5-1" id="chapter-5-1">

### Phase 0: 起動・スコープ識別
- ユーザーの指示から「新規小説作成」か「既存小説への作業継続」かを判定。
- 既存フォルダ指定がある場合、その小説フォルダ配下の `input/` `output/` 状態を確認。
- 既存の小説固有ルールファイルがあれば優先参照。


</section>

<section class="level-2 chapter-5-2" id="chapter-5-2">

### Phase 1: 小説フォルダのセットアップ
- 新規の場合、ワークスペース直下に `YYYYMMDD_[コードネーム未定]` フォルダを作成（または既に手動作成済みなら検出のみ）。
- `[コードネーム未定]` は方向性決定後にリネーム（ユーザーに半角英数コードネームを提案・承認）。
- `input/`、`output/` を作成（既に存在する場合はスキップ）。
- **ユーザー手動セットアップでの起動互換**：ユーザーが事前に `YYYYMMDD_xxx/input/` を作って資料を置いた状態でフォルダ指定起動した場合も、検出して滞りなく次フェーズへ進む。


</section>

<section class="level-2 chapter-5-3" id="chapter-5-3">

### Phase 2: バリデーション
- `input/` 配下に小説素材ファイル（DeepResearch 結果など）が**最低1個**あるかチェック。
- ゼロ件なら**中断**し、ユーザーに「`input/` に資料ファイルを置いてください」と明示。
- 1個以上ある場合でも、各ファイルを読み込み、量と内容を評価。条件を満たす小説を執筆するのに**情報が不足**と判断したら、何が足りないかを示して**中断**してユーザーに伝える。


</section>

<section class="level-2 chapter-5-4" id="chapter-5-4">

### Phase 3: 資料読み込み・追加調査確認
- `input/` 配下の全ファイル（複数可）を読み込んで内容を要約。
- 不足箇所・深堀りしたい論点があれば、`WebSearch` / `WebFetch` で補完（参照 URL を後で `output/research-log.md` に記録）。


</section>

<section class="level-2 chapter-5-5" id="chapter-5-5">

### Phase 4: 物語方向性の提案
- `assets/proposal-template.md` をベースに、**複数案（最低3案）+ 全融合案**をチャットに提示。
- 各案について「視点・テーマ軸・トーン・特徴・メリット・デメリット」を含める。
- 「どの案を選ぶべきかユーザーが判断するのを助けるポイント」を必ず併記。
- 方針決定後、`assets/novel-rules-template.md` を複製して小説フォルダ直下に `[コードネーム]_writing-rules.md` を新規作成（既存なら更新）。
- このタイミングで**コードネーム**を確定し、`YYYYMMDD_[コードネーム]` にフォルダリネーム。


</section>

<section class="level-2 chapter-5-6" id="chapter-5-6">

### Phase 5: 執筆直前の最終確認
- コアテーマ・視点（三人称一元視点など）・1章あたりの文字数・全体ボリューム・章数目安・マーク・レノックスの登場タイミング設定などをチャット欄に整理して提示し、ユーザーの最終 OK を取る。
- 変更指示があれば固有ルールファイルに反映。


</section>

<section class="level-2 chapter-5-7" id="chapter-5-7">

### Phase 6: アウトライン生成
- `assets/outline-template.md` ベースで章構成と各章概要を生成し、`output/outline.md` に出力。
- ユーザーレビュー → 修正反映ループ。OK が出たら次フェーズへ。


</section>

<section class="level-2 chapter-5-8" id="chapter-5-8">

### Phase 7: 章ごとの執筆（per_chapter_confirm）
1. 第N章 Markdown を `output/chapter-NN.md` に生成。
2. 即座に `scripts/count_chars.py output/chapter-NN.md` を実行し、結果をチャットに表示。
3. 文字数が **3,500字を下回っていれば自動で加筆・再生成**（共通ルールの絶対条件）。
4. ユーザーに「この章は OK ですか？修正希望ありますか？次章へ進みますか？」と確認。
5. OK が出たら次章へ。修正指示があれば反映してループ。
6. 全章完了まで繰り返す。


</section>

<section class="level-2 chapter-5-9" id="chapter-5-9">

### Phase 8: 完了処理
- `output/research-log.md` にネット調査の参照 URL を記録（使用した場合のみ）。
- 全体の文字数集計をチャット報告。
- 必要に応じて `output/README.md` 的なインデックスを生成。

---


</section>

</section><!-- end of chapter-5 -->

<section class="level-1 chapter-6" id="chapter-6">

## 6. `scripts/count_chars.py` 仕様

- 引数：1つ以上の Markdown ファイルパス。
- `--help` 実装（cursor-skill-manager のルール準拠）。
- 出力：標準出力に JSON 形式（`{"file": ..., "chars_total": ..., "chars_no_whitespace": ...}` の配列）。`stderr` に診断情報。
- カウント対象：本文の純粋な文字数（Markdown 記法・改行・空白を除いたカウントと、含めたカウントの両方）。
- 例外時は明示的なエラーメッセージで終了コード非ゼロ。

---


</section><!-- end of chapter-6 -->

<section class="level-1 chapter-7" id="chapter-7">

## 7. SKILL.md の design（要点）

- `name: novel-one`
- `description` は三人称・1024字以内で、WHAT + WHEN + 日本語トリガーキーワードを含む。例：「特定の著名人について、伝記的事実をベースに脚色を許容したエンターテイメント小説を対話的に生成する」「『〇〇の小説を書いて』『novel-one』『人物名+小説生成』などの指示を受けたときに使用する」。
- `disable-model-invocation` は **false**（自動起動を許可。ユーザー要望「何も考えなくても起動」を最優先）。
- 本文は 500 行以内、用語統一、Windows パス禁止、Claude Code 固有記法禁止。
- **重要ルール「判断には必ず根拠を明記、根拠がない場合はユーザーに確認」**を SKILL.md 冒頭に明示。
- 末尾に **備忘録セクション**（この仕組みを作ったきっかけメモ）を含める。

---


</section><!-- end of chapter-7 -->

<section class="level-1 chapter-8" id="chapter-8">

## 8. ファイル別の主要記載内容（実装時の指針）


<section class="level-2 chapter-8-1" id="chapter-8-1">

### `SKILL.md`
- フロントマター
- 概要・体験原則
- 起動時のフェーズ進行（上述 Phase 0〜8）
- 共通ルール参照指示
- ファイル構成図
- 備忘録メモ


</section>

<section class="level-2 chapter-8-2" id="chapter-8-2">

### `references/common-writing-rules.md`
- 目的、コアテーマの考え方（汎用化）
- 視点・アプローチ・テンポ感（汎用）
- 主要キャラクター設定の方針（**マーク・レノックスの verbatim 設定を含む**）
- 表現・描写の厳格ルール（積極的な創作の許可、事実との整合性、会話劇重視、ブレ禁止、事実羅列禁止）
- ボリューム・文字数の絶対条件（1章3,500〜4,500、全体3〜4万）
- 背景知識の自然な組み込みルール、専門用語の解説ルール


</section>

<section class="level-2 chapter-8-3" id="chapter-8-3">

### `references/workflow-detail.md`
- 各フェーズの対話例・分岐ケース・ユーザー質問テンプレ。


</section>

<section class="level-2 chapter-8-4" id="chapter-8-4">

### `assets/novel-rules-template.md`
- 小説固有のルール・設定ファイルのひな形（コアテーマ、視点、登場人物、文字数、章数、ネット調査ログ欄など）。


</section>

<section class="level-2 chapter-8-5" id="chapter-8-5">

### `assets/outline-template.md`
- 章構成テーブル＋各章概要セクションのテンプレ。


</section>

<section class="level-2 chapter-8-6" id="chapter-8-6">

### `assets/proposal-template.md`
- 「複数案＋融合案」の提示フォーマット。


</section>

<section class="level-2 chapter-8-7" id="chapter-8-7">

### `scripts/count_chars.py`
- 上記6章の仕様で実装。

---


</section>

</section><!-- end of chapter-8 -->

<section class="level-1 chapter-9" id="chapter-9">

## 9. 実装ステップ（着手後の作業順序）

1. `~/.cursor/skills/novel-one/` のディレクトリ・サブフォルダを作成。
2. `references/common-writing-rules.md` を `@docs/小説執筆ルール・設定情報.md` のコピーから作成し、イーロン特化記述を汎用化。
3. `SKILL.md` を執筆。
4. `references/workflow-detail.md` を執筆。
5. `assets/` 配下のテンプレ3種を作成。
6. `scripts/count_chars.py` を実装。
7. 最終フェーズ：本ドキュメント 10章のチェックリストで全要件カバレッジを確認。

---


</section><!-- end of chapter-9 -->

<section class="level-1 chapter-10" id="chapter-10">

## 10. 【最終フェーズ】要件カバレッジ・チェックリスト

ユーザーからの依頼テキストに含まれる全要件が、完成スキルにもれなく反映されているかを最後に必ず確認する。


<section class="level-2 chapter-10-1" id="chapter-10-1">

### 10.1 メタ要件
- [ ] スキル名は `novel-one`
- [ ] 個人スキルとして `~/.cursor/skills/novel-one/` に配置
- [ ] スキル発動時、ユーザーが指示方法やプロンプト工夫を考えなくても動くこと
- [ ] ユーザーアクションが必要なときは対話式で具体的に指示すること
- [ ] あらゆる判断時に**根拠を明記**する旨が SKILL.md に明示されている
- [ ] 根拠がない場合は**ユーザーに相談**する旨が明示されている


</section>

<section class="level-2 chapter-10-2" id="chapter-10-2">

### 10.2 共通設定ファイル
- [ ] `references/common-writing-rules.md` が存在
- [ ] 元ファイル（`@docs/小説執筆ルール・設定情報.md`）をベースにコピー→汎用化したものになっている
- [ ] イーロン・マスク特化記述（『暗闇の蝋燭…』、プレトリア、マークの胃薬・娘エミリー個別設定、2レポート名、2026年5月固定の事実、コアテーマ「救済願望と支配欲」など）が**削除または汎用化**されている
- [ ] スキル発動時に常時遵守されるよう SKILL.md から参照されている
- [ ] ユーザー固有指示が共通設定より優先される旨が明記されている


</section>

<section class="level-2 chapter-10-3" id="chapter-10-3">

### 10.3 小説ごとのフォルダ管理
- [ ] ワークスペース直下に `YYYYMMDD_[コードネーム]` フォルダを作成
- [ ] コードネーム未定の状態でも作成可能、確定後にリネーム
- [ ] 小説固有の執筆ルール・設定ファイルが小説フォルダ直下に作られる
- [ ] `input/` と `output/` を小説フォルダ配下に作成
- [ ] ユーザーが手動で小説フォルダ・input/output を作り、input に資料を置いてから起動しても動作する


</section>

<section class="level-2 chapter-10-4" id="chapter-10-4">

### 10.4 インプット資料
- [ ] 全インプットを `/input/` 配下に置くルールが明記
- [ ] DeepResearch 結果に限らずあらゆる資料を同じ場所に置く旨が明記


</section>

<section class="level-2 chapter-10-5" id="chapter-10-5">

### 10.5 バリデーション
- [ ] input に最低1ファイルない場合は中断＆ユーザー通知
- [ ] ファイルがあっても情報量が不足なら中断＆ユーザー通知


</section>

<section class="level-2 chapter-10-6" id="chapter-10-6">

### 10.6 執筆ルール・設定
- [ ] 指定がなければ共通ルール（汎用化版）デフォルトで生成
- [ ] ネット検索による補完が許可されており、参照 URL を出力にログ記録
- [ ] ユーザー固有指示があれば小説固有ルールファイルを新規作成または更新して反映


</section>

<section class="level-2 chapter-10-7" id="chapter-10-7">

### 10.7 物語の進行・表現提案シーケンス
- [ ] 複数提案（最低3案）を生成
- [ ] 各提案に視点・特徴・メリット・デメリット
- [ ] **全提案を融合させた案**も必ず用意
- [ ] ユーザー判断を助けるポイントを併記
- [ ] 決定事項を小説固有ルールファイルに反映


</section>

<section class="level-2 chapter-10-8" id="chapter-10-8">

### 10.8 執筆直前の最終確認シーケンス
- [ ] コアテーマ・視点・1章あたり文字数などを提示して最終OKを取る
- [ ] 変更要望はルールファイルに反映


</section>

<section class="level-2 chapter-10-9" id="chapter-10-9">

### 10.9 アウトライン生成
- [ ] 章構成と各章概要を生成して `output/` に出力
- [ ] ユーザー変更指示反映ループ
- [ ] OK 後に小説本文の生成へ進む


</section>

<section class="level-2 chapter-10-10" id="chapter-10-10">

### 10.10 文字数カウント
- [ ] `scripts/count_chars.py` （Python）が存在
- [ ] 章生成ごとに実行し結果をチャット表示
- [ ] 3,500字を下回ったら加筆・再生成


</section>

<section class="level-2 chapter-10-11" id="chapter-10-11">

### 10.11 アウトプット
- [ ] 小説固有ルール → 小説フォルダ直下
- [ ] アウトライン → `output/`
- [ ] 章ごとの本文 Markdown → `output/`
- [ ] 必要に応じてネット調査参照 URL ログを `output/` に出力


</section>

<section class="level-2 chapter-10-12" id="chapter-10-12">

### 10.12 生成小説の中身要件
- [ ] 対象は著名人（情報量が十分な人物）であることをスキルがチェック
- [ ] ターニングポイントだけでなく思想が垣間見える小エピソードも組み込む
- [ ] 会話劇・人間関係の機微を重視
- [ ] 影響を与えた人物を登場人物として積極登場
- [ ] 創作許可（事実と矛盾しない範囲、性格・価値観の魅力化）
- [ ] キャラクターの一貫性（特別な理由がない限り）
- [ ] **架空の代弁者「マーク・レノックス」を必ず登場**（名前・役割は verbatim）
- [ ] 主人公の境遇に応じた近接配置（側近・親友・幼馴染・アンドロイドなど）
- [ ] 通常は幼少期に登場させなくてよい旨を共通ルールに記載


</section>

<section class="level-2 chapter-10-13" id="chapter-10-13">

### 10.13 備忘録メモ
- [ ] スキルファイルのどこかに「この仕組みを作るきっかけ」が備忘録として記載されている


</section>

<section class="level-2 chapter-10-14" id="chapter-10-14">

### 10.14 スキル作成ベストプラクティス遵守（`cursor-skill-manager`）
- [ ] SKILL.md 500行以内
- [ ] description が三人称・WHAT+WHEN・日本語トリガー含む・1024字以内
- [ ] 用語統一
- [ ] 参照ファイルは1段階リンク
- [ ] Windows パス・Claude Code 固有記法なし
- [ ] scripts に `--help` 実装、エラーメッセージ明確、インタラクティブプロンプトなし

---

以上を満たした状態でスキル一式を完成させる。

</section>

</section><!-- end of chapter-10 -->

</div><!-- end of main -->

</div><!-- end of flex-wrap -->

<!-- end:サイドメニュー用HTML構造 -->

