# Pattern extraction for Cursor history

The output you want is not a transcript summary. The output you want is a reusable workflow unit.

## The three axes

### WHAT

The task outcome.

Good examples:

- isolate a bug with minimal edits
- apply a code review batch and rerun validation
- add tests around a changed file
- refactor while preserving behavior

Bad examples:

- coding help
- improve code
- fix stuff

### HOW

The repeated approach.

Good examples:

- inspect before editing
- write a short plan before changing files
- patch narrowly and validate after each batch
- keep diffs small and preserve public behavior
- use a fixed validation chain before finalizing

### FLOW

The repeated multi-step shape.

Good examples:

- inspect → plan → patch → run tests → summarize
- gather evidence → narrow cause → patch → verify → report risks
- collect review comments → batch fixes → rerun lint and tests → summarize changes

## Grain size test

A pattern is at the right grain if the same checklist and validation logic can handle multiple occurrences.

If one candidate mixes several different workflows, split it.

## What makes a pattern skill-worthy

A pattern is a strong skill candidate when it has:

- repeated appearance
- a recognizable default sequence
- at least one stable validation step
- a few important gotchas or boundaries
- some project-specific knowledge that improves reliability

## Example mapping

Prompt cluster:

- investigate why a recent change broke tests
- find the root cause before editing
- make the smallest safe fix
- rerun the affected tests only

Potential output:

- WHAT: diagnose and patch a regression
- HOW: evidence-first narrow fix
- FLOW: inspect failure → trace cause → patch minimally → run targeted validation
