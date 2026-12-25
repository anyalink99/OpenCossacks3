# editor.exe recovery protocol

Goal: source code of the *Cossacks 3* editor that compiles with Delphi 7 back to the original `editor.exe`, byte for
byte. Target: GOG build, file version 2.0.0.2843, 7,727,616 bytes; its SHA-256 is pinned in `reference.json`. The
binary itself is never committed. The tools read it from `.local/ed2/editor.exe` or `COSSACKS_EDITOR_EXE`.

The resource section of this image is stamped 2018-09-18 17:04, six minutes after the `cossacks.exe` of the same set. It
fits GOG version 2.2.3.92.6008 (2018-09-25), the last one listed for Windows. The other builds at hand are older:
2018-05-20 (GOG) and 2016-09-20 (Steam depot). All carry the same file version, so the stamp tells them apart.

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

## State

The ledger owns every byte, and `tools/editor_image_build.py build` gives a file with the pinned SHA-256. The builder
first inverts every owned byte of its working copy, so a byte that is not rebuilt cannot be equal by accident. What the
result does not claim:

- Constants and strings that the first recovery holds as opaque data of `cossacks.exe` (10,272 bytes of the editor) come from
  the compiled units of that recovery: an operand of the proved body names each of them (`tools/editor_pool_witness.py`).
  The report counts them as `act1-constant-compiled`; no byte is copied from `cossacks.exe`.
- Forms, pictures and other resources are the original's own content, kept as files under `resources/`.
- The build needs the original `editor.exe` and `cossacks.exe`, the Delphi 7 tools and the working files of the provers under
  `.local/ed2` (address maps, compiled carriers). It is a proof, not yet a build of a program from one project.
- The unit `System` is compared with the library's compiled `System.dcu`, not compiled from its source.
- Bytes do not prove names. Names such as `FField0128` or `FPad10`, local variables, and parameters without a witness are
  descriptive. The unused locals in `FindRiverKeyPoints` and `GenerateRivers` are proved by the frame size only, and
  four helper classes of `OSWContext` by their number only.
- `_decl` holds generated declarations with empty bodies. They serve the compilation of other units and are not
  recovered source.
- DCC32 is not deterministic: on rare runs it chooses another form of the same code (seen in `SynHighlighterCpp` and `OSWMod`).
  The builder compiles such a unit again, at most five times, from the same files.

## Rules of work

- Everything stays local; nothing is pushed.
- Few commits, one for each finished stage, dates in UTC. No names of people or machines and no absolute paths in them.
