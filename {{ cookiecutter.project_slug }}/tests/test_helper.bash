# shellcheck shell=bash
# Common setup for the {{ cookiecutter.project_title }} test suite.
# Everything runs against a throwaway sandbox (HOME, XDG directories)
# with a private PATH for shims, so the suite works offline and
# regardless of the host's actual state.

bats_load_library bats-support
bats_load_library bats-assert

PROJECT_ROOT="$(cd -- "${BATS_TEST_DIRNAME}/.." && pwd)"
BASENAME={{ cookiecutter.first_executable_name }}

common_setup() {
  TEST_TMP="$(mktemp -d)"
  export TEST_TMP
  export SHIM_STATE_DIR="${TEST_TMP}"
  export HOME="${TEST_TMP}/home"
  export XDG_CACHE_HOME="${TEST_TMP}/cache"
  export XDG_CONFIG_HOME="${TEST_TMP}/config"
  mkdir -p -- "${HOME}" "${XDG_CACHE_HOME}" "${XDG_CONFIG_HOME}" \
    "${TEST_TMP}/bin"
  export PATH="${TEST_TMP}/bin:${PATH}"
}

common_teardown() {
  rm -rf -- "${TEST_TMP}"
}

setup() { common_setup; }
teardown() { common_teardown; }

# Source the whole framework (defines {{ cookiecutter.first_main_function }}
# and all supporting functions). The pushd mirrors the internal stub:
# libexec scripts source their siblings relative to the project root.
load_framework() {
  pushd "${PROJECT_ROOT}" > /dev/null || return 1
  # shellcheck source=libexec/{{ cookiecutter.first_executable_name }}.bash
  source "libexec/{{ cookiecutter.first_executable_name }}.bash"
  popd > /dev/null || return 1
}

# Install a PATH shim; the body comes from stdin. Shims can record calls
# and steer their behavior through flag files in SHIM_STATE_DIR.
make_shim() { # <name>
  cat > "${TEST_TMP}/bin/$1"
  chmod +x "${TEST_TMP}/bin/$1"
}
