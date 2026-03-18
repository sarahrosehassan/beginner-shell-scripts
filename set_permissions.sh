#!/usr/bin/env bash

# Sets permissions on the file given as $1 to exactly:
#   owner: rw-
#   group: rw-
#   other: --x
# Uses a SINGLE chmod command and suppresses error output.

chmod 661 "$1" 2>/dev/null