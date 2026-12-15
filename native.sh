#!/usr/bin/env bash
# native.sh <source.c|cpp|cc|cxx> [program args...]
# Like fast.sh, but tuned for this machine (-march=native -O3).
set -euo pipefail

usage() {
    echo "Usage: native.sh <source> [program args...]" >&2
    echo "Builds one C/C++ file with -O3 -march=native next to the source" >&2
    echo "and runs it, passing any extra args to the program." >&2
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
[[ -f "$src" ]] || { echo "native.sh: no such file: $src" >&2; exit 1; }

dir="$(cd "$(dirname "$src")" && pwd)"
stem="$(basename "$src")"
stem="${stem%.*}"
bin="$dir/$stem"

case "$src" in
    *.c)
        cc -O3 -march=native -std=c17 -Wall -Wextra -o "$bin" "$src" ;;
    *.cpp|*.cc|*.cxx|*.C)
        c++ -O3 -march=native -std=c++17 -Wall -Wextra -o "$bin" "$src" ;;
    *)
        echo "native.sh: unsupported source type (want .c/.cpp/.cc/.cxx): $src" >&2
        exit 1 ;;
esac

exec "$bin" "$@"
