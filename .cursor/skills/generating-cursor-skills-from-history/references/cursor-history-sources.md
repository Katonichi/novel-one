# Cursor history sources

Use this file before collecting data.

## Automatic Markdown generation (no user export path)

When the user approves local SQLite inspection, prefer the bundled automation:

1. run `scripts/auto_collect_cursor_history.py` (optionally `--list-dbs`, then `--db` if auto-pick is wrong)
2. it writes `.md` files derived from `extract_cursor_sqlite.py` output (not the Cursor UI export)
3. run `scripts/normalize_cursor_exports.py` on that folder
4. filter if needed, then analyze patterns

This is **not** the same as clicking Cursor's chat export in the UI (no public API). It exists so Phase 2 can proceed **without** the user supplying an export folder path.

## Preferred source when the user opts out of SQLite: exported Markdown chats

This is the most stable and reviewable input when you are not using SQLite.

Use exported Markdown when:

- the user already exported important sessions
- the user denies SQLite inspection
- you need a human-readable source
- you want less risk than relying on internal database structure
- the user only wants a few representative chats analyzed

Good default flow:

1. ask which exported files or folder to analyze
2. normalize them with `scripts/normalize_cursor_exports.py`
3. filter if needed
4. analyze patterns

## Secondary source: local SQLite history

Use this only with explicit approval.

Why it exists:

- Cursor stores regular chat history locally in SQLite
- this can help when the user wants broader mining and has not exported chats

Why it is secondary:

- internal storage details can change between versions
- extraction is noisier than exported Markdown
- multiple databases may exist across workspaces

Good default flow:

1. locate databases with `scripts/find_cursor_history.py`
2. choose the most relevant workspace or recent database
3. extract likely chat-bearing records with `scripts/extract_cursor_sqlite.py`
4. review the summary before reading the full extraction

## Background Agent chats

Do not assume they are available through the same local path as regular history.

If the user wants them included, require one of these:

- exported chat files
- copied transcript files
- a user-provided folder that clearly contains them

If none of those exist, say they are out of scope for this pass.

## Scope defaults

Prefer these defaults unless the user requests broader coverage:

- current project before all projects
- recent history before all time
- representative sessions before exhaustive mining

## Safety defaults

- state exactly which files or databases you will inspect
- do not quote private transcript text into the generated skill
- sanitize examples, commands, tokens, URLs, and project paths
