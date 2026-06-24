#!/usr/bin/env bash
set -eu -o pipefail -x

pip install zuban --no-index --find-links dist/ --force-reinstall
zuban --help

ls dist/zuban-*.tar.gz || exit 0

pip install zuban --no-index --find-links dist/ --force-reinstall --no-binary ":all:"
zuban --help
