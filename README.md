# claude-code-jail

A Docker-based sandbox environment for running [Claude Code](https://claude.ai/code) (Anthropic's CLI tool) in an isolated container.

## Features

- Isolated container environment for Claude Code
- Persistent home directory across sessions
- Convenient shortcuts for common model configurations
- Mounts current working directory for project access

## Quick Start

### 1. Build the image

```bash
docker build -t claude-code-jail .
```

### 2. Initialize the environment

```bash
./ccjail.sh init
```

This creates the persistent Docker volume and installs the Claude CLI.

### 3. Run Claude

```bash
./ccjail.sh csd   # Claude Sonnet (interactive)
./ccjail.sh cod   # Claude Opus (interactive)
```

## Commands

| Command | Description |
|---------|-------------|
| `init` | Initialize volume and install Claude CLI |
| `csd` | Claude Sonnet with permission skip |
| `cod` | Claude Opus with permission skip |
| `csdp` | Claude Sonnet in print mode |
| `codp` | Claude Opus in print mode |

Any other arguments are passed directly to the Claude CLI:

```bash
./ccjail.sh claude --help
```

## How It Works

The wrapper script (`ccjail.sh`) manages a Docker container that:

- Mounts a persistent volume (`claude-home`) at `/home/node` for CLI installation and config
- Mounts the current directory at `/work` for project access
- Runs as non-root user (`node`)

## Installed Tools

The container includes:

- Node.js LTS
- curl, jq, ripgrep, tree
