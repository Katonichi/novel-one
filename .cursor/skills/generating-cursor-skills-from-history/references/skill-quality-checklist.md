# Skill quality checklist

Use this checklist before presenting a generated Cursor skill.

## Structure

- [ ] folder name is lowercase kebab-case
- [ ] `SKILL.md` exists at the skill root (not in a subdirectory)
- [ ] frontmatter contains `name` and `description`
- [ ] `name` matches folder name
- [ ] no unrelated product names remain
- [ ] scripts are placed in `scripts/` (not at root)
- [ ] static assets (CSS, HTML templates, config files) are placed in `assets/` (not at root)
- [ ] additional docs are placed in `references/` (not at root)
- [ ] if `scripts/` references files from `assets/`, the path is passed as an explicit parameter in `SKILL.md`

## Trigger quality

- [ ] description says what the skill does
- [ ] description says when to use it
- [ ] description includes likely trigger phrases or contexts
- [ ] description is not so broad that it will activate everywhere

## Content quality

- [ ] the skill has a clear default path
- [ ] the workflow is stepwise and executable
- [ ] gotchas are included when relevant
- [ ] validation is included
- [ ] examples are sanitized
- [ ] `SKILL.md` stays compact and focused

## Scope quality

- [ ] the skill covers one coherent unit of work
- [ ] it is not just a generic category
- [ ] it can handle multiple future uses, not one exact old chat

## Skill scope (Universal vs Project-specific)

- [ ] the skill scope has been explicitly determined (universal or project-specific)
- [ ] **if universal**: no absolute paths anywhere in SKILL.md or bundled files
- [ ] **if universal**: workspace-relative paths or runtime path resolution patterns are used instead
- [ ] **if universal**: skill can be dropped into any project's `.cursor/skills/` and used without editing
- [ ] **if project-specific**: a scope notice appears at the top of SKILL.md (e.g., `> ⚠️ このスキルは○○プロジェクト専用です。`)

## Safety and privacy

- [ ] no raw chat transcript is copied in full
- [ ] no secrets, tokens, or private URLs remain
- [ ] user-specific paths are templated or generalized where reasonable
