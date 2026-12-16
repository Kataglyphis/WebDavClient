<div align="center">
  <a href="https://jonasheinle.de">
    <img src="https://raw.githubusercontent.com/Kataglyphis/WebDavClient/develop/images/logo.svg" alt="An ant carrying a file down from a cloud" width="200" />
  </a>

  <h1>WebDavClient</h1>

  <h4>Download files and folders from WebDAV storage.</h4>
</div>

<!-- readme-badges:start -->
<table align="center">
<tr><td align="right"><b>Build</b></td><td><a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/linux-x64.yml"><img alt="Linux x64" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/linux-x64.yml?branch=develop&amp;label=Linux%20x64&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/linux-arm64.yml"><img alt="Linux arm64" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/linux-arm64.yml?branch=develop&amp;label=Linux%20arm64&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/windows-x64.yml"><img alt="Windows x64" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/windows-x64.yml?branch=develop&amp;label=Windows%20x64&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/windows-arm64.yml"><img alt="Windows arm64" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/windows-arm64.yml?branch=develop&amp;label=Windows%20arm64&amp;style=flat-square"></a></td></tr>
<tr><td align="right"><b>Release</b></td><td><a href="https://github.com/Kataglyphis/WebDavClient/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/Kataglyphis/WebDavClient?label=Latest%20release&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/on-request.yml"><img alt="On request" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/on-request.yml?branch=develop&amp;label=On%20request&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/release.yml"><img alt="Release" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/release.yml?branch=main&amp;label=Release&amp;style=flat-square"></a></td></tr>
<tr><td align="right"><b>Quality</b></td><td><a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/lint-gates.yml"><img alt="Lint gates" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/lint-gates.yml?branch=develop&amp;label=Lint%20gates&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/submodule-pins.yml"><img alt="Submodule pins" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/submodule-pins.yml?branch=develop&amp;label=Submodule%20pins&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/code-quality-report.yml"><img alt="Code quality" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/code-quality-report.yml?branch=develop&amp;label=Code%20quality&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/python-static.yml"><img alt="Python static" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/python-static.yml?branch=develop&amp;label=Python%20static&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/powershell-quality.yml"><img alt="PowerShell" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/powershell-quality.yml?branch=develop&amp;label=PowerShell&amp;style=flat-square"></a></td></tr>
<tr><td align="right"><b>Security</b></td><td><a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/security-audit.yml"><img alt="Security audit" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/security-audit.yml?branch=develop&amp;label=Security%20audit&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/codeql.yml"><img alt="CodeQL" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/codeql.yml?branch=main&amp;label=CodeQL&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/github-code-scanning/codeql"><img alt="CodeQL" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/github-code-scanning/codeql?label=CodeQL&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/renovate-entrypoint.yml"><img alt="Renovate" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/renovate-entrypoint.yml?branch=develop&amp;label=Renovate&amp;style=flat-square"></a></td></tr>
<tr><td align="right"><b>Tools</b></td><td><a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/nightly.yml"><img alt="Nightly" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/nightly.yml?branch=develop&amp;label=Nightly&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/python-refactor.yml"><img alt="Refactor preview" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/python-refactor.yml?branch=develop&amp;label=Refactor%20preview&amp;style=flat-square"></a> <a href="https://github.com/Kataglyphis/WebDavClient/actions/workflows/retry-disk-refusal.yml"><img alt="Disk retry" src="https://img.shields.io/github/actions/workflow/status/Kataglyphis/WebDavClient/retry-disk-refusal.yml?branch=develop&amp;label=Disk%20retry&amp;style=flat-square"></a></td></tr>
<tr><td align="right"><b>Community</b></td><td><a href="https://github.com/Kataglyphis/WebDavClient"><img alt="Top language" src="https://img.shields.io/github/languages/top/Kataglyphis/WebDavClient?style=flat-square"></a> <a href="https://www.youtube.com/channel/UC3LZiH4sZzzaVBCUV8knYeg"><img alt="YouTube" src="https://img.shields.io/badge/YouTube-Kataglyphis-FF0000?logo=youtube&amp;logoColor=white&amp;style=flat-square"></a> <a href="https://twitter.com/Cataglyphis_"><img alt="X" src="https://img.shields.io/badge/X-@Cataglyphis__-000000?logo=x&amp;logoColor=white&amp;style=flat-square"></a> <a href="https://www.paypal.com/donate/?hosted_button_id=BX9AVVES2P9LN"><img alt="Donate" src="https://img.shields.io/badge/Donate-PayPal-00457C?logo=paypal&amp;logoColor=white&amp;style=flat-square"></a></td></tr>
</table>
<!-- readme-badges:end -->

