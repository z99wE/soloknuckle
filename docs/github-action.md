# GitHub Action

Run Soloknuckle as a GitHub Action to gate PRs/pushes on production-hygiene checks.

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

## Notes

- Action source: [`action.yml`](../action.yml).
- `v1` major tag points to the latest compatible v1 release.
- First-time GitHub Marketplace listing requires publishing the release from the GitHub web UI with the Marketplace checkbox enabled.
