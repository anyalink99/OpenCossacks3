# Code fill between installed routines in rewritten chunks (emitted)

Delphi 7 starts every procedure on a four-byte boundary; after the RET of a routine without a literal pool the
linker writes `90` / `8B C0` / `8D 40 00` up to the next procedure. The accepted alignment installer
(`alignment_fill_install.py`, batches 1-21) emits that rule only in chunk rows that carry a `source_strings`
route. The chunks rewritten by the type-emitter families of 2026-11-30 (compiled_literal_operands_30/,
compiled_typeinfo_tails_30/, ...) carry none, so the fills between routines installed there stayed native
(census: 147 gaps, 281 B, all between two installed bodies).

This family emits the same rule through the accepted type-declaration emitter of
editor-type-declarations-20261126 (as literal-pool-zero-fill-20261130 does for pool tails), which splits the
covering `opaque` read and writes `db` lines into `decomp/recovered/alignment_fill_emitted_31/chunk_<va>.asm`.

## Evidence

* **Rule witness** ([witness.py](witness.py)): a fresh compile with the pinned DCC32 of a fixture program of ten
  routines without literal pools. The detailed MAP gives every routine start; the bytes between each final RET
  and the next routine are the code fill, and all three lengths (1, 2, 3) occur. No game byte is used.
* **Per gap** ([rule.py](rule.py)), from the manifest alone: the gap is 1-3 bytes and ends on a four-byte
  boundary; an installed Pascal routine ends at its start and another starts at its end; the emitted bytes are
  the code fill of that length.
* **Inventory** (`verify.py --inventory`): the preceding range is the installed routine ending at the gap, the
  following range the installed routine at its end, and the gap is owned by this family.

## Selection ([discover.py](discover.py))

Unowned 1-3 byte CODE gaps that meet the rule, lie inside one opaque read of a chunk row **without** a
`source_strings` route (so the family is disjoint from the alignment batches), outside every active claim. Native
bytes are compared afterwards: all 147 gaps match (281 B: 60 x 1 B, 40 x 2 B, 47 x 3 B).

## Checks run on a scratch copy

* `verify.py --install`: pins, witness compile, rule re-derivation, inversion of every selected byte and NASM
  reassembly of each affected chunk through the accepted verifier; then install.
* Guarded inventory with the adapter registered; `verify.py --inventory INV` reports 0 failing.

## Not covered

* Zero fill after code before a declared literal or after a pool inside the same chunks (P->D 161 B,
  D->P 97 B): they need the pool rules (literal-pool-zero-fill-2-20261201 takes the pool tails it can bind).
* Behaviour, the full EXE checkpoint and source-edit builds are pending.
