#!/usr/bin/env python3
"""
Remove VHDL comments (from `--` to end-of-line) while preserving string literals.
Creates a backup for each modified file with a `.bak` extension.
Usage: python remove_comments_vhdl.py <target_dir>
"""
import argparse
from pathlib import Path
import sys


def remove_comments_from_line(line: str) -> str:
    out_chars = []
    i = 0
    in_str = False
    while i < len(line):
        ch = line[i]
        if ch == '"':
            out_chars.append(ch)
            in_str = not in_str
            i += 1
        elif not in_str and ch == '-' and i + 1 < len(line) and line[i+1] == '-':
            # comment start outside string: drop rest of line
            break
        else:
            out_chars.append(ch)
            i += 1
    return ''.join(out_chars).rstrip()


def process_file(p: Path) -> bool:
    try:
        text = p.read_text(encoding='utf-8')
    except UnicodeDecodeError:
        try:
            text = p.read_text(encoding='latin-1')
        except Exception as e:
            print(f"Skipping {p} (read error: {e})")
            return False

    lines = text.splitlines()
    new_lines = []
    changed = False
    for line in lines:
        stripped = remove_comments_from_line(line)
        # Keep trailing whitespace trimmed, but preserve empty lines
        if stripped != line.rstrip():
            changed = True
        new_lines.append(stripped)

    if changed:
        bak = p.with_suffix(p.suffix + '.bak')
        # Only create backup if doesn't exist yet
        if not bak.exists():
            p.rename(bak)
            # write new file (to original path)
            p.write_text('\n'.join(new_lines) + '\n', encoding='utf-8')
        else:
            # If backup already exists, overwrite the file directly but keep backup
            p.write_text('\n'.join(new_lines) + '\n', encoding='utf-8')
        return True
    return False


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('target', nargs='?', default='.', help='Target directory (defaults to current directory)')
    args = parser.parse_args()
    root = Path(args.target)
    if not root.exists():
        print(f"Target not found: {root}")
        sys.exit(2)

    vhdl_files = list(root.rglob('*.vhd'))
    if not vhdl_files:
        print("No .vhd files found.")
        return

    modified = []
    for p in vhdl_files:
        ok = process_file(p)
        if ok:
            modified.append(str(p))

    if modified:
        print('Modified files:')
        for m in modified:
            print(' -', m)
    else:
        print('No changes necessary.')


if __name__ == '__main__':
    main()
