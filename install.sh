#!/usr/bin/env bash
# install.sh [--prefix DIR]
# Install ez/fast.sh/native.sh into DIR (default: ~/.local/bin).
# Does not edit shell rc files; make sure the prefix is on your PATH.
set -euo pipefail

prefix="${HOME}/.local/bin"
if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    echo "Usage: bash install.sh [--prefix DIR]" >&2
    echo "Installs ez, fast.sh and native.sh into DIR (default ~/.local/bin)." >&2
    exit 0
fi
if [[ "${1:-}" == "--prefix" ]]; then
    [[ -n "${2:-}" ]] || { echo "install.sh: --prefix needs a directory" >&2; exit 2; }
    prefix="$2"
elif [[ -n "${1:-}" ]]; then
    echo "install.sh: unknown argument: $1" >&2
    exit 2
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$prefix"
for f in ez fast.sh native.sh; do
    cp "$script_dir/$f" "$prefix/$f"
    chmod +x "$prefix/$f"
    echo "installed: $prefix/$f"
done

case ":$PATH:" in
    *":$prefix:"*) ;;
    *) echo "note: $prefix is not on your PATH; add it (e.g. in ~/.bashrc: export PATH=\"\$HOME/.local/bin:\$PATH\")" >&2 ;;
esac
echo "Restart your shell (or open a new one), then try: ez hello.c"
