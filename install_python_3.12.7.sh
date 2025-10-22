#!/bin/bash

# Script to install Python 3.12.7 using pyenv
# This script will install pyenv and then use it to install Python 3.12.7

set -e

echo "Installing Python 3.12.7 using pyenv..."

# Check if pyenv is already installed
if ! command -v pyenv &> /dev/null; then
    echo "Installing pyenv..."
    
    # Install dependencies for pyenv
    sudo apt-get update
    sudo apt-get install -y make build-essential libssl-dev zlib1g-dev \
        libbz2-dev libreadline-dev libsqlite3-dev wget curl llvm \
        libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev \
        libffi-dev liblzma-dev git
    
    # Install pyenv
    curl https://pyenv.run | bash
    
    # Add pyenv to PATH
    echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.bashrc
    echo 'command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.bashrc
    echo 'eval "$(pyenv init -)"' >> ~/.bashrc
    
    # Source bashrc to make pyenv available in current session
    export PYENV_ROOT="$HOME/.pyenv"
    export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init -)"
else
    echo "pyenv is already installed"
fi

# Install Python 3.12.7
echo "Installing Python 3.12.7..."
pyenv install 3.12.7

# Set Python 3.12.7 as global version
echo "Setting Python 3.12.7 as global version..."
pyenv global 3.12.7

# Verify installation
echo "Verifying Python installation..."
python --version
python3 --version

echo "Python 3.12.7 installation completed successfully!"
echo "You can now use 'python' or 'python3' to access Python 3.12.7"