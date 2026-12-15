@ECHO OFF

pushd %~dp0

REM Command file for Sphinx documentation

if "%SPHINXBUILD%" == "" (
	set SPHINXBUILD=sphinx-build
)
set SOURCEDIR=source
set BUILDDIR=build

%SPHINXBUILD% >NUL 2>NUL
if errorlevel 9009 (
	echo.
	echo.The 'sphinx-build' command was not found. Make sure you have Sphinx
	echo.installed, then set the SPHINXBUILD environment variable to point
	echo.to the full path of the 'sphinx-build' executable. Alternatively you
	echo.may add the Sphinx directory to PATH.
	echo.
	echo.If you don't have Sphinx installed, grab it from
	echo.https://www.sphinx-doc.org/
	exit /b 1
)

if "%1" == "" goto help

REM The family theme, editable into the active venv, as docs/Makefile installs it.
uv pip install --quiet --no-deps -e ..\third_party\ANTfrastructure\third_party\DocumANTation\sphinx-kataglyphis-theme
if errorlevel 1 (
	popd
	exit /b 1
)

REM The start page, the sidebar and the project pages, from the root README.md, as docs/Makefile writes them.
python ..\third_party\ANTfrastructure\linux\scripts\stage_markdown_site.py --beside --root .. %SOURCEDIR%
if errorlevel 1 (
	popd
	exit /b 1
)

%SPHINXBUILD% -M %1 %SOURCEDIR% %BUILDDIR% %SPHINXOPTS% %O%
goto end

:help
%SPHINXBUILD% -M help %SOURCEDIR% %BUILDDIR% %SPHINXOPTS% %O%

:end
popd
