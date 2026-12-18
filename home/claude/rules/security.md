# Security

- Never commit secrets, tokens, `.env` files or production data. If one was committed, say so; removing it
  from the diff does not remove it from history.
- Validate and bound all input at the boundary (request bodies, query params, file uploads, env vars). Do
  not trust client-supplied ids or flags; check ownership and permission on the server.
- Authorisation checks belong next to the data access, not only in a front gate such as middleware.
- Use parameterised queries and the framework's escaping; never build SQL or HTML by string concatenation.
- Do not log secrets or personal data. Error messages shown to users do not leak internals.
- New dependency: check that it is maintained, that its licence fits, and that the lockfile changes are
  limited to what you expect.
