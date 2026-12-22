# Copyright (c) 2024 Jonas Heinle

"""Build configuration for packaging and optional Cython compilation."""

import os
import runpy
from pathlib import Path

from setuptools import Extension, setup


# The hub's Cython wheel build, a checked copy.
wheel_build = runpy.run_path(
    str(Path(__file__).parent / "build_support/kataglyphis_wheel.py")
)

CYTHONIZE = wheel_build["cythonize_requested"]()

if CYTHONIZE:
    from Cython.Build import cythonize

wheel_build["use_clang"]()


package_dir = "kataglyphis_webdavclient"
version = Path("VERSION.txt").read_text().strip()


def list_py_files(package_dir: str) -> list[str]:
    """Return all Python module file paths under the package directory."""
    return [str(path) for path in Path(package_dir).rglob("*.py")]


py_files = list_py_files(package_dir)

extensions = []
if CYTHONIZE:
    extra_compile_args, extra_link_args = wheel_build["optimisation_args"]()

    extensions = [
        Extension(
            py_file.replace(os.path.sep, ".")[:-3],
            [py_file],
            extra_compile_args=extra_compile_args,
            extra_link_args=extra_link_args,
        )
        for py_file in py_files
    ]

setup_kwargs = {"name": package_dir, "version": version, "zip_safe": False}

if CYTHONIZE:
    setup_kwargs.update(
        {
            "ext_modules": cythonize(
                extensions,
                # A stale in-tree .c from an earlier build hid a changed directive; three modules regenerate in seconds.
                force=True,
                compiler_directives=wheel_build["COMPILER_DIRECTIVES"],
            ),
            "cmdclass": wheel_build["build_commands"]("lld-link"),
            "package_data": {"": ["*.c", "*.so", "*.pyd"]},
        }
    )
else:
    setup_kwargs.update({"packages": [package_dir], "include_package_data": True})

setup(**setup_kwargs)
