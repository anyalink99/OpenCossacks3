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
project's own work. At 99.966% of `cossacks.exe` they predate the publication described in section 2, which
happened on 2026-12-10.

In the last Act 1 class-metadata routes (`decomp/experiments/class-metadata-witness-201-20261214`, `-202-20261214`,
`cmw-data-layer-wave3-20261215` and `wave4-*-20261215`), possibly disputed identifiers (private field, type, method
and parameter names without evidence in the original binaries) were replaced with neutral names (`FField<n>`,
`TDeclType<n>`, `Member<n>` and similar). Every data layer of these routes still writes the same bytes, and all
route verifiers pass.

## 2. Former engine source tree `src/` (Act 2: Win32/Win64 and FPC port, removed)

The Pascal source tree in `src/game` and `src/framework`, and `src/engine.res`, came from
**pakompom/Cossacks3_decomp** (https://github.com/pakompom/Cossacks3_decomp). Its `source/` tree was published in
commit `6588f90` on 2026-12-10.

- The tree was added to this repository on 2026-12-15 in commit `63f2cf567`, "Act 2: Standalone Win32 + Native
  64-bit Win64 Cossacks 3 engine (cossacks64.exe)". The attribution was missing until now.
- Measured against that commit: 222 of their 382 source files are identical, apart from whitespace and line
  endings. Another 94 are at least 90% the same.
- **Licensing:** pakompom/Cossacks3_decomp applies the MIT license only to its tooling, tests, documentation and
  root files. Its `NOTICE.md` states that recovered source and resources in `source/` and `companions/` "retain
  their respective rights". That project therefore grants no license for these sources, and none is granted for
  them here.
- **Derived material in this repository:**
  - everything else built on this tree: the Act 2 modules (`src/engine_ext`, `src/compat`, `src/engine.dpr`,
    `src/vendor`, `src/resources`), the Win32/Win64 build, run, test and release tools, launch scripts, installer,
    `oc3_mods`, the release CI and the port documentation;
  - outside this branch: editor-recovery units copied from `src/game` into `recovery-editor/src/` (about 76 units,
    for example the `X*` units) on the local editor-recovery branch, together with their pinned copies and the
    receipts that list them.
- **Removed:** the material in this tree was deleted in the commit that adds this line; the editor-recovery
  units on the other branch are being replaced separately. Repository
  history up to that commit still contains it, and this section stays as the record of its origin.
  A new engine will be built only from this project's own Act 1 sources in `decomp/`, without reference to
  pakompom/Cossacks3_decomp.

## 3. Third-party libraries

Vendored third-party code keeps its own license and notices, in its directory or in its file headers. This covers
libraries under `decomp/recovered/`: FastMM4, FastCode, SynEdit, TntUnicode, JEDI/Clootie
DirectX headers, lNet (modified LGPL with linking exception) and others. Historical GLScene-derived carriers are
recorded in `decomp/UPSTREAM.md`.

Delphi, its libraries and the compiler tools belong to their owners. Compiler binaries, game executables, game
data and reference databases are not stored in Git.
