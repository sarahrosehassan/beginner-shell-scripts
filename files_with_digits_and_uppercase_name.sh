#!/usr/bin/env bash

# Lists filenames in the current directory that:
#  1) contain at least one digit somewhere in the file contents, AND
#  2) have at least one uppercase letter somewhere in the filename.
# Prints only matching names (via grep -l).

grep -l '[[:digit:]]' *[[:upper:]]*