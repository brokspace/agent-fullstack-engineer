---
name: feature-slice
description: "Plan and deliver one feature as a thin, tested vertical slice through data, API and UI. Use when asked to build a new feature or user-facing change that touches more than one layer."
---

# Feature slice

Deliver the smallest version of the feature that works end to end, then widen it.

## 1. Frame it (before any edit)

Write down, in the conversation:

- **Outcome**: one sentence, from the user's point of view ("A member can archive a project from its settings page").
- **Acceptance checks**: 3 to 6 observable checks, including at least one failure case (no permission, invalid input).
- **Out of scope**: what this slice deliberately leaves out.
- **Touch list**: the files or modules you expect to change, found by reading the code, not assumed.

If the outcome or the checks are unclear, ask one focused question instead of guessing.

## 2. Build the slice, bottom up

| Layer | Do | Check |
|---|---|---|
| Data | Additive migration; defaults for existing rows; index only for a query you add | Migration runs on a copy of current data; down path or "one-way" noted |
| Domain | Pure functions for the rules; no I/O inside | Unit tests for each rule and edge |
| API | Validate input, authorize, call the domain, map errors to the existing error format | Integration test: success, invalid input, forbidden |
| UI | Reuse existing components; loading, empty, error and success states | Component test or a manual run described step by step |

Keep each step green: build and run the tests after each layer.

## 3. Prove it

- Run the project's formatter, linter, type checker and tests. Use the commands the repository documents
  (README, CONTRIBUTING, Makefile, package scripts, CI config).
- Walk the acceptance checks one by one and mark each as passed, with how you checked it.

## 4. Hand off

Reply with: the outcome, the files changed, the checks with results, the commands you ran, and the follow-ups
(anything out of scope, risky or not verified). Do not claim a check you did not run.
