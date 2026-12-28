#!/usr/bin/env bats
# shellcheck shell=bash
# End-to-end tests through the real bin/{{ cookiecutter.first_executable_name }} stub.
# Each test cd's into the sandbox first, proving the tool is independent
# of the working directory it is invoked from.

load test_helper

setup() {
  common_setup
  cd "${TEST_TMP}" || return 1
}

@test "stub prints the greeting from any working directory" {
  run "${PROJECT_ROOT}/bin/{{ cookiecutter.first_executable_name }}"
  assert_success
  assert_output 'Hello, world!'
}

@test "--version works through the stub" {
  run "${PROJECT_ROOT}/bin/{{ cookiecutter.first_executable_name }}" --version
  assert_success
  assert_output --partial '{{ cookiecutter.first_executable_name }} v{{ cookiecutter.project_version }}'
}

@test "unknown options fail through the stub" {
  run "${PROJECT_ROOT}/bin/{{ cookiecutter.first_executable_name }}" --bogus
  assert_failure
  assert_output --partial 'Unknown option'
}
