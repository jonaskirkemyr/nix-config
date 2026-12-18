# Testing

- Every bug fix comes with a regression test that fails without the fix and passes with it. Watch it fail
  first; a test you never saw fail proves nothing.
- Test observable behaviour, not implementation details. A refactor should not break tests. The `tdd` skill
  has the detail (seams, anti-patterns); for a bug that is hard to reproduce, use `diagnosing-bugs`.
- Never delete, skip, or loosen a test to get green. If a test is wrong, say why and fix it in its own commit.
- A known bug you are not fixing now gets a test that pins it (an expected-failure marker) with the issue
  number, so the test starts failing, loudly, when someone fixes it.
- Run the project's tests and linters before saying work is done. State what you ran and what you could not
  run (UI, external services, a real browser) instead of implying it was covered.
