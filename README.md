# Amii Tools

[![CI](https://github.com/Amii-Engineering/amii-tools/actions/workflows/ci.yml/badge.svg)](https://github.com/Amii-Engineering/amii-tools/actions/workflows/ci.yml)
[![GitHub release](https://img.shields.io/github/v/release/Amii-Engineering/amii-tools)](https://github.com/Amii-Engineering/amii-tools/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docs](https://img.shields.io/badge/docs-docs.engineering.amii.ca-blue)](https://docs.engineering.amii.ca)

A collection of open-source tools from [Amii](https://www.amii.ca/) to help researchers and developers work more efficiently with high-performance computing (HPC) and cloud resources.

---

## 🎯 Purpose

This repository provides practical utilities developed by the Amii team to simplify common workflows when working with compute resources. Whether you're running jobs on HPC clusters, managing containers, or navigating cloud infrastructure, these tools aim to reduce friction and improve your productivity.

## 📦 Available Tools

| Tool | Description |
|------|-------------|
| [docker-apptainer-converter](./docker-apptainer-converter/) | Convert Docker images to Apptainer `.sif` files in one command without installing Apptainer locally |

---

## 🔧 Tools Overview

### Docker to Apptainer Converter

**Location:** [`docker-apptainer-converter`](./docker-apptainer-converter/)

A containerized solution for converting Docker images to Apptainer/Singularity Image Format (`.sif`) files. This is particularly useful for users on macOS or Windows who need to prepare containers for use on HPC clusters that run Apptainer.

**Key Features:**
- Works on any platform with Docker installed (macOS, Windows, Linux)
- No need to install Apptainer locally
- Supports conversion from container registries or local Docker image files

**Quick Start:**
```bash
cd docker-apptainer-converter

# From Docker Hub
just convert python:3.11-slim

# From GitHub Container Registry
just convert ghcr.io/mila-iqia/milabench:cuda-nightly

# Or a local Docker image
just convert my-local-image:latest
```

**Requirements:**
- [Docker](https://docs.docker.com/get-docker/)
- [just](https://github.com/casey/just#installation) command runner

For detailed usage instructions, see the [tool's README](./docker-apptainer-converter/README.md).

---

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guide](CONTRIBUTING.md) for details on how to set up your development environment and submit changes.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](./LICENSE) file for details.

## 🔗 About Amii

[Alberta Machine Intelligence Institute (Amii)](https://www.amii.ca/) is one of Canada's three national AI institutes, advancing world-leading research and translating scientific discoveries into industry applications.
