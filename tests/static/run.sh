#!/bin/sh
# The run.sh form of tests/static (repository-prototype#523): a library that still has one runs
# it; this fixture's runs the same fixtures, with the package repository it is given
set -eu
echo "tests/static/run.sh: bats fixtures tests/static --repository $1"
exec bats fixtures tests/static --repository "$1"
