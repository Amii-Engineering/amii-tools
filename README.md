# Amii-ImageTools: Docker to Apptainer Converter

A simple tool to convert Docker images to Apptainer `.sif` files using a containerized workflow. No need to install Apptainer on your local machine!

## Overview

This tool provides a seamless way to convert Docker images to Apptainer/Singularity Image Format (`.sif`) files for use on HPC clusters and other environments that use Apptainer.

### How It Works

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           Docker-to-Apptainer Workflow                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  1. Pull Docker Image          2. Save as .tar           3. Build Converter │
│  ┌───────────────────┐        ┌───────────────┐         ┌────────────────┐  │
│  │  Container        │  ───►  │  image.tar    │         │ Ubuntu + Appt. │  │
│  │  Registry         │        │  (./data/)    │         │ Docker Image   │  │
│  └───────────────────┘        └───────────────┘         └────────────────┘  │
│                                       │                         │           │
│                                       ▼                         ▼           │
│                          4. Mount & Convert in Container                    │
│                          ┌──────────────────────────────────────────┐       │
│                          │  Conversion Container                    │       │
│                          │  ┌────────────────────────────────────┐  │       │
│                          │  │ /data (mounted from ./data)        │  │       │
│                          │  │   ├── image.tar (input)            │  │       │
│                          │  │   └── image.sif (output)           │  │       │
│                          │  └────────────────────────────────────┘  │       │
│                          │                                          │       │
│                          │  apptainer build /data/image.sif         │       │
│                          │      docker-archive:///data/image.tar    │       │
│                          └──────────────────────────────────────────┘       │
│                                                                             │
│  5. Result: ./data/image.sif ready for use with Apptainer!                  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

## Requirements

- **Docker**: Must be installed and running on your system
  - [Install Docker](https://docs.docker.com/get-docker/)
- **just**: A modern command runner (like make, but simpler)
  - [Install just](https://github.com/casey/just#installation)
  - macOS: `brew install just`
  - Linux: `curl --proto '=https' --tlsv1.2 -sSf https://just.systems/install.sh | bash -s -- --to /usr/local/bin`

## Quick Start

### Convert a Docker Image from a Registry

Simply run one command with the full image URL:

```bash
just convert-docker-to-apptainer docker://docker.io/library/python:3.11-slim
```

The `.sif` file will be created in the `./data/` directory.

### Convert an Existing Docker .tar File

If you already have a Docker image exported as a `.tar` file:

1. Place your `.tar` file in the `./data/` directory
2. Run:

```bash
just convert-tar-to-apptainer my-image.tar
```

## Usage

### Command: `convert-docker-to-apptainer`

Pulls a Docker image from a registry and converts it to a `.sif` file.

```bash
just convert-docker-to-apptainer <image-url>
```

**Arguments:**
- `<image-url>`: The full URL of the Docker image (e.g., `docker://docker.io/library/ubuntu:22.04`)

**Examples:**
```bash
# Convert official Python image
just convert-docker-to-apptainer docker://docker.io/library/python:3.11-slim

# Convert from Docker Hub
just convert-docker-to-apptainer docker://docker.io/nvidia/cuda:12.0-base-ubuntu22.04

# Convert from GitHub Container Registry
just convert-docker-to-apptainer docker://ghcr.io/myorg/myimage:latest

# Convert from a private registry
just convert-docker-to-apptainer docker://registry.example.com/myimage:v1.0
```

### Command: `convert-tar-to-apptainer`

Converts an existing Docker `.tar` archive to a `.sif` file.

```bash
just convert-tar-to-apptainer <tar-filename>
```

**Arguments:**
- `<tar-filename>`: The name of the `.tar` file located in the `./data/` directory

**Examples:**
```bash
# First, export your local Docker image to a tar file
docker save -o ./data/my-custom-image.tar my-custom-image:latest

# Then convert it
just convert-tar-to-apptainer my-custom-image.tar
```

## Output

After conversion, you'll find your `.sif` file in the `./data/` directory:

```
./data/
├── <image-name>.tar    # The intermediate Docker archive (can be deleted)
└── <image-name>.sif    # Your Apptainer image - ready to use!
```

## Using Your .sif File

Once you have your `.sif` file, you can use it with Apptainer on any system:

```bash
# Run a command inside the container
apptainer exec my-image.sif python --version

# Start an interactive shell
apptainer shell my-image.sif

# Run the container's default command
apptainer run my-image.sif
```

## Troubleshooting

### Permission Issues
If you encounter permission issues, ensure Docker has the necessary permissions to access the `./data/` directory.

### Out of Disk Space
The conversion process requires temporary disk space for both the `.tar` file and the `.sif` file. Ensure you have enough space in your Docker data directory and the `./data/` folder.

### Container Registry Authentication
For private registries, you may need to authenticate with Docker first:
```bash
docker login registry.example.com
```

## License

MIT License - See [LICENSE](LICENSE) for details.
