# AnsiString literals from a fresh compile of the installed reader layers (owner decision 2026-11-30)

Installed Pascal bodies take the address of AnsiString literals that Delphi 7 places in CODE next to the
routine, for example `mov eax, offset '...'` before `LStrAsg`/`LStrCmp`. A literal is stored as refcount -1,
length, characters and a NUL. The reader body is installed, but the literal bytes still came from the native
image: they make up most of the remaining `delphi_string_candidates`.

This family is the string counterpart of DATA6's compiled-literal-operands-20261130. It takes each literal's
bytes from **a fresh DCC32 compile of the reader's layer**. The code is that family's code; only the pairing
differs, in `discover.literal_reads`.

* **Pairing** ([discover.py](discover.py)): a pinned, non-relative link_proof patch of an installed body with no
  access width. Those operands belong to the wave-6 family. The native target T must be the first character of an
  AnsiString literal in CODE: `FF FF FF FF`, length n > 0, n bytes, NUL. The literal object is the n + 9 bytes from
  T-8 in the native image, paired with the n + 9 bytes from compiled target - 8 in the layer's DLL.
* **Value**: the compiled bytes: header, length, characters, NUL. Every layer is compiled with its own settings
  and profile by the accepted carrier compiler, through compiled-typeinfo-tails-20261130's pinned plan. The
  compiled object must equal the native one byte for byte, so the compile also fixes the length (the width).
* **Selection**: the same conditions as the wave-6 family:
  * the bytes are unowned in the inventory;
  * they lie inside one opaque read and outside every excluded reservation;
  * they equal the compiled value;
  * the first read in layer order wins.

  0 B differ.
* **Emission**: the accepted type emitter of editor-type-declarations-20261126 (chunk rewrite
  `compiled_string_literals_30/`), as in the wave-6 families.

## What this batch owns (scratch base d80890d93, after DATA6's three families and initialized-globals-2)

**105 literals, 1,598 B, from 24 installed layers.** Their sizes run from 10 B (one character) to 44 B. Examples
are `'..'`, `'\'`, `'e'`, CR LF, format strings and file names. The template-body layers read them; they are
listed in layers.json. Every byte is in a `delphi_string_candidates` range of the base inventory.

## Checks (verify.py, unchanged from the wave-6 family)

1. Pins (`inputs-sha256.json`). They cover:
   * this family's inputs, and compiled-typeinfo-tails-20261130's plan.py and describe.py;
   * the accepted producer/adapter/verifier of editor-type-declarations-20261126;
   * the carrier compilers, DCC32, every library DCU and NASM.
2. Each row's patch (function, compiled object start, native object start, width) must still be a pinned patch of
   an installed layer with identical settings. Every layer is compiled afresh, and the n + 9 bytes at the
   compiled object start must be the row's value.
3. Native values. Then the accepted verifier inverts every selected byte, reassembles each affected chunk with
   NASM and requires the native chunk. `--install` writes the chunks, the manifest rows and proof.json.

## Evidence (`.local/wave7/DATA8/evidence/`)

* `strings-discover.log`, `strings-discover-check.log`: the selection, and `--check` reproducing it;
* `install-STR.log`, `recheck-STR.log`: the install, and `verify.py` passing again after it;
* `inventory-STR.log`: guarded inventory, +1,598 B of `source_owned_data`;
* `tests-str.txt`: negative tests. Each tampered input is refused:
  * a changed literal value (refused by the pins);
  * the same change re-pinned (refused by the fresh compile);
  * a changed width.

## Not covered

* Literals read only by native code, or only through DATA cells. Typed constants `AnsiString = '...'` in DATA
  point at literals inside CODE replay chunks; see initialized-globals-2-20261130, owner question 2.
* Literals whose reader patch was written before the probe recorded compiled targets, and literals of PChar
  constants (no AnsiString header).
* Source-edit and runtime stages are pending. An edited literal changes the compiled value and its length.
  verify.py refuses it until discover.py regenerates the selection; a longer literal also needs room in
  the native layout.
