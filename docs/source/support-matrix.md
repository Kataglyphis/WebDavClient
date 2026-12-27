# Support Matrix

This pilot covers the download API on the four binary-wheel release lanes. For those lanes, the release tier runs the whole suite on pinned CPython X.Y and X.Yt, with and without the GIL ([lane details](ci.md#the-lanes)).
The table is rendered from [`docs/parity.toml`](https://github.com/Kataglyphis/WebDavClient/blob/develop/docs/parity.toml), which names the test behind every `yes`.
Edit the manifest, never the table, then run:

```bash
python3 third_party/ANTfrastructure/linux/scripts/parity_manifest.py --root . --write
```

`run-lint-gates.sh --agents-drift` checks the cells and the rendered block. A cell needs a test, an approved n/a or an open backlog row.

<!-- parity-matrix:begin -->
<!-- Rendered from docs/parity.toml by the hub's parity_manifest.py --write; edit the manifest. -->

| Feature | Linux x64 (CPU) | Linux arm64 (CPU) | Windows x64 (CPU) | Windows arm64 (CPU) |
| --- | :---: | :---: | :---: | :---: |
| D1 File and folder downloads | yes | yes | yes | yes |
| D2 Case-insensitive suffix filters | yes | yes | yes | yes |
| D3 Atomic failure handling | yes | yes | yes | yes |
| D4 Remote path and origin validation | yes | yes | yes | yes |
| D5 Concurrent downloads into one tree | yes | yes | yes | yes |

`yes` a test proves it, `part` a test proves part and a row closes the rest, `no` a row closes it, `n/a` approved as not applicable.

<!-- parity-matrix:end -->
