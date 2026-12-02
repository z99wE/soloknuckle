# GitLab CI Integration (Draft)

Use Soloknuckle as a GitLab CI job to gate merges on production-hygiene checks.

## Simple job template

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

## With npm cache

```yaml
soloknuckle:
  stage: test
  image: node:20-alpine
  cache:
    key: ${CI_COMMIT_REF_SLUG}
    paths:
      - .npm/
  variables:
    npm_config_cache: "$CI_PROJECT_DIR/.npm"
  script:
    - npx --yes -p soloknuckle@latest soloknuckle check --strict
  rules:
    - if: '$CI_PIPELINE_SOURCE == "merge_request_event"'
    - if: '$CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH'
```

## Notes

- `--strict` enforces hard gates and exits non-zero on failure (blocks merge when required).
- Pin a version for reproducibility: `soloknuckle@1.3.6`.
- For monorepos, set `working-directory` equivalent by adding `cd <path>` before the command or using `before_script`.

## Future (optional)

- Package as a [GitLab CI/CD component](https://docs.gitlab.com/ee/ci/components/) for one-line `include`.
- Emit machine-readable artifacts for GitLab security/codequality dashboards where applicable.
