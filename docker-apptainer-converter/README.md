# Docker to Apptainer Converter Tool

[![CI](https://github.com/Amii-Engineering/amii-tools/actions/workflows/ci.yml/badge.svg)](https://github.com/Amii-Engineering/amii-tools/actions/workflows/ci.yml)
[![GitHub release](https://img.shields.io/github/v/release/Amii-Engineering/amii-tools)](https://github.com/Amii-Engineering/amii-tools/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docs](https://img.shields.io/badge/docs-docs.engineering.amii.ca-blue)](https://docs.engineering.amii.ca)

A simple one-command tool to convert Docker images to Apptainer `.sif` files using a containerized workflow, even on Mac OS or Windows where Apptainer is not available. No need to install Apptainer on your local machine!

## Overview

This tool provides a seamless way to convert Docker images to Apptainer/Singularity Image Format (`.sif`) files for use on HPC clusters and other environments that use Apptainer.

### How It Works

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           Docker-to-Apptainer Workflow                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  1. Source Image                2. Save as .tar           3. Build Converter│
│  ┌───────────────────┐        ┌───────────────┐         ┌────────────────┐  │
│  │  Local Cache      │  ───►  │  image.tar    │         │ Ubuntu + Appt. │  │
│  │       OR          │        │  (./data/)    │         │ Docker Image   │  │
│  │  Pull from Reg.   │        └───────────────┘         └────────────────┘  │
│  └───────────────────┘                │                         │           │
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

Convert any Docker image with a single command:

```bash
# From Docker Hub
just convert python:3.11-slim

# From GitHub Container Registry
just convert ghcr.io/mila-iqia/milabench:cuda-nightly

# A local image you've already built
just convert my-local-image:latest
```

The `.sif` file will be created in the `./data/` directory.

## Usage

### Command: `convert`

Converts a Docker image to an Apptainer `.sif` file. The command accepts any valid Docker image reference and automatically pulls it if not found locally.

```bash
just convert <image>
```

**Arguments:**
- `<image>`: Any valid Docker image reference

### Examples

```bash
# Docker Hub official images
just convert python:3.11-slim
just convert ubuntu:22.04
just convert node:20-alpine

# Docker Hub with explicit registry
just convert docker.io/library/python:3.11-slim

# NVIDIA images
just convert nvcr.io/nvidia/cuda:12.0-base-ubuntu22.04

# GitHub Container Registry
just convert ghcr.io/mila-iqia/milabench:cuda-nightly

# Other registries
just convert quay.io/prometheus/prometheus:latest
just convert registry.example.com/myimage:v1.0

# Local images (already in your Docker cache)
just convert my-custom-image:latest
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

## Cleanup

```bash
# Remove generated .tar and .sif files from ./data/
just clean

# Remove everything including the converter Docker image
just clean-all
```

## Testing

Run the test suite to verify everything is working correctly:

```bash
just test
```

This pulls a minimal `busybox` image (~1.5MB), converts it to `.sif`, and verifies the output.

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

### Image Not Found
If you get an error about an image not being found, verify:
1. The image name and tag are correct
2. You have network access to the registry
3. For private registries, you're logged in via `docker login`

## License

MIT License - See [LICENSE](../LICENSE) for details.
