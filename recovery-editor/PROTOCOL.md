# editor.exe recovery protocol

Goal: source code of the *Cossacks 3* editor that compiles with Delphi 7 back to the original `editor.exe`, byte for
byte. Target: GOG build, file version 2.0.0.2843, 7,727,616 bytes; its SHA-256 is pinned in `reference.json`. The
binary itself is never committed. The tools read it from `.local/ed2/editor.exe` or `COSSACKS_EDITOR_EXE`.

## Sources of knowledge

Allowed:

- the recovered sources of `cossacks.exe` in `decomp/` and the Free Pascal port in `port/`;
- the original binaries: every build of the game and of its editor for Windows and Linux, and other games built on the
  same engine with their editors;
- the Delphi 7 sources and libraries under `decomp/reference/`, and public third-party libraries with their licenses.

Not allowed:

- source code of other reconstructions of this game, in any form, including copies kept in this repository's history
  or on other branches;
- the web, for anything about the game's or the engine's source code.

A name comes from an original binary (RTTI, symbols of the Linux build, strings, resources) or from this project's own
sources. A name without such evidence is descriptive and is chosen here.

## Proofs

- A game function counts for the editor when its recovered source is proved in `cossacks.exe` and its body is proved
  equal in `editor.exe`, address operands aside (`tools/editor_transfer_*.py`).
- A function of the editor itself counts when a fresh Delphi 7 compilation of its source gives the bytes of the
  image, relocations and calls included (`tools/editor_carrier_prove.py`).
- Data, resources and PE structures count when they are derived from tracked sources.
- The ledger (`accepted.json`) is the sum of receipts. The recovery is finished only when the whole file, built from
  tracked sources without any byte taken from the original, has the pinned SHA-256.

## Rules of work

- Everything stays local; nothing is pushed.
- Few commits, one for each finished stage, dates in UTC. No names of people or machines and no absolute paths in them.
