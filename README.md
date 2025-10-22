# Python 3.12.7 Installation

This repository contains multiple approaches to install Python 3.12.7.

## Available Installation Methods

### 1. Docker Installation (Recommended for isolated environments)

The repository includes Docker configuration files for running Python 3.12.7 in a containerized environment.

#### Files:
- `Dockerfile` - Docker configuration with Python 3.12.7
- `docker-compose.yml` - Docker Compose configuration for easy management
- `requirements.txt` - Python dependencies file

#### Usage:
```bash
# Build the Docker image
docker build -t python-3.12.7 .

# Run the container
docker run -it python-3.12.7

# Or use Docker Compose
docker-compose up --build
```

### 2. System Installation using pyenv (Recommended for development)

Use pyenv to manage multiple Python versions on your system.

#### Usage:
```bash
# Run the installation script
./install_python_3.12.7.sh
```

This will:
- Install pyenv if not already present
- Install Python 3.12.7
- Set it as the global Python version

### 3. System Installation using package manager

Install Python 3.12.7 directly using the system package manager.

#### Usage:
```bash
# Run the installation script
./install_python_system.sh
```

This will:
- Add the deadsnakes PPA repository
- Install Python 3.12.7 and related packages
- Install pip for Python 3.12.7

## Verification

After installation, verify Python 3.12.7 is working:

```bash
# For pyenv installation
python --version
python3 --version

# For system installation
python3.12 --version

# Check pip
python3.12 -m pip --version
```

## Notes

- The Docker approach provides complete isolation
- The pyenv approach is best for development with multiple Python versions
- The system approach is simplest but may conflict with existing Python installations
- All approaches include pip for package management