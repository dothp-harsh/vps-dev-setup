# Ubuntu VPS Development Environment

Small bootstrap repo for setting up a lightweight development environment on an Ubuntu VPS.

Designed for environments where you are already logged in as `root`, such as an Altare Sandbox.

## Included

- Git
- GitHub CLI (`gh`)
- Node.js 22 LTS
- npm
- Python 3
- pip
- Python virtual environments
- build-essential
- curl
- wget
- unzip
- basic package/security dependencies

## Requirements

- Ubuntu 24.04 or a recent Ubuntu release
- Root access
- Internet connection

## Setup

Clone the repository:

```bash
git clone https://github.com/dothp-harsh/vps-dev-setup
cd vps-dev-setup
```

Run:

```bash
chmod +x setup.sh
./setup.sh
```

Because the VPS is already running as `root`, this script intentionally does **not** use `sudo`.

## Verify

```bash
git --version
gh --version
node --version
npm --version
python3 --version
pip3 --version
```

## GitHub login

After installation:

```bash
gh auth login
```

Follow the interactive prompts.

## Python projects

Create a virtual environment inside a project:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Exit it with:

```bash
deactivate
```

## Node projects

Install dependencies:

```bash
npm install
```

Run a project:

```bash
npm run dev
```

## Notes

This setup intentionally stays small. It does not install Docker, Zsh, Neovim, global npm packages, or other optional tooling.

Add those separately only when a project needs them.
