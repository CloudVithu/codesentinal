# Hybrid Local AI Code Reviewer

**Local-first AI Code Reviewer with real-time streaming feedback, offline capabilities, and enterprise-grade CI/CD integration.**

![Banner](https://via.placeholder.com/1200x300?text=Hybrid+Local+AI+Reviewer) 

## Features

- **Local Intelligence**: Uses `tree-sitter` for precise AST parsing and Symbolic Execution for deep logic checks without sending code to the cloud.
- **Privacy First**: By default, all analysis happens locally. Securely connect to OpenAI or Anthropic for enhanced insights only when you choose.
- **Real-time Streaming**: Instant feedback via Server-Sent Events (SSE) as you code.
- **Hybrid Routing**: Smartly routes analysis tasks to Local LLM (Ollama), Cloud LLM, or purely algorithmic engines based on complexity and configuration.
- **CI/CD Ready**: Native CLI tool with SARIF output for seamless integration with GitHub Security, GitLab, and other pipelines.
- **Automated Management**: Self-managing daemon with systemd integration for worry-free operation.

## Prerequisites

- **Python 3.10+**: For the analysis daemon.
- **Node.js 18+**: For the VS Code Extension.
- **Ollama (Optional)**: For running local LLMs (e.g., Llama 3, Mistral).

## Quick Start

### 1. Installation

**Linux / macOS**:
The easiest way to install is using our automated installer script. It sets up the Python environment and systemd service for you.

```bash
# From the repository root
./daemon/packaging/installer.sh
```

**Windows**:
Manual installation is currently required (PowerShell script coming soon).
```powershell
# Create venv and install
cd daemon
python -m venv venv
.\venv\Scripts\activate
pip install -r requirements.txt
pip install -e ..
```

### 2. VS Code Extension

1. **Install**: Open the `vscode-extension` folder in VS Code.
2. **Build**: Run `npm install` and `npm run compile`.
3. **Run**: Press `F5` to launch or package it with `vsce package`.

The extension will automatically detect if the daemon is running and prompt you to start it if needed.

## Configuration

Settings can be found in `File > Preferences > Settings` under **Hybrid Reviewer**.

### AI Model Preferences
- `hybridReviewer.modelPreference`: Choose your preferred analysis engine.
    - `auto` (Default): Uses both Local and Cloud (if enabled) intelligently.
    - `local`: Forces local-only analysis.
    - `cloud`: Forces cloud-only analysis.
- `hybridReviewer.enableLocalLLM`: Enable connections to local Ollama instance.
- `hybridReviewer.enableCloudLLM`: Enable cloud provider integration.

### Secure API Keys
To use Cloud LLMs (OpenAI/Anthropic):
1. Open Command Palette (`Ctrl+Shift+P`).
2. Run `Hybrid Reviewer: Set API Key`.
3. Select your provider and enter the key. Keys are stored securely in your OS Keychain.

## CI/CD Integration

Hybrid Reviewer includes a CLI tool designed for CI/CD pipelines. It supports SARIF output, which integrates natively with GitHub Advanced Security.

### GitHub Actions

Use our Composite Action in your workflows:

```yaml
- name: Run Hybrid Reviewer
  uses: ./ # Or point to the marketplace action
  with:
    path: src/
    fail_on_high: true
```

### CLI Usage

You can also run the CLI directly:

```bash
# Analyze a directory and output JSON
python -m daemon.cli analyze ./src --format json

# Generate SARIF report for CI
python -m daemon.cli analyze ./src --format sarif > results.sarif
```

## Troubleshooting

- **Daemon not starting?**: Check logs at `~/.local/share/hybrid-reviewer/logs` or run `systemctl --user status hybrid-reviewer`.
- **"Ollama not detected"?**: Ensure Ollama is running (`ollama serve`) and the model specified in settings is pulled (`ollama pull mistral`).
- **Cloud LLM Failures?**: Check your API key and internet connection. The system employs a "Circuit Breaker" that may temporarily disable cloud access if too many errors occur.

## Contributing

See [DEVELOPER_GUIDE.md](DEVELOPER_GUIDE.md) for details on architecture, testing, and submission guidelines.

## License

MIT
