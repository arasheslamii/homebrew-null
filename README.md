# Null

A terminal harness for honest AI-driven quant research and trading. **Assume no edge until proven.**

This repository hosts Null's macOS releases and Homebrew formula. Version 0.8.0 is a pre-release and is being tested.

## Install (macOS, Apple Silicon or Intel)

Homebrew:
```sh
brew install arasheslamii/null/null
```

Or the install script (it checks the download's SHA-256 and installs to `~/.local/bin`):
```sh
curl -fsSL https://raw.githubusercontent.com/arasheslamii/homebrew-null/main/install.sh | sh
```

Or download a `.tar.gz` from [Releases](https://github.com/arasheslamii/homebrew-null/releases). The binary isn't notarized yet, so if you download it with a browser, remove the quarantine flag first: `xattr -d com.apple.quarantine null`.

## First run

```sh
null                       # first run: choose a model provider
null auth set anthropic    # store an API key in the macOS Keychain (or use OpenAI, OpenRouter, or Ollama for local models)
null sandbox status        # check that the agent's shell runs in the macOS sandbox
```

License: Apache-2.0.
