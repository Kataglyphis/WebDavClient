# AGENTS.md

Guidance for coding agents (and new contributors) working in WebDavClient.

**Reuse before adding Bash or PowerShell code.** Search this repository and every direct
submodule, including `third_party/ANTfrastructure`, for an existing implementation. Call or
extend its canonical owner, passing project-specific values as arguments. For new behavior
needed by multiple consumers, create or extend one shared owner module and call it here.
Keep unique product logic in this repository.

Laid out per ANTfrastructure's
[`third_party/ANTfrastructure/shared/templates/AGENTS.md.template`](third_party/ANTfrastructure/shared/templates/README.md).
The rule that shapes it: *would this still be true in a different project?* If
yes, ANTfrastructure owns it and § 2 links to it. If no, it is written out in § 3.

## 1. What this project is

A Python package for talking to a WebDAV host. Python ≥ 3.10, managed with `uv`. It builds
a **binary** wheel: the hub packaging driver exports `CYTHONIZE=True`, and `setup.py` then
compiles every module with Cython and strips the sources from the wheel. OrchestrANT builds
its wheel the same way (same driver, same `CYTHONIZE` switch in its own `setup.py`), so
this does not set the lane apart.

| Path | What lives there |
| --- | --- |
| `kataglyphis_webdavclient/` | The package — `webdavclient.py` is the substance |
| `build_support/kataglyphis_wheel.py` | The hub-owned, manifest-checked wheel rewriter; `MANIFEST.in` ships it in the sdist |
| `tests/` | `test_webdav_client.py` and the `mock_webdav_server.py` it starts, plus `unit/`, `integration/`, `fuzzy/` and `remote/` (the mock server's document root) |
| `bench/`, `demo/` | Benchmarks and a runnable example |
| `scripts/linux/` | Seven thin wrappers over ANTfrastructure drivers: the four Python CI lanes, plus `setup-dependencies.sh`, `run-lint-gates.sh` and `renovate-local.sh` |
| `scripts/windows/` | `python-ci.psd1` (the hub's Windows build driver reads it, § 2), the `Resolve-BuildModule.ps1` bootstrap, and `setup-dependencies.ps1`, a winget/scoop host-toolchain installer no lane calls |
| `third_party/ANTfrastructure` | The submodule owning every reusable script, module and doc |

Distribution name and module name agree here (`kataglyphis_webdavclient`), so
upstream's `PACKAGE_NAME` derivation from `pyproject.toml` is correct and no
wrapper overrides it.

## 2. What ANTfrastructure owns — links only

**Do not restate these procedures here.** Start at
[`third_party/ANTfrastructure/docs/INDEX.md`](third_party/ANTfrastructure/docs/INDEX.md),
which maps topic → owning document, so these links survive upstream
reorganisation.

| Topic | Where |
| --- | --- |
| Wiring this repo to ANTfrastructure — resolver, actions, libraries | [docs/adopting-in-a-new-project.md](third_party/ANTfrastructure/docs/adopting-in-a-new-project.md) |
| Linux container builds | [docs/linux-build-basics.md](third_party/ANTfrastructure/docs/linux-build-basics.md) |
| Running Linux containers on a Windows host | [docs/rancher-desktop-linux-containers.md](third_party/ANTfrastructure/docs/rancher-desktop-linux-containers.md) |
| The Windows image, its entrypoint and known traps | [docs/windows-builds.md](third_party/ANTfrastructure/docs/windows-builds.md) |
| Bind mount vs tar-pipe, Dev Drive filter setup, container reuse | [docs/windows-container-build-performance.md](third_party/ANTfrastructure/docs/windows-container-build-performance.md) |
| Python CI lanes and the uv traps | [docs/python-ci.md](third_party/ANTfrastructure/docs/python-ci.md) |
| Compiler cache: sccache with two levels, for every compiler | [docs/sccache-standard.md](third_party/ANTfrastructure/docs/sccache-standard.md) |
| Dependency updates and Renovate exit codes | [docs/dependency-updates.md](third_party/ANTfrastructure/docs/dependency-updates.md) |
| The five shell-safety bug classes | [`third_party/ANTfrastructure/AGENTS.md`](third_party/ANTfrastructure/AGENTS.md) § *Shell safety conventions* |
| Code comments: one line, only the why; API docs short; gated | [`third_party/ANTfrastructure/AGENTS.md`](third_party/ANTfrastructure/AGENTS.md#comments-one-line-only-the-why) § *Comments: one line, only the why* |
| Searching the tree: `rg`, not `grep -r` | [`third_party/ANTfrastructure/AGENTS.md`](third_party/ANTfrastructure/AGENTS.md) § *Searching the tree: ripgrep (`rg`)* |

**Every `scripts/linux/*.sh` here is a wrapper, not an implementation.** Each sources
`scripts/linux/lib/antfrastructure.sh` and calls `antfrastructure_exec` (or
`antfrastructure_source`, or runs the path `antfrastructure_path` resolves) into the submodule. Change behaviour **upstream**: a fix
made in the wrapper is a fix the other Python consumers never get.

| Wrapper | Upstream driver | Local addition |
| --- | --- | --- |
| `ci_tests.sh` | `third_party/ANTfrastructure/linux/scripts/02-toolchain/python/ci_tests.sh` | none |
| `ci_static_analysis.sh` | `third_party/ANTfrastructure/linux/scripts/02-toolchain/python/ci_static_analysis.sh` | points `UV_PROJECT_ENVIRONMENT` at the venv the driver creates but never activates |
| `ci_build_docs.sh` | `third_party/ANTfrastructure/linux/scripts/02-toolchain/python/ci_build_docs.sh` | none |
| `ci_packaging.sh` | `third_party/ANTfrastructure/linux/scripts/02-toolchain/python/ci_packaging.sh` | installs `patchelf` — see § 3; sets `PYTHON_BUILD_COMPILER_CACHE=on` and `CC`/`CXX` for sccache (§ 2); then runs the hub's `third_party/ANTfrastructure/linux/scripts/02-toolchain/python/test-free-threaded-wheel.sh` |

**`run-lint-gates.sh` runs the hub lint aggregator with `--ratchets`**, the same call
`.github/workflows/lint-gates.yml` makes with `ratchets: true`. What each of its gates
checks and how a freeze file works:
[`code-quality-tooling.md`](third_party/ANTfrastructure/docs/code-quality-tooling.md#the-scan-root-contract).
This repo freezes rows in `comment-size.allow`, `function-size.allow` and
`code-complexity.allow`, and budgets the passages it shares with a hub page in
`doc-dupes-hub.allow`; a gate with no file here has nothing frozen.

**`scripts/linux/renovate-local.sh` calls the hub's local Renovate driver.** Run it with
`--apply --dry-run` to review changes, then `--apply` to update manifests, locks and the tracked
ANTfrastructure gitlink. The wrapper supplies this repo's root; the shared driver owns token
discovery, updates and refusal behavior.

**The two bootstrap copies**, `scripts/windows/Resolve-BuildModule.ps1` and its bash twin
`scripts/linux/lib/antfrastructure.sh`, cannot live upstream, because they are what *find*
the submodule. The exact `scripts/linux/lib/renovate-git-mode.sh` companion must sit beside
the bash copy. `.antfrastructure-shared.manifest` declares all three, and the shared-config
gate compares them with the hub's templates on every lint run: re-copy after an upstream change
([the hub's `third_party/ANTfrastructure/shared/config/README.md`](third_party/ANTfrastructure/shared/config/README.md#the-template-trees-are-owners-too)).

**The Windows x64 build is the hub's**: `python-ci-windows.yml` runs
`third_party/ANTfrastructure/windows/scripts/python/Invoke-PythonCiBuild.ps1`, which takes this repo's values from
`scripts/windows/python-ci.psd1`: the pinned X.Y and X.Yt (`pinned pinnedt`; X.Yt with only the
`tests` extra), and packaging on the pinned X.Y
([`python-ci.md` § *The Windows build driver*](third_party/ANTfrastructure/docs/python-ci.md#the-windows-build-driver)).
Its static analysis is the hub's `Invoke-CiStaticAnalysis.ps1` on the pinned Python, and it gates.

Two upstream facts repeated here only because they bite before you reach a doc:

- Every ANTfrastructure PowerShell module and the hub's build driver declare
  `#requires -Version 7.0`, and so does `scripts/windows/Resolve-BuildModule.ps1` —
  launch with `pwsh`, never `powershell`.
- Composite actions and the reusable workflows resolve at `@develop`, so an
  ANTfrastructure change a workflow depends on must be pushed **before** the
  consumer change.

## 3. Critical invariant: submodule pins

Builds are supported only at the recorded `third_party/ANTfrastructure` gitlink;
`git submodule update --init --recursive` restores it. A pin move fixes its fallout in the same
commit. No version couples this repo to the hub.

For local work on the newest code, run
`bash third_party/ANTfrastructure/linux/scripts/git-sync-branches.sh` (`--dry-run`
first): [`adopting-in-a-new-project.md` § *Putting every checkout on its branch*](third_party/ANTfrastructure/docs/adopting-in-a-new-project.md#putting-every-checkout-on-its-branch).

## 4. Pitfalls specific to this project

Everything here is false or meaningless in another repo — that is why it is
written out rather than linked.

- **All downloads use the client's validated, atomic path.** `download_files` and
  `download_all_files_iterative` accept the keyword-only `extension` suffix and return a file
  count. Preserve decoded-path validation, same-origin/remote-prefix checks, resolved local
  containment and failure propagation. `tests/unit/test_download_safety.py` covers traversal,
  Windows path syntax, existing symlink escapes and interrupted filtered transfers.
- **Do not fork wheel rewriting in `setup.py`.** Change
  `third_party/ANTfrastructure/shared/python/kataglyphis_wheel.py`, then refresh this repo's
  `build_support/kataglyphis_wheel.py` copy. The `python-wheel-rewrite` shared asset checks it;
  the sdist must keep including the helper so builds work without submodules.

- **`ci_packaging.sh` installs `patchelf` before delegating, a duplicate step.** The binary
  wheel needs it (`auditwheel repair` rewrites the wheel's RPATHs). Upstream's driver installs
  it too, and OrchestrANT's wrapper has no such step: the local step can go.
- **`ci_packaging.sh` exports `WORKSPACE_ROOT` itself; do not remove it.** It runs the
  hub driver with `bash`, not through `antfrastructure_exec`, so that the free-threaded wheel
  suite can follow it, and so misses the export `antfrastructure_exec` makes. Without it
  every tool runs against the submodule tree
  ([the hub's templates README](third_party/ANTfrastructure/shared/linux/templates/README.md#the-three-entry-points)).
- **Do not re-add a `PACKAGE_NAME` default.** The pre-wrapper `ci_tests.sh` defaulted it to
  `orchestr_ant_ion`, the *sibling* project's name, copy-pasted. It only ever worked
  because CI passed the name explicitly. Upstream derives it from `pyproject.toml`, which
  is why that class of bug cannot recur; hardcoding it again reintroduces the failure mode.
- **`tests/remote/` is not a remote host.** It is the document root
  `tests/mock_webdav_server.py` serves (wsgidav on `127.0.0.1:8081`);
  `tests/test_webdav_client.py` starts that server from a module-scoped fixture and asserts
  on the files under `tests/remote/data`, so edit those and the tests change. The paths are
  relative, so run `pytest` from the repo root. Every CI lane runs the whole configured
  suite, `testpaths = tests`: never narrow it to `tests/unit`, which left
  `test_webdav_client.py` and `tests/integration/` on no lane.
  - Linux: the hub's `ci_tests.sh` passes pytest no path of its own.
  - Windows: the hub's driver runs a bare `pytest`, since `python-ci.psd1` sets no `TestPaths`.
- **The X.Yt test leg tests the sources, not the Cython build.** The hub's `ci_tests.sh`
  syncs the project uncompiled, and the hub's packaging proof only *creates* each compiled
  module (`free-threaded-wheel.py prove`), never runs it. So `ci_packaging.sh` runs the hub
  driver as a child, then the hub's `test-free-threaded-wheel.sh`: the locked `tests` extra and the `cpXYt` wheel from `dist/` go into a fresh
  X.Yt venv, and the whole suite runs from a copy of `tests/`, `pytest.ini` and the wheel
  rewriter's `setup.py`/`build_support` fixtures, with no package directory beside them.
  Keep those build fixtures: the wheel rewrite regression reads the real build class.
  `KATAGLYPHIS_EXPECT_COMPILED=1` makes
  `tests/unit/test_free_threading.py` fail when a module is not the compiled one, and on
  any free-threaded leg it fails when importing the package turns the GIL back on. The
  copy, the extra and the env live in `pyproject.toml`'s
  `[tool.antfrastructure.free-threaded-wheel-tests]`, which both Linux rows, the hub's
  Windows x64 build and the `windows-11-arm` stage (`wheel-tests-3.15t.cmd`) read.
- **Module state is shared between threads, so it is locked.** The modules hold one piece
  of mutable state: the set of loguru file sinks in `webdavclient.py`. Without the lock each
  `WebDavClient()` added a sink, so a line was written once per client. Downloads write a private `.part`
  file and rename it into place, so threads that share a destination never interleave.
  `freethreading_compatible=True` in `setup.py` rests on that audit. A new module-level
  cache, global or lazily built object needs a lock as well, and a test in `tests/` that
  drives it from threads.
- **`packages.find` must keep its `include`.** Setuptools' default namespace discovery took
  `third_party/`, `scripts/` and `images/` as top-level packages, so the wheel shipped the
  hub's scripts into `site-packages/third_party/`.
- **There is no Flutter step here.** The pre-wrapper `ci_build_docs.sh` put
  `$WORKSPACE_ROOT/flutter/bin` on `PATH`, copied from a Flutter sibling. It was dropped
  rather than ported; if it reappears, it is copy-paste.

## 5. Build, run, test

Prefer local runs: [how](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/consumer-image-contract.md#run-it-locally-first).

Run the `ci_*.sh` wrappers in the family Linux image, as CI does, for example
`bash third_party/ANTfrastructure/linux/scripts/run-in-ci-image.sh . -- env FREE_THREADED_SYNC_EXTRAS=tests bash scripts/linux/ci_tests.sh kataglyphis_webdavclient`.
On a host without `patchelf`, `ci_packaging.sh` installs it with `sudo apt-get`.

Every lane runs the pinned X.Y and X.Yt, 3.15 and 3.15t. X.Yt syncs only the tests extra
(free-threaded-extras) and gates like X.Y; a dependency without a cp315t wheel breaks it.

```bash
uv sync --all-extras --python 3.15   # the pinned CPython; 3.15t for the free-threaded build

FREE_THREADED_SYNC_EXTRAS=tests bash scripts/linux/ci_tests.sh kataglyphis_webdavclient  # X.Y and X.Yt: whole suite + coverage
bash scripts/linux/ci_static_analysis.sh x64       # codespell, bandit, vulture, ruff, ty (X.Y)
bash scripts/linux/ci_build_docs.sh                # Sphinx, with X.Y's coverage
bash scripts/linux/ci_packaging.sh                 # sdist + cpXY and proved cpXYt wheels, then the suite on the cpXYt one

bash scripts/linux/run-lint-gates.sh     # the lint gates, ratchets included
```

Windows:

```powershell
# Inside :winamd64, from the repo root: the hub's driver, as windows-x64.yml runs it.
pwsh -NoProfile -File .\third_party\ANTfrastructure\windows\scripts\python\Invoke-PythonCiBuild.ps1
```

| CI lane | What it runs |
| --- | --- |
| `.github/workflows/linux-x64.yml`, `linux-arm64.yml` | the two rows of one hub reusable lane, `arches` picking the row; keep their Python versions equal |
| `.github/workflows/windows-x64.yml` | Windows x64 · build + test |
| `.github/workflows/windows-arm64.yml` | the hub's staged arm64 job: `:winarm64` cross-builds the cp315/cp315t `win_arm64` wheels and stages each leg on the image's interpreters, and `windows-11-arm` runs the suite on the installed wheels with `KATAGLYPHIS_EXPECT_COMPILED=1`, installing nothing; a dependency with no `win_arm64` wheel for a leg needs `platform_machine != 'ARM64'` |
| `.github/workflows/lint-gates.yml` | the lint gates; `scripts/linux/run-lint-gates.sh` is the same lint lane for a local run |
| `on-request.yml`, `retry-disk-refusal.yml` | `[ci <lane>]` starts a lane; a disk refusal re-runs |
| `powershell-quality.yml`, `python-static.yml`, `python-refactor.yml`, `code-quality-report.yml` | quality lanes |
| `security-audit.yml`, `submodule-pins.yml`, `renovate-entrypoint.yml` | audit, pin suite, Renovate check |

Every one of them is configuration for an ANTfrastructure reusable workflow; do not
re-inline the steps. Names follow the fleet convention
([`adopting-in-a-new-project.md` § *Workflow file names and display names*](third_party/ANTfrastructure/docs/adopting-in-a-new-project.md#workflow-file-names-and-display-names)).

CI rounds and releases follow the family rule, ANTfrastructure's
[`branch-and-release-strategy.md`](third_party/ANTfrastructure/docs/branch-and-release-strategy.md).
A push or PR runs Linux x64 and the lint gates; Linux arm64,
Windows x64 and Windows arm64 run on request (`[ci arm64]`, `[ci windows]`, `[ci all]`). A
push to `main` releases the `VERSION.txt` version with a cp315 and a cp315t binary wheel from
each lane (Linux x86_64 and aarch64, Windows amd64 and arm64), Linux x64's pure wheel and
sdist, and the hub publisher's `SHA256SUMS`: `release.yml` calls the hub's `release-publish.yml`,
which collects them with its `collect` options. A dry run collects and lists
them and tags nothing: `gh workflow run release.yml --ref develop -f dry-run=true`.

## 6. Docs owned by this repo

Docs here follow the hub's [writing rules](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/writing-docs.md).

- Sphinx sources in `docs/`. Gitignored copies of root `README.md` and `CHANGELOG.md` live in `docs/source/`: `docs/Makefile` and `make.bat` copy them before every
  build, as the hub's `ci_build_docs.sh` does, so edit only the root files. A docs page links
  them as siblings (`README.md#quick-start`); `doc-link-roots.allow` lets the hub's
  `verify_doc_links.py --root` resolve those from the repo root. A new page goes into
  `docs/source/index.rst`'s toctree.
- `conf.py` calls the family theme's `setup_theme()`, which `docs/Makefile` and `make.bat`
  install editable from the hub's vendored DocumANTation before every build. It is not a uv
  path source: a checkout without that submodule would then fail every `uv sync --locked`.
  The brand CSS comes with the theme; do not add a copy under `docs/source/_static/`.
- `README.md` is the short overview the family's README rule asks for
  ([`repository-family.md`](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/repository-family.md#the-readme-rule));
  installation, usage, tests and static analysis are
  [`docs/source/getting-started.md`](docs/source/getting-started.md). `pyproject.toml`'s
  `readme` makes the README the package's long description, so it links with absolute
  GitHub URLs.
- `CHANGELOG.md` and `VERSION.txt` — the version is read from `VERSION.txt`, so
  bump it there, and turn `## [Unreleased]` into its `## [<version>]` section before a merge into
  `main`: the release takes its notes from it and refuses a version without one.
- Update docs in the same PR as user-facing behaviour changes.
