# Security

- Never commit secrets or personal tokens. Do not ask anyone to create a new one for CI; release tokens already described in `README.md` are the exception.
- Workflows declare `permissions` explicitly, least first.
- New or changed workflow actions are pinned by full commit SHA with the version in a comment.
- Never put untrusted values (titles, bodies, branch names) inside `run:`; pass them through `env`.
- Report vulnerabilities as the organisation's `SECURITY.md` (in `krafterlabs/.github`) says, never in a public issue.
