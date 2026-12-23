# Commit and Pull Request Conventions

This project follows the [Conventional Commits](https://www.conventionalcommits.org/) specification to maintain a consistent and readable Git history.

## Commit Messages

Commit messages should follow the format:

    <type>(<scope>): <description>

The scope is optional.

### Commit Types

| Type       | Description                                |
| ---------- | ------------------------------------------ |
| `feat`     | Introduce a new feature                    |
| `fix`      | Fix a bug                                  |
| `docs`     | Update documentation                       |
| `style`    | Make formatting-only changes               |
| `refactor` | Restructure code without changing behavior |
| `perf`     | Improve performance                        |
| `test`     | Add or update tests                        |
| `build`    | Modify the build system or dependencies    |
| `ci`       | Modify CI/CD configuration                 |
| `chore`    | Perform general maintenance                |
| `revert`   | Revert a previous change                   |

### Scopes

A scope identifies the component affected by the change. Scopes are optional and project-specific.

Examples include `api`, `core`, `deps`, `devcontainer`, `infra` and `config`.

### Examples

- `feat(core): implement linear regression`
- `fix(api): handle invalid input`
- `docs: update installation instructions`
- `test(core): add regression tests`
- `build(deps): update dependencies`
- `ci: configure release workflow`
- `chore(devcontainer): modernize development environment`

### Breaking Changes

Indicate a breaking change by adding `!` before the colon or including a `BREAKING CHANGE:` footer in the commit message.

Examples:

- `feat(api)!: change prediction interface`
- `refactor(core)!: remove deprecated methods`

### Guidelines

- Use the imperative mood (e.g., "add" rather than "added").
- Keep descriptions concise and informative.
- Use lowercase for commit types and scopes.
- Avoid ending descriptions with a period.
- Keep each commit focused on a logical change.
- Use the commit body when additional context is necessary.

## Pull Requests

Pull request titles should follow the same Conventional Commits format as commit messages.

### Examples

- `feat: add linear regression support`
- `fix(core): resolve numerical instability`
- `docs: improve contribution guidelines`
- `ci: implement automated publishing`

### Guidelines

- Use a title that summarizes the overall change.
- Explain the purpose and implementation in the description.
- Reference relevant issues when applicable.
- Ensure all required CI checks pass before merging.
- Prefer squash merging to maintain a clean Git history.

## References

- [Conventional Commits](https://www.conventionalcommits.org/)
