#!/usr/bin/env bash
# Wrapper around the hub's python/ci_packaging.sh; the CI image provides patchelf.
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/antfrastructure.sh"
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/container-guard.sh"
require_container_run

driver="$(antfrastructure_path "linux/scripts/02-toolchain/python/ci_packaging.sh")"
export WORKSPACE_ROOT="${WORKSPACE_ROOT:-$KATAGLYPHIS_REPO_ROOT}"
# The hub's cached build takes CC and CXX as single executables; the Cython compiles then go through sccache.
export CC="${CC:-clang}" CXX="${CXX:-clang}" PYTHON_BUILD_COMPILER_CACHE="${PYTHON_BUILD_COMPILER_CACHE:-on}"
bash "${driver}" "$@"

# The tests on the installed cp3XYt wheel, named in pyproject.toml's [tool.antfrastructure.free-threaded-wheel-tests].
bash "$(antfrastructure_path "linux/scripts/02-toolchain/python/test-free-threaded-wheel.sh")" ${1:+--python-version "$1"}
