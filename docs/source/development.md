# Development notes

What is true only in this repository, and why. `AGENTS.md` § 4 states each rule in one line; this page holds
the detail.

## Downloads

All downloads use the client's validated, atomic path. `download_files` and
`download_all_files_iterative` take the keyword-only `extension` suffix and return a file count. Keep these
checks:

- decoded-path validation;
- the same-origin and remote-prefix checks;
- resolved local containment;
- failure propagation.

`tests/unit/test_download_safety.py` covers traversal, Windows path syntax, existing symlink escapes and
interrupted filtered transfers.

## Threads

The modules hold one piece of mutable state: the set of loguru file sinks in `webdavclient.py`. A lock
guards it; without it each `WebDavClient()` added a sink, and a line was written once per client. Downloads
write a private `.part` file and rename it into place, so threads that share a destination never interleave.
`freethreading_compatible=True` in `setup.py` rests on that audit. A new module-level cache, global or lazily
built object needs a lock too, and a test in `tests/` that drives it from threads.

## Packaging

The hub's packaging driver exports `CYTHONIZE=True`, and `setup.py` then compiles every module with Cython
and strips the sources from the wheel. OrchestrANT builds its wheel the same way.

- Change wheel rewriting in the hub's `third_party/ANTfrastructure/shared/python/kataglyphis_wheel.py`, then
  refresh `build_support/kataglyphis_wheel.py`. The `python-wheel-rewrite` shared asset checks the copy.
  `MANIFEST.in` keeps it in the sdist, so a build works without submodules.
- `packages.find` keeps its `include`. Setuptools' default namespace discovery took `third_party/`,
  `scripts/` and `images/` as top-level packages, and the wheel shipped the hub's scripts.
- The distribution and the module are both `kataglyphis_webdavclient`. The hub derives `PACKAGE_NAME` from
  `pyproject.toml`, so no wrapper sets a default; a hard-coded name once pointed at another project.

## Tests

`tests/remote/` is not a remote host. It is the document root `tests/mock_webdav_server.py` serves (wsgidav
on `127.0.0.1:8081`). `tests/test_webdav_client.py` starts that server from a module-scoped fixture and checks
the files under `tests/remote/data`, so editing those changes the tests. The paths are relative: run `pytest`
from the repo root.

Every CI lane runs the whole configured suite, `testpaths = tests`. Never narrow it to `tests/unit`, which
would leave `test_webdav_client.py` and `tests/integration/` on no lane. On Linux the hub's `ci_tests.sh`
passes pytest no path of its own. On Windows the hub's driver runs a bare `pytest`, since `python-ci.psd1`
sets no `TestPaths`.

## The bootstrap copies

`scripts/windows/Resolve-BuildModule.ps1` and `scripts/linux/lib/antfrastructure.sh` find the submodule, so
they cannot live in the hub. `scripts/linux/lib/renovate-git-mode.sh` must sit beside the bash copy.
`.antfrastructure-shared.manifest` declares all three, and the shared-config gate compares them with the hub's
templates on every lint run. Copy them again after a hub change
([the template trees](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/shared/config/README.md#the-template-trees-are-owners-too)).

## The docs build

The hub writes the start page, the sidebar and the project pages from the root files before every build
([the structure of a docs site](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/docs-site-structure.md#a-site-with-its-own-sphinx-sources)).
A new page needs a row in the README's table.

The Linux x64 lane publishes its reports with the docs:
[coverage](https://webdavclient.jonasheinle.de/_static/coverage/index.html),
[tests](https://webdavclient.jonasheinle.de/_static/test_results/pytest-report.html) and
[free-threaded tests](https://webdavclient.jonasheinle.de/_static/test_results/pytest-report-free-threaded.html).

`conf.py` calls the family theme's `setup_theme()`. `docs/Makefile` and `make.bat` install the theme from the
hub's DocumANTation before every build. It is no uv path source, or a checkout without that submodule would
fail every `uv sync --locked`. The brand CSS comes with the theme; add no copy under `docs/source/_static/`.
