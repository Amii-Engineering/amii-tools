# Contributing to Amii Tools

Thank you for your interest in contributing to Amii Tools! We welcome contributions from the community.

## Development Setup

To ensure code quality and consistent commit history, we use [pre-commit](https://pre-commit.com/) hooks.

### Prerequisites

- [just](https://github.com/casey/just) command runner
- Python (for installing pre-commit)
- Docker (for running tools and tests)

### One-Step Setup

Simply run the following command to set up your environment:

```bash
just dev-setup
```

This will automatically:
1. Install `pre-commit` (if not already installed)
2. Install the git hooks into your local repository

Now, when you try to commit, `pre-commit` will verify your commit message format.

## Commit Guidelines

We enforce **Conventional Commits** to automate our release process. Your commit messages must follow this format:

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Common Types

- `feat`: A new feature (correlates with MINOR in Semantic Versioning)
- `fix`: A bug fix (correlates with PATCH in Semantic Versioning)
- `docs`: Documentation only changes
- `style`: Changes that do not affect the meaning of the code (white-space, formatting, etc)
- `refactor`: A code change that neither fixes a bug nor adds a feature
- `perf`: A code change that improves performance
- `test`: Adding missing tests or correcting existing tests
- `chore`: Changes to the build process or auxiliary tools and libraries such as documentation generation

### Examples

**Good:**
- `feat: add new docker conversion tool`
- `fix: correct permission error in output file`
- `docs: update troubleshooting guide`

**Bad:**
- `added new feature` (missing type)
- `Fixed bug` (incorrect casing/format)
- `WIP` (not descriptive)
