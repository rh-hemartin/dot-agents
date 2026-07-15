---
name: feedback-commit-messages
description: How to construct commit messages — amend describes the result, not the session delta; keep it short; no implementation details
metadata:
  type: feedback
---

When amending, describe the full resulting commit — not the delta from this session. No record of the previous message survives.

**Why:** User corrected overly detailed amend messages multiple times. The diff already shows what changed; the commit message says _what_ and _why_ at a high level.

**How to apply:**
- Subject line says what happened. Body only if there's a non-obvious _why_.
- Don't list implementation details (files changed, regexes fixed, renames) — that's `git diff`.
- Don't reference upstream PRs/issues that aren't relevant to this repo's history. Migration provenance belongs in the PR description, not the commit.
- When user says "too many details," cut harder — the instinct is to keep trimming line by line, but the ask is to drop entire categories of detail.
