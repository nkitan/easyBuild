# easyBuild

Build and run a single C/C++ file straight from the shell.

## Status

Minimal first implementation of the originally planned design: `install.sh`,
the `ez` launcher, and the `fast.sh`/`native.sh` build scripts now exist
(they were README-only before). Single-file programs only — no build
system, dependency handling or incremental builds.

## What it does

`ez <file>` compiles one C or C++ source file and runs the resulting
binary (placed next to the source), passing any trailing arguments to the
program:

| Command | Build used |
| --- | --- |
| `ez hello.c [args...]` / `ez --fast …` | `cc`/`c++ -O2` (`fast.sh`) |
| `ez --native hello.c [args...]` | `cc`/`c++ -O3 -march=native` (`native.sh`) |
| `bash fast.sh hello.c` / `bash native.sh hello.c` | same, without installing |

## Quick start

Requires a C/C++ compiler (`cc`/`c++`):

```bash
git clone https://github.com/nkitan/easyBuild
cd easyBuild
bash install.sh           # installs ez/fast.sh/native.sh into ~/.local/bin
# restart your shell (or ensure ~/.local/bin is on PATH), then:
ez hello.c
```

`install.sh` accepts `--prefix DIR` to install elsewhere; it does not edit
your shell rc files — it warns if the prefix is not on `PATH`.

Or skip installing and call the scripts directly:

```bash
bash fast.sh cfile.c
bash native.sh cfile.c
```

## Usage

```bash
ez cfile.c              # build (-O2) + run
ez --native cfile.cpp   # build (-O3 -march=native) + run
ez prog.c hello world   # trailing args go to the program
ez --help
```

## Project structure

```
install.sh   # Copies ez/fast.sh/native.sh to ~/.local/bin (or --prefix DIR)
ez           # Launcher: picks fast.sh by default, native.sh with --native
fast.sh      # Single-file build+run with -O2
native.sh    # Single-file build+run with -O3 -march=native
LICENSE
README.md
```

## Development

```bash
bash -n install.sh fast.sh native.sh ez
bash install.sh --prefix /tmp/easybuild-test
printf '#include <stdio.h>\nint main(void){puts("hi");}\n' > /tmp/hello.c
/tmp/easybuild-test/ez /tmp/hello.c   # prints: hi
```

## License

MIT — see [LICENSE](LICENSE).
