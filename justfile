# Amii Tools - Top-level justfile
# Run commands across all tools in the repository

# Default recipe to show help
default:
    @just --list

# Set up the development environment (installs pre-commit hooks)
dev-setup:
    @echo "Setting up development environment..."
    @if ! command -v pre-commit &> /dev/null; then \
        echo "pre-commit not found in PATH. Checking if installed via python..."; \
        if ! python3 -m pre_commit --version &> /dev/null; then \
            echo "Installing pre-commit..."; \
            pip3 install pre-commit; \
        fi \
    fi
    @echo "Installing pre-commit hooks..."
    # Run via python3 -m to avoid PATH issues if just installed to user bin
    python3 -m pre_commit install --hook-type commit-msg --hook-type pre-commit
    @echo "Done! Conventional commits are now enforced locally."
    @echo "Note: If 'pre-commit' command still isn't found, you may need to add Python's bin directory to your PATH."


# Run tests for all tools
test:
    @echo "=================================================="
    @echo "Running tests for all Amii Tools"
    @echo "=================================================="
    @echo ""
    @echo "Testing docker-apptainer-converter..."
    cd docker-apptainer-converter && just test
    @echo ""
    @echo "=================================================="
    @echo "All tool tests completed!"
    @echo "=================================================="

# Clean all tools
clean:
    @echo "Cleaning all tools..."
    cd docker-apptainer-converter && just clean

# Deep clean all tools (including Docker images)
clean-all:
    @echo "Deep cleaning all tools..."
    cd docker-apptainer-converter && just clean-all
