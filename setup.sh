#!/usr/bin/env bash
set -e

echo "🚀 Setting up basic development environment..."

apt update
apt upgrade -y

apt install -y \
    git \
    curl \
    wget \
    unzip \
    build-essential \
    ca-certificates \
    gnupg \
    python3 \
    python3-pip \
    python3-venv

# GitHub CLI
if ! command -v gh >/dev/null 2>&1; then
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
        | tee /usr/share/keyrings/githubcli-archive-keyring.gpg > /dev/null

    chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg

    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
        | tee /etc/apt/sources.list.d/github-cli.list > /dev/null

    apt update
    apt install -y gh
fi

# Node.js 22 LTS
if ! command -v node >/dev/null 2>&1; then
    curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
    apt install -y nodejs
fi

echo
echo "================================"
echo " Development setup complete!"
echo "================================"
echo
echo "Git:      $(git --version)"
echo "GitHub:   $(gh --version | head -1)"
echo "Node:     $(node --version)"
echo "NPM:      $(npm --version)"
echo "Python:   $(python3 --version)"
echo "Pip:      $(pip3 --version | awk '{print $2}')"
echo
echo "Next step:"
echo "  gh auth login"
