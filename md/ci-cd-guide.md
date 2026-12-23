# GitHub Automation

## Overview

| File                            | Purpose                                 |
| ------------------------------- | --------------------------------------- |
| `.github/dependabot.yml`        | Automated dependency updates            |
| `.github/workflows/ci.yml`      | Continuous integration                  |
| `.github/workflows/publish.yml` | Publishing packages to PyPI             |
| `.github/workflows/docs.yml`    | Deploying documentation to GitHub Pages |

## Continuous Integration

The CI workflow runs on pushes, pull requests, and manual execution.

It installs dependencies using `uv sync --locked` and executes the following commands:

| Command             | Description         |
| ------------------- | ------------------- |
| `make format-check` | Check formatting    |
| `make lint-check`   | Check linting       |
| `make test`         | Run tests           |
| `make build`        | Build the package   |
| `make docs-build`   | Build documentation |

CI checks do not modify source files. No additional repository configuration is required.

Results are available in the GitHub Actions tab.

## Dependabot

Dependabot checks for dependency updates weekly.

| Ecosystem        | Dependencies            |
| ---------------- | ----------------------- |
| `uv`             | Python dependencies     |
| `github-actions` | GitHub Actions versions |

Available updates are proposed through pull requests.

Review the changes and CI results before merging. Updates are not automatically merged.

## Package Publishing

The publishing workflow runs when a GitHub release is published and publishing is enabled.

It consists of two jobs:

- **Build:** Validate the project, build the package, and upload distribution artifacts.
- **Publish:** Retrieve the artifacts and publish them to PyPI using Trusted Publishing.

Trusted Publishing uses OpenID Connect (OIDC) to authenticate with PyPI without storing permanent API tokens.

### Initial Configuration

1. Create a GitHub environment named `pypi` under **Settings > Environments**.
2. Register a Trusted Publisher on the [PyPI Publishing page](https://pypi.org/manage/account/publishing/).

3. Navigate to **Settings > Secrets and variables > Actions > Variables**.
4. Create a repository variable named `PUBLISH_TO_PYPI` with the value `true`.

Replace the example values with those of your project. Ensure the package name is available on PyPI.

Publishing is disabled by default and does not require stored credentials when Trusted Publishing is configured.

### Creating a Release

1. Update the package version in `pyproject.toml`.
2. Update the lockfile and validate the package:

   ```sh
   uv lock
   make check
   make build
   ```

3. Commit and push the changes.
4. Navigate to **Releases > Draft a new release**.
5. Create a tag matching the package version, such as `v0.2.0`.
6. Enter the release notes and publish the release.
7. Verify that the build and publish jobs succeed.

Creating a Git tag does not automatically update the package version.

### Manual Publishing

Configure the appropriate PyPI or TestPyPI API token through the `UV_PUBLISH_TOKEN` environment variable.

```sh
make clean
make build
make publish
```

To publish to TestPyPI instead:

```sh
make publish-test
```

## Documentation Deployment

Documentation is generated using MkDocs and hosted on GitHub Pages.

The documentation workflow consists of two jobs:

- **Build:** Install dependencies, build documentation, and upload the generated website as a Pages artifact.
- **Deploy:** Publish the artifact to GitHub Pages.

Deployment occurs only from the default branch when enabled.

### Initial Configuration

1. Update the project information in `mkdocs.yml`
2. Navigate to **Settings > Pages**.
3. Set the publishing source to **GitHub Actions**.
4. Navigate to **Settings > Secrets and variables > Actions > Variables**.
5. Create a repository variable named `DEPLOY_DOCS` with the value `true`.

Documentation deployment is disabled by default.

### Local Documentation

| Command           | Description                               |
| ----------------- | ----------------------------------------- |
| `make docs-serve` | Preview documentation with live reloading |
| `make docs-build` | Generate and validate the static website  |

Documentation source files are stored in `docs/`. The generated website is stored in `site/`.

### Deploying Documentation

Push changes to the default branch or manually run the Documentation workflow from that branch.

After a successful deployment, the website is available at under **Settings > Pages**.

Generated website files are hosted by GitHub Pages and are not committed to the repository.

## Repository Configuration

### Variables

| Variable          | Value  | Purpose                         |
| ----------------- | ------ | ------------------------------- |
| `PUBLISH_TO_PYPI` | `true` | Enable package publishing       |
| `DEPLOY_DOCS`     | `true` | Enable documentation deployment |

### Environments

| Environment    | Purpose                    |
| -------------- | -------------------------- |
| `pypi`         | Trusted Publishing to PyPI |
| `github-pages` | Documentation deployment   |

## Template Initialization

The initialization workflow automatically configures repositories created from the template.

It performs the following operations:

- Generates the project, package, and display names from the repository name.
- Renames the source and test package directories.
- Updates the project name in `pyproject.toml`.
- Updates Python imports and documentation references.
- Regenerates `uv.lock`.
- Removes the initialization workflow.
- Commits and pushes the changes.
- Triggers the CI workflow.

### Naming Convention

Repository names must follow kebab-case (e.g., `my-python-project`).

| Component           | Example             |
| ------------------- | ------------------- |
| Repository name     | `my-python-project` |
| Project name        | `my-python-project` |
| Python package name | `my_python_project` |
| Display name        | My Python Project   |

### Execution

The workflow runs automatically when a repository is created from the template. It only performs initialization on the default branch and does not
initialize the original template repository.

If initialization fails, the workflow can be manually triggered from the GitHub Actions tab.

After successful initialization, the workflow removes itself from the generated repository.

No additional repository configuration or credentials are required.
