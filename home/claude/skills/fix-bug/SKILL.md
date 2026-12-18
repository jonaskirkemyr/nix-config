---
name: fix-bug
description: Fix a bug test-first (reproduce it, pin it with a failing test, make the smallest fix, and verify). Use when the user reports a bug, points at a bug issue, or asks to fix a defect.
---

# Fix a bug

1. **Understand.** Read the issue or report and the code involved. State the expected and the actual
   behaviour in your own words; if you cannot, ask.
2. **Reproduce.** Find the smallest way to make it fail: a command, a request, a unit test. If you cannot
   reproduce it, say so and do not guess at a fix.
3. **Pin it with a test** that fails for the right reason. Run it and read the failure.
4. **Fix at the cause, not the symptom.** Smallest change that makes the test pass. Resist refactoring on
   the way; note nearby problems for a separate issue.
5. **Verify.** The new test passes, the rest of the suite and linters still pass, and anything the tests
   cannot cover (UI, integrations) is checked by hand or reported as unchecked.
6. **Commit** the fix with its test (`fix(scope): ...`, `Closes #N`). If you found other problems, open
   issues for them (see the `github-issue` skill) instead of widening this change.
