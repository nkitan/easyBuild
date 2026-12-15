#!/usr/bin/env bash
# fast.sh <source.c|cpp|cc|cxx> [program args...]
# Build a single C/C++ file with optimisations and run the result.
set -euo pipefail

usage() {
    echo "Usage: fast.sh <source> [program args...]" >&2
    echo "Builds one C/C++ file (cc -O2 / c++ -O2 -std=c++17) next to the" >&2
    echo "source and runs it, passing any extra args to the program." >&2
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    usage
    exit 0
fi
if [[ $# -lt 1 ]]; then
    usage
    exit 2
fi

src="$1"; shift
[[ -f "$src" ]] || { echo "fast.sh: no such file: $src" >&2; exit 1; }

dir="$(cd "$(dirname "$src")" && pwd)"
stem="$(basename "$src")"
stem="${stem%.*}"
bin="$dir/$stem"

case "$src" in
    *.c)
        cc -O2 -std=c17 -Wall -Wextra -o "$bin" "$src" ;;
    *.cpp|*.cc|*.cxx|*.C)
        c++ -O2 -std=c++17 -Wall -Wextra -o "$bin" "$src" ;;
    *)
        echo "fast.sh: unsupported source type (want .c/.cpp/.cc/.cxx): $src" >&2
        exit 1 ;;
esac

exec "$bin" "$@"
