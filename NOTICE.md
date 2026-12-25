# Attribution and provenance

OpenCossacks3 is an independent reconstruction of Cossacks 3, developed by GSC Game World. It is not affiliated
with the game's developers or publisher and grants no rights to the original game, its executables or its assets.
The project's own license is in `LICENSE`. This file records material that came from other projects.

## 1. Reconstruction toolchain (`decomp/`)

The toolchain under `decomp/` comes from **pakompom/SpaceRangersHD_decomp**
(https://github.com/pakompom/SpaceRangersHD_decomp), commit `28766d75a4a22c6700fb60cf9e6d0c695cc5edfa`. That covers
the Rust matching, the Pascal parser, type layout and compiler generation, compiler inputs, tests and upstream
documentation. It was added on 2026-10-03 (commit `0bba38693`).

- License: MIT, `Copyright (c) 2026 pakompom and contributors`. The full text and its scope are in
  `decomp/LICENSE`; provenance details are in `decomp/UPSTREAM.md`.
- Local changes add native Windows compilation, the Cossacks program entry, Ghidra export and target analysis.
- No recovered Space Rangers game source or reference database is included.
- `undelphi` (https://github.com/ATRAPSLLC/undelphi, Apache-2.0) is a pinned Cargo dependency. Its code is not
  copied into this repository.

The Cossacks 3 sources that this toolchain recovered (Act 1, `decomp/recovered/`, `decomp/source/`) are this
project's own work.

In the last Act 1 class-metadata routes (`decomp/experiments/class-metadata-witness-201-20261214`, `-202-20261214`,
`cmw-data-layer-wave3-20261215` and `wave4-*-20261215`), private field, type, method and
parameter names without evidence in the original binaries were replaced with neutral names (`FField<n>`,
`TDeclType<n>`, `Member<n>` and similar). Every data layer of these routes still writes the same bytes, and all
route verifiers pass.

## 2. Editor recovery (`recovery-editor/`) and Free Pascal port (`port/`)

Both are built from this project's own recovered sources in `decomp/` and from the original binaries.

- The forms, pictures and other resources under `recovery-editor/resources/` are the original editor's own content
  and belong to its rights holder. They are kept because the byte-exact build needs them; no license is granted for
  them here.
- `recovery-editor/src/stock/Variants/StockVariants.pas` is based on the Delphi run-time library unit `Variants` and
  keeps its Borland copyright header. It is not covered by this project's license.

## 3. Third-party libraries

Vendored third-party code keeps its own license and notices, in its directory or in its file headers. This covers
libraries under `decomp/recovered/` and `recovery-editor/`: FastMM4, FastCode, SynEdit, TntUnicode, JEDI/Clootie
DirectX headers, lNet (modified LGPL with linking exception) and others. Historical GLScene-derived carriers are
recorded in `decomp/UPSTREAM.md`.

Delphi, its libraries and the compiler tools belong to their owners. Compiler binaries, game executables, game
data and reference databases are not stored in Git.
