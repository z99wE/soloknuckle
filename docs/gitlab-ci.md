# GitLab CI Integration

Use Soloknuckle as a GitLab CI job or CI/CD component to gate merges on production-hygiene checks.

## CI/CD Component

Component template: [`templates/soloknuckle.yml`](../templates/soloknuckle.yml)

```yaml
include:
  - component: $CI_SERVER_FQDN/z99wE/soloknuckle/soloknuckle@<version>
    inputs:
      stage: test
      strict: 'true'
      # version: '1.3.6'
      # args: ''
```

> To use this as a GitLab CI/CD Catalog component, the project must be hosted on a GitLab instance, marked as a CI/CD Catalog project, and released with a semantic version tag. If using from GitHub, mirror the repo to GitLab first.

## Plain job template

```yaml
soloknuckle:
  stage: test
  image: node:20-alpine
  script:
    - npx --yes -p soloknuckle@latest soloknuckle check --strict
  rules:
    - if: '$CI_PIPELINE_SOURCE == "merge_request_event"'
    - if: '$CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH'
```

## Notes

- `--strict` exits non-zero on hard-gate violations (recommended for CI).
- Pin a version for reproducibility: `soloknuckle@1.3.6`.
- For monorepos, run the command from the target directory with `before_script: [cd <path>]`.
