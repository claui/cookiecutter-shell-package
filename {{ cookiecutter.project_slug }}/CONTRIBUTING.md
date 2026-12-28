# Contributing to {{ cookiecutter.project_title }}

## Setting up {{ cookiecutter.project_title }} for development

To set up {{ cookiecutter.project_title }} for development, you need
Bash, Shellcheck, bats, bats-assert, and bats-support installed on
your system. On Debian:

```shell
sudo apt install bats bats-assert bats-support shellcheck
```

## Generating the man page

To generate the man page, run:

```shell
sphinx-build -aqEW -b man doc/sphinx build/man
```

Note: This requires the `myst-parser` and `sphinx` Python packages
to be installed.

To open the generated man page, run:

```shell
man build/man/{{ cookiecutter.first_executable_name }}.1
```

## Running the linter

To execute the linter, run:

```shell
shellcheck bin/* libexec/*.bash tests/test_helper.bash tests/*.bats
```

## Running the tests

The test suite uses bats with bats-assert/bats-support.

To run the whole suite:

```shell
bats tests/
```

To run a single test file:

```shell
bats tests/options.bats
```

To run a single test by name (substring match via `-f`):

```shell
bats -f 'unknown option is rejected' tests/options.bats
```

The suite also runs automatically during `debuild`/`dpkg-buildpackage`,
unless the `nocheck` build profile (`-Pnocheck`) or
`DEB_BUILD_OPTIONS=nocheck` is given.
When building with `makepkg`, it runs in the `check` phase unless
`--nocheck` is given.
