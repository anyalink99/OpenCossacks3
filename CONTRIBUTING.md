# Contributing to OpenCossacks3

OpenCossacks3 recovers *Cossacks 3* source code that compiles back to the original executable byte for byte, and
will build a portable Free Pascal engine from those sources.

## Ground rules

- **Own sources only.** Work from this project's recovered sources in `decomp/` and from the original binaries you
  own. Do not copy, translate or consult source code from other reconstruction projects, including
  pakompom/Cossacks3_decomp, unless its license allows it and the material is recorded in `NOTICE.md`.
- **No game files or private data in Git.** Never commit game executables, game data, compiler binaries,
  reference databases, user or machine names, e-mail addresses or absolute paths of your machine.
- **Proofs decide.** A recovered body counts only when its build reproduces the original bytes and the receipt
  that proves it is checked in.
- **Attribution.** Keep the license files and notices of third-party code. Record any new outside material in
  `NOTICE.md`.

## Local setup

- Windows x64, Python 3.10+ and Git.
- The Delphi 7 compiler, NASM and the reference executables are kept under `.local/`, which is not tracked.
- See [`docs/ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md) for the verification commands and
  [`docs/RESEARCH_GUIDE.md`](docs/RESEARCH_GUIDE.md) for the recovery workflow.

## Pull request checklist

- The Act 1 verifiers still pass.
- New sources come with their proofs.
- No game files, compiler outputs, private data or absolute local paths are included.
