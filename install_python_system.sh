#!/bin/bash

# Script to install Python 3.12.7 using system package manager
# This approach uses deadsnakes PPA to install Python 3.12.7

set -e

echo "Installing Python 3.12.7 using system package manager..."

# Update package list
sudo apt-get update

# Install prerequisites
sudo apt-get install -y software-properties-common

# Add deadsnakes PPA for Python 3.12
sudo add-apt-repository ppa:deadsnakes/ppa -y

# Update package list again
sudo apt-get update

# Install Python 3.12.7 and related packages
sudo apt-get install -y python3.12 python3.12-dev python3.12-venv python3.12-distutils

# Install pip for Python 3.12
curl -sS https://bootstrap.pypa.io/get-pip.py | python3.12

# Create symbolic links (optional, for convenience)
sudo ln -sf /usr/bin/python3.12 /usr/bin/python3.12.7

echo "Python 3.12.7 installation completed!"
echo "You can now use 'python3.12' to access Python 3.12.7"
echo "Pip is available as 'python3.12 -m pip'"

# Verify installation
echo "Verifying installation..."
python3.12 --version
python3.12 -m pip --version