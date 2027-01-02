# Continuous integration

What each workflow runs, what the wrappers keep locally, and how a release is made. The commands an agent
needs first are in
[`AGENTS.md` § 5](https://github.com/Kataglyphis/WebDavClient/blob/develop/AGENTS.md#5-build-run-test).

## Rounds and the release

CI rounds and releases follow the family rule in ANTfrastructure's
[`branch-and-release-strategy.md`](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/branch-and-release-strategy.md).
The family's [three CI tiers](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/branch-and-release-strategy.md#nightly)
apply. Tier 1, a PR into `main` or `develop` and a push to `develop`, runs the gates and Linux x64's fast job: the
pinned X.Y only. Tier 2, `nightly.yml`, runs when `develop` moved: Linux x64's full job (X.Y and X.Yt), then the
`Nightly verdict`. Tier 3, a push to `main`, runs every lane through `release.yml`. Linux arm64,
Windows x64 and Windows arm64 also run on request: `[ci arm64]`, `[ci windows]` or `[ci all]` in a commit message.
A push to any other branch runs nothing; its PR does.

A push to `main` releases the `VERSION.txt` version. The release carries a cp315 and a cp315t binary wheel
from each lane (Linux x86_64 and aarch64, Windows amd64 and arm64), Linux x64's pure wheel and sdist, and the
hub publisher's `SHA256SUMS`. `release.yml` calls the hub's `release-publish.yml`, which collects them with its
`collect` options. A dry run collects and lists them and tags nothing:
`gh workflow run release.yml --ref develop -f dry-run=true`.

## The lanes

Every lane but tier 1's Linux x64 job runs the pinned X.Y and X.Yt, 3.15 and 3.15t. X.Yt syncs only the `tests` extra and gates like
X.Y, so a dependency without a cp315t wheel breaks it.

| Workflow | What it runs |
| --- | --- |
| `linux-x64.yml`, `linux-arm64.yml` | The two rows of one hub reusable lane, `arches` picking the row; keep their Python versions equal. `linux-x64.yml`'s `linux` job is tier 1's X.Y-only run, its `linux-full` job the full one |
| `nightly.yml` | Tier 2: the full Linux x64 job when `develop` moved, then the `Nightly verdict` |
| `codeql.yml` | CodeQL (`actions`, `python`) weekly and on a push to `main`, through the hub's reusable workflow |
| `windows-x64.yml` | The hub's Windows build driver: build and test |
| `windows-arm64.yml` | The hub's staged arm64 job, below |
| `lint-gates.yml` | The lint gates; `scripts/linux/run-lint-gates.sh` runs them locally. [The same job](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/one-lint-job.md) checks Python, PowerShell, the lockfile, the submodule pin and the Renovate wrapper |
| `on-request.yml` | Starts the lanes a commit message's `[ci <lane>]` names |
| `retry-disk-refusal.yml` | Re-runs one job refused for runner disk, in every workflow that reaches `prepare-linux-ci-host`; a new one gets a row in its list |
| `python-refactor.yml`, `code-quality-report.yml`, `security-audit.yml` | The refactor preview, the quality report and the weekly lockfile audit |
| `release.yml` | A push to `main`: the release above |

Every workflow is configuration for an ANTfrastructure reusable workflow; do not inline the steps again.
Names follow the fleet convention
([`adopting-in-a-new-project.md` § Workflow file names](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/adopting-in-a-new-project.md#workflow-file-names-and-display-names)).

`windows-arm64.yml`: `:winarm64` cross-builds the cp315 and cp315t `win_arm64` wheels and stages each leg
on the image's interpreters. `windows-11-arm` then runs the suite on the installed wheels with
`KATAGLYPHIS_EXPECT_COMPILED=1` and installs nothing. A dependency with no `win_arm64` wheel for a leg needs
`platform_machine != 'ARM64'`.

The Windows x64 build is the hub's: `python-ci-windows.yml` runs
`Invoke-PythonCiBuild.ps1`, which reads this repo's values from `scripts/windows/python-ci.psd1`. Those are
the pinned X.Y and X.Yt (`pinned pinnedt`, X.Yt with only the `tests` extra) and packaging on the pinned X.Y
([`python-ci.md` § The Windows build driver](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/python-ci.md#the-windows-build-driver)).
Its static analysis is the hub's `Invoke-CiStaticAnalysis.ps1` on the pinned Python, and it gates.

## The wrappers

Every `scripts/linux/*.sh` here is a wrapper. Each sources `scripts/linux/lib/antfrastructure.sh` and calls
`antfrastructure_exec`, `antfrastructure_source` or the path `antfrastructure_path` resolves. Change
behaviour in the hub: a fix in a wrapper is one the other Python consumers never get.

| Wrapper | Upstream driver | Local addition |
| --- | --- | --- |
| `ci_tests.sh` | `third_party/ANTfrastructure/linux/scripts/02-toolchain/python/ci_tests.sh` | none |
| `ci_static_analysis.sh` | `third_party/ANTfrastructure/linux/scripts/02-toolchain/python/ci_static_analysis.sh` | points `UV_PROJECT_ENVIRONMENT` at the venv the driver creates but never activates |
| `ci_build_docs.sh` | `third_party/ANTfrastructure/linux/scripts/02-toolchain/python/ci_build_docs.sh` | none |
| `ci_packaging.sh` | `third_party/ANTfrastructure/linux/scripts/02-toolchain/python/ci_packaging.sh` | exports `WORKSPACE_ROOT` and the compilers for sccache, then runs the hub's `test-free-threaded-wheel.sh` |
| `run-lint-gates.sh` | `third_party/ANTfrastructure/linux/scripts/run-lint-gates.sh` | none |
| `renovate-local.sh` | The hub's local Renovate driver, with this repo's root | none |

`ci_packaging.sh` runs the hub driver with `bash`, not through `antfrastructure_exec`, so that the
free-threaded wheel suite can follow it. It therefore exports `WORKSPACE_ROOT` itself; without it every tool
runs against the submodule tree
([the hub's templates README](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/shared/linux/templates/README.md#the-three-entry-points)).

CI, the git hooks and a run by hand read the gates' flags from `[lint-gates]` in `quality-report.toml`. The gates and
their freeze files:
[`code-quality-tooling.md`](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/code-quality-tooling.md#the-scan-root-contract).
This repo freezes rows in `comment-size.allow`, `function-size.allow` and `code-complexity.allow`. It budgets
the passages it shares with a hub page in `doc-dupes-hub.allow`. A gate with no file here has nothing frozen.

## The free-threaded wheel test

The X.Yt test leg tests the sources, not the Cython build. The hub's `ci_tests.sh` syncs the project
uncompiled, and the hub's packaging proof only creates each compiled module (`free-threaded-wheel.py prove`).
So `ci_packaging.sh` runs the hub driver, then the hub's `test-free-threaded-wheel.sh`:

1. The locked `tests` extra and the cpXYt wheel from `dist/` go into a fresh X.Yt venv.
2. The whole suite runs from a copy of `tests/`, `pytest.ini` and the wheel rewriter's `setup.py` and
   `build_support` fixtures, with no package directory beside them.
3. `KATAGLYPHIS_EXPECT_COMPILED=1` makes `tests/unit/test_free_threading.py` fail when a module is not the
   compiled one. On any free-threaded leg it fails when importing the package turns the GIL back on.

Keep the build fixtures: the wheel rewrite regression reads the real build class. The copy, the extra and the
environment live in `pyproject.toml`'s `[tool.antfrastructure.free-threaded-wheel-tests]`. Both Linux rows, the
hub's Windows x64 build and the `windows-11-arm` stage (`wheel-tests-3.15t.cmd`) read it.
