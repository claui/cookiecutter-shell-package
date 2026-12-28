#!/usr/bin/env bats
# shellcheck shell=bash

load test_helper

@test "main function prints the greeting" {
  load_framework
  run {{ cookiecutter.first_main_function }}
  assert_success
  assert_output 'Hello, world!'
}

@test "main function tolerates positional arguments" {
  load_framework
  run {{ cookiecutter.first_main_function }} foo bar
  assert_success
  assert_output 'Hello, world!'
}
