# CodeSentinal

[![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-Ready-blue)](https://github.com/marketplace)
[![License](https://img.shields.io/badge/License-MIT-yellow)](LICENSE)
[![OAuth](https://img.shields.io/badge/Auth-OAuth-green)](https://codesentinal.com/dashboard)
[![Security](https://img.shields.io/badge/Security-CSRF%20%7C%20Rate%20Limit-blue)](https://codesentinal.com/dashboard)

**Static analysis for Pull Request diffs.** Analyzes only changed files to catch security vulnerabilities and logic bugs before merge.

**In simple terms:**
CodeSentinal looks at the code you changed in a Pull Request and leaves comments if it finds real security risks or bugs.

## What It Does

Analyzes changed files in Pull Requests. Focuses on:

- Security vulnerabilities (SQL injection, XSS, insecure dependencies)
- Logic bugs (null pointer risks, race conditions, incorrect error handling)

Ignores style, formatting, and low-impact warnings.

## What CodeSentinal Does NOT Do

Does not replace full security audits, complete codebase scans, style enforcement, linting, or dependency management. Does not enforce naming conventions or opinionated best practices.

## When It Runs

- Pull Request opened or updated
- Manual trigger (Action only)

## Supported Languages

Python, JavaScript/TypeScript, Java, C/C++, Go, Rust, Ruby, PHP, Swift, Kotlin, Scala

## Installation

### GitHub App (Recommended)

**One-click install. No YAML. No secrets. Works even if Actions are disabled.**

1. Visit [codesentinal.com/github/install](https://codesentinal.com/github/install)
2. Click "Install GitHub App"
3. Select repositories
4. Done—runs automatically on all PRs

**What happens after install:**
- Open or update a Pull Request
- CodeSentinal analyzes changed files automatically
- Findings posted as PR comment within minutes

First PR after install triggers analysis automatically. Results appear as PR comments. Does not break CI by default.

**What permissions does the GitHub App require?**
- Read repository contents (to read changed files in PRs)
- Read & write pull requests (to read PR metadata and post comments)
- Read repository metadata (to identify repository information)

No write access to code. No access to secrets or environment variables.

[Learn more about GitHub App vs Action →](docs/GITHUB_APP.md)

### GitHub Action (Advanced)

For teams that need workflow-level control or CI integration.

```yaml
name: CodeSentinal Review

on:
  pull_request:
    types: [opened, synchronize, reopened]

jobs:
  review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Run CodeSentinal
        uses: codesentinal/github-action@v1
        with:
          api_key: ${{ secrets.CODESENTINAL_API_KEY }}
          severity_threshold: 'medium'
          post_pr_comment: 'true'
```

**Get your API key:**
1. Visit [codesentinal.com/dashboard](https://codesentinal.com/dashboard) or [codesentinal.com/settings](https://codesentinal.com/settings)
2. Login with OAuth (Google, GitHub, etc.) or generate an API key
3. Copy your API key (shown only once - save it securely!)
4. Add to GitHub Secrets as `CODESENTINAL_API_KEY`

**Dashboard Features:**
- ✅ OAuth authentication (Google, GitHub, Microsoft)
- ✅ Generate, rotate, and revoke API keys
- ✅ View rate limit status with real-time usage
- ✅ Update key settings (rate limits, IP whitelist)
- ✅ IP whitelist management with CIDR support
- ✅ Secure session-based authentication

## Example PR Comment

```markdown
CodeSentinal Analysis
2 issues found

HIGH src/api/auth.py:45 – Potential SQL injection
MEDIUM src/utils/validation.py:23 – Missing input validation

View details → https://codesentinal.com/pr/123
```

Free tier includes a small footer. Paid plans remove branding.

## API Contract

**Endpoint:** `POST /analyze`

**Request:**
```json
{
  "file_path": "src/api/auth.py",
  "content": "def authenticate(...)",
  "project_id": "github-owner-repo-runId",
  "user_config": {
    "severity_threshold": "medium",
    "source": "github-action"
  }
}
```

**Response:**
```json
{
  "issues": [
    {
      "severity": "high",
      "message": "Potential SQL injection vulnerability",
      "line": 45,
      "suggestion": "Use parameterized queries",
      "id": "sql-injection-001"
    }
  ]
}
```

## What Data Is Sent

**Sent to backend:**
- File paths (relative to repo root)
- File contents (code only, up to 1MB per file)
- Repository name and PR number
- Analysis configuration

**NOT sent:**
- Git credentials or tokens
- Environment variables or secrets
- Files matching ignore patterns
- Files larger than configured limit
- Binary files

**Automatically ignored:**
`node_modules/`, `.git/`, `__pycache__/`, `venv/`, `dist/`, `build/`, `.next/`, `coverage/`, `vendor/`, `target/`

## Privacy & Security

- **No code training** - Your code is never used to train models
- **Encrypted transmission** - All API calls use HTTPS/TLS
- **Data retention** - Analysis results stored for 90 days, then deleted
- **Open source** - Action code is public and auditable
- **OAuth authentication** - Secure login with Google, GitHub, Microsoft
- **CSRF protection** - All state-changing operations protected
- **Rate limiting** - Per-API-key rate limits with real-time monitoring
- **IP whitelisting** - Optional IP restrictions with CIDR support
- **Secure storage** - API keys stored in session storage (cleared on tab close)

See [SECURITY.md](SECURITY.md) for detailed information.

## Dashboard & API Key Management

**Access the dashboard:**
- **Dashboard:** [codesentinal.com/dashboard](https://codesentinal.com/dashboard) - Full API key management
- **Settings:** [codesentinal.com/settings](https://codesentinal.com/settings) - Profile, API keys, and billing

**Dashboard Features:**
- 🔐 **OAuth Login** - Secure authentication with Google, GitHub, Microsoft
- 🔑 **API Key Management** - Generate, rotate, and revoke keys
- 📊 **Rate Limit Monitoring** - View real-time usage and limits
- ⚙️ **Key Settings** - Update rate limits, IP whitelist, active status
- 🛡️ **IP Whitelisting** - Visual editor with CIDR notation support
- 🔒 **Security** - CSRF protection, secure session storage

**Quick Start:**
1. Visit [codesentinal.com/dashboard](https://codesentinal.com/dashboard)
2. Click "Login with OAuth" or generate an API key
3. Generate your first API key
4. Copy the key (shown only once!)
5. Add to GitHub Secrets: `CODESENTINAL_API_KEY`

## Links

- **Dashboard:** [codesentinal.com/dashboard](https://codesentinal.com/dashboard) - API key management
- **Settings:** [codesentinal.com/settings](https://codesentinal.com/settings) - Profile & billing
- **Pricing:** [codesentinal.com/pricing](https://codesentinal.com/pricing)
- **Documentation:** [docs.codesentinal.com](https://docs.codesentinal.com)
- **Uninstall:** [docs.codesentinal.com/uninstall](https://docs.codesentinal.com/uninstall)
- **Troubleshooting:** [docs.codesentinal.com/troubleshooting](https://docs.codesentinal.com/troubleshooting)
- **Privacy Policy:** [codesentinal.com/privacy](https://codesentinal.com/privacy)
- **Terms of Service:** [codesentinal.com/terms](https://codesentinal.com/terms)
- **Support:** support@codesentinal.com
- **Issues:** [GitHub Issues](https://github.com/codesentinal/github-action/issues)

## License

MIT License - See [LICENSE](LICENSE) file for details.
