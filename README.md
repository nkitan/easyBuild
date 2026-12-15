# easyBuild

A planned workflow-enhancement tool to speed up builds, written in shell
script.

## Status

This repository is currently a placeholder: it contains only this README
and the `LICENSE` file. No install script, `ez` launcher, or
`fast.sh`/`native.sh` build scripts have ever been committed. The design
below is preserved from the original README as the intended direction —
the commands in it do **not** exist yet.

## Intended design

Build/run C/C++ files quickly from the shell:

```bash
# Intended (not yet implemented):
bash install.sh      # install, then restart your shell
ez cfile.c           # build + run via the `ez` command
```

…or, without installing, call the fast/native build scripts directly:

```bash
bash native.sh cfile.c
bash fast.sh cfile.c
```

Once an implementation lands, this README will gain exact install/run
commands matching the scripts actually present in the repo.

## Quick start

There is nothing to install or run yet.

## Project structure

```
LICENSE
README.md
```

## Development

No build, test or lint tooling exists yet.

## License

MIT — see [LICENSE](LICENSE).
