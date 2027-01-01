# AGENTS.md

Rules and commands for agents and contributors in WebDavClient. The linked pages hold the why;
[`development.md`](docs/source/development.md) holds the detail behind § 4.

## 1. What this project is

A Python package that downloads files and folders from a WebDAV host. It is managed with `uv` and ships
binary wheels: every module is compiled with Cython and its source stripped. The distribution and the
module are both `kataglyphis_webdavclient`.

| Path | What lives there |
| --- | --- |
| `kataglyphis_webdavclient/` | The package; `webdavclient.py` is the substance |
| `build_support/kataglyphis_wheel.py` | The hub's Cython wheel build, a checked copy |
| `tests/` | `test_webdav_client.py` and its `mock_webdav_server.py`; `unit/`; `remote/`, the mock server's document root |
| `demo/` | A runnable example |
| `scripts/linux/` | Thin wrappers over hub drivers ([`ci.md` § The wrappers](docs/source/ci.md#the-wrappers)) |
| `scripts/windows/` | `python-ci.psd1` for the hub's Windows driver, the `Resolve-BuildModule.ps1` bootstrap, `setup-dependencies.ps1` (host tools; no lane calls it) |
| `third_party/ANTfrastructure/` | The hub submodule: every reusable script, module and doc |

## 2. What ANTfrastructure owns — links only

Start at the hub's [INDEX](third_party/ANTfrastructure/docs/INDEX.md): it maps each topic to its page.
Follow the [rules for every family repository](third_party/ANTfrastructure/AGENTS.md#rules-for-every-family-repository):
reuse the hub first, one-line why-comments, `rg`, PRs against `develop`, Renovate, local runs in the image.

| Topic | Where |
| --- | --- |
| Wiring this repo to the hub | [adopting-in-a-new-project](third_party/ANTfrastructure/docs/adopting-in-a-new-project.md) |
| Python CI lanes, the uv traps, the Windows build driver | [python-ci](third_party/ANTfrastructure/docs/python-ci.md) |
| Container builds | [Linux](third_party/ANTfrastructure/docs/linux-build-basics.md), [Linux on Windows](third_party/ANTfrastructure/docs/linux-containers-on-windows.md), [Windows](third_party/ANTfrastructure/docs/windows-builds.md), [container performance](third_party/ANTfrastructure/docs/windows-container-build-performance.md) |
| The lint gates and their freeze files | [code-quality-tooling](third_party/ANTfrastructure/docs/code-quality-tooling.md) |
| Branches, CI rounds, releases | [branch-and-release-strategy](third_party/ANTfrastructure/docs/branch-and-release-strategy.md) |
| Dependency updates and Renovate exit codes | [dependency-updates](third_party/ANTfrastructure/docs/dependency-updates.md) |

- `scripts/linux/` holds wrappers: change behaviour in the hub driver.
- `scripts/windows/Resolve-BuildModule.ps1`, `scripts/linux/lib/antfrastructure.sh` and `scripts/linux/lib/renovate-git-mode.sh` are hub copies: change the hub, then copy.
- Launch the Windows scripts with `pwsh`, never `powershell`: every hub module needs PowerShell 7.
- Push a hub change a workflow needs before the consumer change: workflows use the hub at `@develop`.
- Never inline a workflow's steps; each is configuration for a hub reusable workflow.

## 3. Critical invariant: submodule pins

Builds are supported only at the recorded `third_party/ANTfrastructure` gitlink;
`git submodule update --init --recursive` restores it. A pin move fixes its fallout in the same commit. No
version couples this repo to the hub. `lint-gates.yml` checks the pin.

## 4. Pitfalls specific to this project

Each rule's detail: [`development.md`](docs/source/development.md), unless another page is named.

- Every download goes through the client's validated, atomic path; keep its path, origin and containment checks.
- Change wheel rewriting in the hub's `kataglyphis_wheel.py`, never in `setup.py`; keep the helper in the sdist.
- Keep `ci_packaging.sh`'s `WORKSPACE_ROOT` export: it calls the hub driver without `antfrastructure_exec` ([CI](docs/source/ci.md#the-wrappers)).
- Never add a `PACKAGE_NAME` default; the hub derives it from `pyproject.toml`.
- `tests/remote/` is the mock server's document root, not a remote host. Run `pytest` from the repo root.
- Every lane runs the whole suite (`testpaths = tests`); never narrow it to `tests/unit`.
- Keep the free-threaded wheel test's build fixtures ([CI](docs/source/ci.md#the-free-threaded-wheel-test)).
- A new module-level cache, global or lazy object needs a lock and a threaded test in `tests/`.
- Keep the `include` of `packages.find`, or the wheel ships `third_party/` and `scripts/`.
- The docs build copies `README.md` and `CHANGELOG.md` into `docs/source/`; edit only the root files.
- Add no brand CSS under `docs/source/_static/`; it comes with the theme.
- Keep linux-x64 and linux-arm64 on equal Python versions.
- A dependency without a cp315t or a `win_arm64` wheel breaks a leg; mark it per platform.

## 5. Build, run, test

"CI image" means `bash scripts/linux/run-in-container.sh <command>` ([sccache](third_party/ANTfrastructure/docs/sccache-standard.md)). Every lane
runs the pinned X.Y and X.Yt, 3.15 and 3.15t.

| Task | Command | Runs in |
| --- | --- | --- |
| Environment | `uv sync --all-extras --python 3.15` (`3.15t` for the free-threaded build) | host |
| Tests and coverage | `env FREE_THREADED_SYNC_EXTRAS=tests bash scripts/linux/ci_tests.sh kataglyphis_webdavclient` | CI image |
| Static analysis | `bash scripts/linux/ci_static_analysis.sh x64` | CI image |
| Docs | `bash scripts/linux/ci_build_docs.sh` | CI image |
| Wheels, sdist and the cpXYt wheel suite | `bash scripts/linux/ci_packaging.sh` | CI image |
| Lint gates | `bash scripts/linux/run-lint-gates.sh` | CI image |
| Support matrix | `python3 third_party/ANTfrastructure/linux/scripts/parity_manifest.py --root . --write` | host |
| Install the git hooks, once per clone ([why absolute](third_party/ANTfrastructure/docs/adopting-in-a-new-project.md#the-git-hooks-by-reference)) | `git config core.hooksPath "$(git rev-parse --show-toplevel)/third_party/ANTfrastructure/shared/linux/templates/git-hooks"` | host |
| Dependency plan | `bash scripts/linux/renovate-local.sh --apply --dry-run` | host |
| Windows build | `pwsh -NoProfile -File .\third_party\ANTfrastructure\windows\scripts\python\Invoke-PythonCiBuild.ps1` | `:winamd64` image |

- Bump the version in `VERSION.txt`. Before a merge into `main`, join `changelog.d/` into its `## [<version>]` section: the release refuses a version without one.
- A change adds a file to `changelog.d/` and leaves `CHANGELOG.md` alone ([how](third_party/ANTfrastructure/docs/changelog-entries.md)).
- A PR or a develop push runs the gates and Linux x64's X.Y job. `nightly.yml` runs the full lanes when develop
  moved. `[ci arm64]`, `[ci windows]` or `[ci all]` add lanes. `main` releases.

Workflows, each described in [`ci.md`](docs/source/ci.md): `linux-x64.yml`, `linux-arm64.yml`,
`windows-x64.yml`, `windows-arm64.yml`, `lint-gates.yml`, `on-request.yml`, `retry-disk-refusal.yml`,
`python-refactor.yml`, `code-quality-report.yml`, `security-audit.yml`, `release.yml`, `nightly.yml`, `codeql.yml`.

## 6. Docs owned by this repo

Update the docs in the same PR as user-facing behaviour. A new page gets a row in
the README's table. The site's sidebar follows it.

| Page | Topic |
| --- | --- |
| [`README.md`](README.md) | The front page and the package's long description: absolute links only |
| [`getting-started.md`](docs/source/getting-started.md) | Installation, usage, tests, static analysis, dependency updates |
| [`webdavclient.rst`](docs/source/webdavclient.rst) | The API |
| [`ci.md`](docs/source/ci.md) | Workflows, wrappers, the release |
| [`development.md`](docs/source/development.md) | The why behind § 4 |
| [`support-matrix.md`](docs/source/support-matrix.md) | The release-lane download support matrix, rendered from `docs/parity.toml` |
