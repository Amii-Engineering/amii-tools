# Amii-ImageTools Apptainer Converter Container
# Ubuntu-based container with Apptainer installed for converting Docker images to .sif files

FROM ubuntu:22.04

# Avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies required for Apptainer
RUN apt-get update && apt-get install -y \
    build-essential \
    libseccomp-dev \
    pkg-config \
    uidmap \
    squashfs-tools \
    squashfuse \
    fuse2fs \
    fuse-overlayfs \
    fakeroot \
    cryptsetup \
    curl \
    wget \
    git \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install Apptainer from the official release
# Using Apptainer 1.3.0 (update version as needed)
# Note: Only amd64 packages are available, so this container must be built for linux/amd64
ARG APPTAINER_VERSION=1.3.0
RUN cd /tmp && \
    wget https://github.com/apptainer/apptainer/releases/download/v${APPTAINER_VERSION}/apptainer_${APPTAINER_VERSION}_amd64.deb && \
    apt-get update && \
    apt-get install -y ./apptainer_${APPTAINER_VERSION}_amd64.deb && \
    rm apptainer_${APPTAINER_VERSION}_amd64.deb && \
    rm -rf /var/lib/apt/lists/*

# Create data directory for mounting
RUN mkdir -p /data

# Set working directory
WORKDIR /data

# Verify Apptainer installation
RUN apptainer --version

# Default command
CMD ["/bin/bash"]
