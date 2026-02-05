# Amii-ImageTools - Docker to Apptainer Converter
# A tool to convert Docker images to Apptainer .sif files

# Default recipe to show help
default:
    @just --list

# Ensure the data directory exists
_ensure-data-dir:
    @mkdir -p ./data

# Build the conversion container with Apptainer installed
# Note: Must build for linux/amd64 as Apptainer only provides amd64 deb packages
_build-converter:
    @echo "Building Apptainer conversion container (linux/amd64)..."
    docker build --platform linux/amd64 -t amii-imagetools-apptainer-converter -f Dockerfile.converter .

# Convert a Docker image from a registry to an Apptainer .sif file
# Usage: just convert-docker-to-apptainer docker://docker.io/library/python:3.11-slim
convert-docker-to-apptainer image_url: _ensure-data-dir _build-converter
    #!/usr/bin/env bash
    set -euo pipefail
    
    # Extract image name from URL for naming the output files
    # e.g., docker://docker.io/library/python:3.11-slim -> python_3.11-slim
    image_name=$(echo "{{image_url}}" | sed 's|docker://||' | sed 's|.*/||' | sed 's|:||g' | sed 's|/|_|g')
    
    echo "=================================================="
    echo "Converting Docker image to Apptainer .sif"
    echo "=================================================="
    echo "Image URL: {{image_url}}"
    echo "Output name: ${image_name}"
    echo ""
    
    # Step 1: Pull the Docker image
    echo "[1/4] Pulling Docker image..."
    # Extract the image reference without the docker:// prefix for docker pull
    docker_ref=$(echo "{{image_url}}" | sed 's|docker://||')
    docker pull --platform linux/amd64 "${docker_ref}"
    
    # Step 2: Save the Docker image to a tar file
    echo "[2/4] Saving Docker image to tar archive..."
    docker save -o "./data/${image_name}.tar" "${docker_ref}"
    echo "       Saved to ./data/${image_name}.tar"
    
    # Step 3: Run the conversion container
    echo "[3/4] Starting conversion container..."
    echo "[4/4] Converting tar to .sif (this may take a while)..."
    
    docker run --rm --privileged --platform linux/amd64 \
        -v "$(pwd)/data:/data" \
        amii-imagetools-apptainer-converter \
        /bin/bash -c "apptainer build /data/${image_name}.sif docker-archive:///data/${image_name}.tar"
    
    echo ""
    echo "=================================================="
    echo "Conversion complete!"
    echo "=================================================="
    echo "Output file: ./data/${image_name}.sif"
    echo ""
    echo "You can now use this .sif file with Apptainer:"
    echo "  apptainer exec ./data/${image_name}.sif <command>"
    echo "  apptainer shell ./data/${image_name}.sif"
    echo "  apptainer run ./data/${image_name}.sif"

# Convert an existing Docker .tar file to an Apptainer .sif file
# Place your .tar file in the ./data/ directory first
# Usage: just convert-tar-to-apptainer my-image.tar
convert-tar-to-apptainer tar_filename: _ensure-data-dir _build-converter
    #!/usr/bin/env bash
    set -euo pipefail
    
    # Validate the tar file exists
    if [[ ! -f "./data/{{tar_filename}}" ]]; then
        echo "Error: File ./data/{{tar_filename}} not found!"
        echo ""
        echo "Please place your Docker .tar file in the ./data/ directory"
        echo "You can create a .tar from a local Docker image with:"
        echo "  docker save -o ./data/my-image.tar my-image:tag"
        exit 1
    fi
    
    # Generate output filename by replacing .tar with .sif
    sif_filename=$(echo "{{tar_filename}}" | sed 's|\.tar$|.sif|')
    
    echo "=================================================="
    echo "Converting Docker tar to Apptainer .sif"
    echo "=================================================="
    echo "Input file: ./data/{{tar_filename}}"
    echo "Output file: ./data/${sif_filename}"
    echo ""
    
    # Run the conversion container
    echo "[1/2] Starting conversion container..."
    echo "[2/2] Converting tar to .sif (this may take a while)..."
    
    docker run --rm --privileged --platform linux/amd64 \
        -v "$(pwd)/data:/data" \
        amii-imagetools-apptainer-converter \
        /bin/bash -c "apptainer build /data/${sif_filename} docker-archive:///data/{{tar_filename}}"
    
    echo ""
    echo "=================================================="
    echo "Conversion complete!"
    echo "=================================================="
    echo "Output file: ./data/${sif_filename}"
    echo ""
    echo "You can now use this .sif file with Apptainer:"
    echo "  apptainer exec ./data/${sif_filename} <command>"
    echo "  apptainer shell ./data/${sif_filename}"
    echo "  apptainer run ./data/${sif_filename}"

# Clean up the data directory
clean:
    @echo "Cleaning up data directory..."
    rm -rf ./data/*.tar ./data/*.sif
    @echo "Done!"

# Remove the converter Docker image
clean-all: clean
    @echo "Removing converter Docker image..."
    -docker rmi Amii-ImageTools-apptainer-converter
    @echo "Done!"
