# GitHub Action (Draft)

This is a draft for publishing Soloknuckle as a GitHub Action.

## Usage

```yaml
name: soloknuckle
on:
  pull_request:
  push:
    branches: [main]

jobs:
  hygiene:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: z99wE/soloknuckle@v1
        with:
          strict: 'true'
```

## Inputs

| Input | Default | Description |
|---|---|---|
| `working-directory` | `.` | Directory to run Soloknuckle in |
| `strict` | `true` | Fail on hard-gate violations (recommended for CI) |
| `version` | `latest` | soloknuckle npm version to run |
| `args` | `''` | Extra arguments passed to `soloknuckle check` |

## Example: non-strict report mode

```yaml
- uses: z99wE/soloknuckle@v1
  with:
    strict: 'false'
```

## Publish checklist (before marketplace)

- [ ] Confirm action name/branding/description
- [ ] Add/verify LICENSE compatibility for action usage
- [ ] Create a release tag (e.g. `v1`) and major tag strategy
- [ ] Test action in a sample repo (PR pass/fail cases)
- [ ] Add README “GitHub Action” section with usage
- [ ] Publish to GitHub Marketplace (requires repo release/tag)
