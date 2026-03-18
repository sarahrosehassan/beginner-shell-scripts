# Beginner Shell Scripts

A small collection of beginner-friendly Bash scripts.

## Scripts

1. `files_with_digits_and_uppercase_name.sh`
- Lists files in the current directory whose **filename contains an uppercase letter** and whose **file contents contain at least one digit**.
- Command used: `grep -l '[[:digit:]]' *[[:upper:]]*`

2. `list_files_not_other_writable`
- Lists regular files in the current directory that are **not writable by others**.
- Command used: `find . -maxdepth 1 -type f ! -perm -o=w`

3. `set_permissions.sh`
- Sets permissions on a file passed as the first argument (`$1`) to mode `661`.
- This means:
  - owner: `rw-`
  - group: `rw-`
  - others: `--x`
- Command used: `chmod 661 "$1" 2>/dev/null`

4. `word_count_stdin.sh`
- Prompts for a line of input and prints the word count.
- Uses `wc -w` on the entered text.

## Requirements

- Bash shell
- Standard Unix tools (`grep`, `find`, `chmod`, `wc`)

## Usage

From the project folder:

```bash
chmod +x *.sh list_files_not_other_writable
```

Run scripts:

```bash
./files_with_digits_and_uppercase_name.sh
./list_files_not_other_writable
./set_permissions.sh <filename>
./word_count_stdin.sh
```

## Example

```bash
echo "hello 123" > FileA.txt
./files_with_digits_and_uppercase_name.sh
# Output: FileA.txt
```