[**Docs site**](https://webdavclient.jonasheinle.de/)

WebDavClient is a Python package that downloads files and folders from a WebDAV host. Use it to
communicate to a cloud storage provider (e.g. Nextcloud, ownCloud, Magenta, Synology NAS, QNAP
NAS) and automate your personal storage tasks, in CI for example. Other solutions on PyPI did
not fit my needs and/or were not actively maintained.

## Highlights

- **Downloads a whole remote folder**, subfolders included, keeping its structure (`download_all_files_iterative`).
- **Binary wheels** for Linux x64/arm64 and Windows x64/arm64, the pinned CPython with and without the GIL.
- **A pure-Python wheel** that installs anywhere, and a `SHA256SUMS` with every release.
- **Every module compiled with Cython**, the sources stripped from the binary wheels.
- **Safe across threads**: each download writes a private `.part` file and renames it into place.
- **Tested against a local mock WebDAV server**, so no remote host is needed.

## Quick start

```bash
git clone --recurse-submodules --branch develop https://github.com/Kataglyphis/WebDavClient.git
cd WebDavClient
uv sync --all-extras --python 3.15   # the pinned CPython; 3.15t for the free-threaded build
```

```python
from kataglyphis_webdavclient.webdavclient import WebDavClient

hostname = "https://yourhost.de/webdav"
username = "Schlawiner23"
password = "YOUR_PERSONAL_TOKEN"
remote_base_path = "MyProjectFolder"
local_base_path = "assets"
webdevclient = WebDavClient(hostname, username, password)
webdevclient.download_all_files_iterative(remote_base_path, local_base_path)
```

Filter with `extension=".md"`; downloads raise on HTTP, listing or unsafe-path errors.
Release wheels, logging, the demo script and the tests:
[docs/source/getting-started.md](https://github.com/Kataglyphis/WebDavClient/blob/develop/docs/source/getting-started.md).

## Documentation

| Topic | Read |
| --- | --- |
| Installation, usage, tests, static analysis | [getting-started.md](https://github.com/Kataglyphis/WebDavClient/blob/develop/docs/source/getting-started.md) |
| Quality reports, Ruff, ty, PowerShell checks | [quality tooling](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/code-quality-tooling.md) |
| Renovate updates | [getting-started.md](https://github.com/Kataglyphis/WebDavClient/blob/develop/docs/source/getting-started.md#dependency-updates) |
| Every class and function | [webdavclient.rst](https://github.com/Kataglyphis/WebDavClient/blob/develop/docs/source/webdavclient.rst) |
| What each workflow runs, how a release is made | [ci.md](https://github.com/Kataglyphis/WebDavClient/blob/develop/docs/source/ci.md) |
| What is true only here, and why; the docs build | [development.md](https://github.com/Kataglyphis/WebDavClient/blob/develop/docs/source/development.md) |
| The docs site, with the API rendered | [webdavclient.jonasheinle.de](https://webdavclient.jonasheinle.de/) |
| Rules and commands for agents and contributors | [AGENTS.md](https://github.com/Kataglyphis/WebDavClient/blob/develop/AGENTS.md) |
| Known work | [BACKLOG.md](https://github.com/Kataglyphis/WebDavClient/blob/develop/BACKLOG.md) |
| Changes | [CHANGELOG.md](https://github.com/Kataglyphis/WebDavClient/blob/develop/CHANGELOG.md) |

## Contributing and contact

WebDavClient is one of the [Kataglyphis repositories](https://github.com/Kataglyphis/ANTfrastructure/blob/develop/docs/repository-family.md),
which share one way to contribute and one contact. Licence: MIT, see [LICENSE](https://github.com/Kataglyphis/WebDavClient/blob/develop/LICENSE).
