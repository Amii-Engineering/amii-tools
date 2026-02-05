# Amii Tools - Top-level justfile
# Run commands across all tools in the repository

# Default recipe to show help
default:
    @just --list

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
