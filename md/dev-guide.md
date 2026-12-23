# Development Guide

## Project Structure

```text
.
├── .devcontainer/       # Development environment configuration
├── .githooks/           # Git hooks
├── .github/             # Repository automation and configuration
├── docs/                # Project documentation
├── md/                  # Development and repository guides
├── src/                 # Source code
├── tests/               # Unit and integration tests
├── .gitignore           # Git ignore rules
├── .python-version      # Python version
├── dprint.json          # Formatter configuration
├── LICENSE              # Project license
├── Makefile             # Development commands
├── mkdocs.yml           # Documentation configuration
├── pyproject.toml       # Project and tool configuration
├── README.md            # Project overview
└── uv.lock              # Dependency lockfile
```

## Project Setup

### Initialize a New Project

1. Create a repository using the GitHub template.
2. Use a kebab-case repository name (e.g., `my-python-project`).
3. Wait for the automated initialization workflow to complete.
4. Update project-specific metadata, dependencies, and documentation as needed.

The initialization workflow automatically renames the project and package directories, updates imports and documentation references, and regenerates
the lockfile.

For more information, see [ci-cd-guide](ci-cd-guide.md).

### Development Environment

The project provides a Dev Container configuration that can be used with VS Code Dev Containers or GitHub Codespaces.

The development environment includes:

- Python 3.12.
- uv for dependency and virtual environment management.
- A non-root `vscode` user.
- Preconfigured VS Code extensions and editor settings.
- Automatic formatting on save.
- Automatic dependency installation and Git hook configuration through `postCreateCommand`.

Project dependencies and development tools are installed into the `.venv` virtual environment, which is automatically added to the development
environment's PATH.

The Dev Container configuration is located in `.devcontainer/`.

### Manual Setup

When working outside the Dev Container, ensure that Git, Make, Python, and uv are installed.

Initialize the development environment by running:

```sh
git config --local core.hooksPath .githooks
uv sync
```

These commands configure the repository's Git hooks and install the project dependencies.

## Makefile Commands

The Makefile provides a consistent interface for common development tasks.

| Command                 | Description                                              |
| ----------------------- | -------------------------------------------------------- |
| `make format`           | Format staged files                                      |
| `make format-check`     | Check formatting across the project without changes      |
| `make lint`             | Lint staged files, apply fixes and perform type checking |
| `make lint-check`       | Check linting and types across the project without fixes |
| `make test`             | Run the complete test suite                              |
| `make test-unit`        | Run unit tests                                           |
| `make test-integration` | Run integration tests                                    |
| `make coverage`         | Run unit tests and generate coverage reports             |
| `make check`            | Run formatting checks, linting checks and all tests      |
| `make clean`            | Remove generated files and caches                        |
| `make build`            | Build package distributions                              |
| `make publish`          | Publish distributions to PyPI                            |
| `make publish-test`     | Publish distributions to TestPyPI                        |
| `make docs-serve`       | Preview documentation locally                            |
| `make docs-build`       | Build documentation in strict mode                       |

Formatting and file-specific linting operate on staged files. The `format-check` and `lint-check` commands operate across the project without
automatically modifying files.

Type checking is performed using Pyright across the configured source and test directories.

For CI/CD guidance, see [ci-cd-guide](ci-cd-guide.md).

## Git Hooks

Git hooks are stored in the `.githooks/` directory.

The Dev Container's `postCreateCommand` automatically configures Git to use this directory instead of the default `.git/hooks/` directory.

When working outside the Dev Container, configure Git hooks using the command provided in the Manual Setup section.

### Pre-commit Hook

The pre-commit hook performs the following operations:

1. Runs `make lint`.
2. Runs `make format`.
3. Stages the modified files again.

If linting or formatting fails, the commit is aborted.

The hook automatically applies supported lint fixes and formatting changes. Avoid partially staging files when committing because the hook stages the
complete modified files.

For commit message and pull request guidelines, see [git-guide](git-guide.md).

## Language Support and Tooling

The development environment provides language support, formatting, and linting for the following file types.

| File type  | Language support     | Formatter | Linter |
| ---------- | -------------------- | --------- | ------ |
| Python     | Python + Pylance     | Ruff      | Ruff   |
| JSON       | VS Code built-in     | dprint    | —      |
| JSONC      | VS Code built-in     | dprint    | —      |
| YAML       | Red Hat YAML         | dprint    | —      |
| TOML       | Even Better TOML     | dprint    | —      |
| Markdown   | VS Code built-in     | dprint    | —      |
| Shell      | Bash IDE             | dprint    | —      |
| Dockerfile | Container Tools      | dprint    | —      |
| Makefile   | Make Language Server | mbake     | mbake  |

### Additional Development Tools

| Tool        | Purpose                               |
| ----------- | ------------------------------------- |
| uv          | Dependency and environment management |
| Pyright     | Static Python type checking           |
| pytest      | Automated testing                     |
| pytest-cov  | Test coverage reporting               |
| pytest-mock | Mocking dependencies during testing   |
| uv-build    | Python package build backend          |

### Configuration Files

| File                              | Purpose                           |
| --------------------------------- | --------------------------------- |
| `pyproject.toml`                  | Project metadata and Python tools |
| `uv.lock`                         | Locked project dependencies       |
| `dprint.json`                     | Multi-language formatting         |
| `Makefile`                        | Development commands              |
| `.devcontainer/Dockerfile`        | Development container image       |
| `.devcontainer/devcontainer.json` | Editor and container settings     |
| `.githooks/`                      | Repository-managed Git hooks      |

## Documentation

Project documentation is built using MkDocs, which converts Markdown files into a static documentation website.

### Documentation Structure

| File or directory | Purpose                                        |
| ----------------- | ---------------------------------------------- |
| `docs/`           | Project documentation files                    |
| `docs/index.md`   | Documentation homepage                         |
| `docs/api.md`     | API reference documentation                    |
| `mkdocs.yml`      | Site navigation, theme, plugins and extensions |

### Writing Documentation

To add a documentation page:

1. Create a Markdown file in the `docs/` directory.
2. Add the page to the `nav` section of `mkdocs.yml`.
3. Write the documentation using Markdown syntax.
4. Preview and build the documentation locally.

### Documentation Commands

| Command           | Description                               |
| ----------------- | ----------------------------------------- |
| `make docs-serve` | Preview documentation with live reloading |
| `make docs-build` | Build the static documentation website    |

Documentation changes should be previewed locally and successfully built before committing.

For automated documentation deployment, see [ci-cd-guide](ci-cd-guide.md).
