#!/usr/bin/env bash

# Reads a line of text from stdin and prints the number of words in it.
# (Uses wc -w.)

read -r -p "Enter words to count: " line
printf '%s\n' "$line" | wc -w