# Security Policy

## Supported Versions

| Version | Supported |
|---|---|
| `2.x` (`main`) | Yes |
| `< 2.0` | No |

## Reporting a Vulnerability

If you discover a security vulnerability, credential exposure, or abuse vector in **NEARIT (Near Indian Track)**:

1. **Do not open a public GitHub issue** for sensitive vulnerabilities.
2. Email **agoozy1@gmail.com** or **support@nearit.in** with:
   - A clear description of the issue and affected file/endpoint
   - Steps to reproduce or proof of concept
   - Any suggested remediation
3. We aim to acknowledge reports within **48 hours** and provide a fix timeline after triage.

## Security Practices

- Zero third-party Python runtime dependencies (Python standard library only).
- All environment secrets (such as `RAILRADAR_API_KEY`) must be provided exclusively via environment variables or an untracked `.env` file.
- Automated CI checks verify code compilation, unit tests, and prevent accidental secret commits.
