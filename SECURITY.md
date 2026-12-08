# Security

This repository contains an AI-assisted academic reconstruction, intended for local demonstration only.

Do not deploy publicly without a security review. Use unique secrets in .env and never commit credentials. Use synthetic accounts and data.

Known review areas include the runtime Vue CSP unsafe-eval exception, dependency vulnerabilities, image validation beyond magic bytes, session handling, concurrent order operations, and authorization testing. HTTPS and production monitoring are not configured.

Report suspected issues privately to the repository owner. Do not include credentials or personal information in public issues.
