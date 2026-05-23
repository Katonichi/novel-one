# Cursor skill authoring best practices

Use this file while generating the final skill.

## Write for activation accuracy

The `description` field decides whether the skill gets loaded.

Make it specific about:

- what the skill does
- when it should be used
- phrases the user is likely to say

Avoid broad descriptions that activate on unrelated tasks.

## Keep the skill compact

Keep `SKILL.md` short enough that the agent can quickly identify the default path.

Move large detail into `references/` when needed.

## Add what the agent would otherwise miss

Prioritize:

- project conventions
- repeated commands or validation chains
- non-obvious constraints
- gotchas
- expected output templates

Cut:

- textbook background
- obvious coding advice
- long lists of alternatives without a default

## Prefer one coherent unit of work

A strong skill feels like a reusable function.

Good:

- review feedback batch fixer
- narrow bugfix workflow
- regression-safe refactor workflow

Too broad:

- all frontend work
- everything about debugging
- all project automation

## Prefer defaults over menus

Choose one default path.

Mention alternatives only as escape hatches.

## Favor procedure over declarations

Teach the agent how to do the task, not just what a past answer looked like.

## Use progressive disclosure

Only put core workflow in `SKILL.md`.

Move heavier material into:

- `references/` for extra reading
- `scripts/` for deterministic tasks
- `assets/` for templates or static files

## Include gotchas

A short gotchas section is often the highest-value part of a skill.

Add the corrections the agent keeps needing.

## Include validation

Every generated skill should say how to validate the work before finishing.

Typical options:

- test command
- lint command
- build command
- checklist review
- diff quality review
