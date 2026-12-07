# Repository guidance

## Repository layout

- `action-templates/actions/<action>/action.yml` defines reusable composite GitHub Actions. Treat inputs, defaults, outputs, and behavior as public interfaces.
- `.github/workflows/` contains CI, release and action-specific test workflows. Action test workflows are named `test-action-<actionname>.yml` and typically invoke the local action after checkout.
- `__tests__/` contains resources exclusively for action tests, including a Maven project and Docker Compose stack. Only action test workflows may use these resources. Place resources needed by new action tests in this directory.
- `docs/` is a VitePress site. `generate_docs.py` updates action reference sections in `docs/actions.md` from the action metadata.

## Making changes

- Follow the existing YAML and composite action conventions. Name every action step: the documentation generator reads each step's `name`.
- Keep third-party `uses:` references pinned to a full commit SHA with a version comment, following the surrounding files. Grant workflows only the permissions they need and avoid persisting checkout credentials unless required.
- Preserve compatibility for callers when changing action inputs, outputs or defaults. Update the corresponding action test workflow and fixtures when behavior changes.
- Update action documentation when metadata or behavior changes. Generated sections are enclosed by `<!-- start-<action-directory> -->` and `<!-- end-<action-directory> -->` markers in `docs/actions.md`; add both markers for a new action before generating. Keep manually maintained usage and permission information outside those sections accurate.
- Use `uv` to run Python. To regenerate the reference in an isolated virtual environment, run the following from the repository root in a shell, then replace `docs/actions.md` with the generated file after reviewing it:

  ```sh
  uv run --no-project --with-requirements requirements.txt python generate_docs.py > docs/actions_copy.md
  ```

## Verification

- Review the matching `.github/workflows/test-action-*.yml` for the relevant action and use it to verify changes in GitHub Actions. Some tests require GitHub context, secrets, services, or release permissions.
- CI runs Super-Linter and runs actionlint through reviewdog on pull requests. Run actionlint locally when available for workflow changes.
- For documentation changes, use the Node and npm versions specified in `docs/package.json`, then run `npm ci --ignore-scripts`, `npm run lint`, and `npm run build` from `docs/`.

## Releases

Releases use semantic-release. The README.md specifies `fix:` for patch releases, `feat:` for minor releases, and `BREAKING CHANGE:` in the PR description body for major releases.
