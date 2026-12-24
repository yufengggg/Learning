#!/usr/bin/env bash
if [ "$#" -eq 0 ]; then
    printf 'Usage: bash read-file.sh FILE\n' >&2
    exit 2
fi

cat -- "$1"