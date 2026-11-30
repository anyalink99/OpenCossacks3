# Literal-pool tail fill (owner decision 2026-11-30)

Delphi 7 emits a routine, then the read-only literals that routine reads (its literal pool), then
zero bytes up to the next four-byte procedure start. Between code and a procedure the fill is
`90` / `8B C0` / `8D 40 00`; after a pool it is zero. The accepted alignment installer chooses the
fill from the following item only and refuses zero before code. This family adds the rule for the
pool tail. It emits **1,770 gaps, 3,837 bytes** after the pools of 1,770 installed routines,
in 74 chunks.

## Evidence

* **Rule witness** ([witness.py](witness.py)). A fresh compile with the pinned DCC32 builds a fixture
  program whose routines each read one AnsiString of length 4-7. The detailed MAP gives every
  routine start. The literal object sits at the next four-byte boundary after the code, and zero
  bytes follow it up to the next routine: 3, 2, 1 and 0 bytes. Routines without a pool end with
  the code fill. No game byte is used.
* **Per gap** ([rule.py](rule.py)). These checks use only the manifest:
  * The gap is 1-3 bytes and ends on a four-byte boundary.
  * An installed Pascal routine starts at its end.
  * The installed routine immediately before the gap has a link-proof patch. Its native target
    lies in the declared literal that ends at the gap.
  * That target is at the same distance from the routine start as in the round DLL
    (`native_target - va == compiled_target - compiled_va`). The round compile therefore laid out
    the same pool after the same body.
  * The emitted bytes are `bytes(size)`, taken from the rule.
* **Inventory** (`verify.py --inventory`). The preceding range is one source-owned item that ends
  at the gap. The following range is the installed routine. Each gap is owned by this family.

The selection ([discover.py](discover.py)) takes every unowned gap that meets these conditions and
lies inside one opaque read, outside every active claim ([excluded-reservations.json](excluded-reservations.json)).
The native bytes are compared afterwards, and all 1,770 gaps match.

## Emission

This family reuses the SHA-pinned emitter of editor-type-declarations-20261126, as
class-metadata-witness-20261130 does. The emitter splits each covering `opaque` read and writes
`db 0x00, ...` lines into `decomp/recovered/literal_pool_fill_30/chunk_<va>.asm`. The mixed build
assembles those chunks. Other rows of the same chunk (literals, alignment rows, strings) stay
inside the remaining opaque reads, and the alignment installer is unchanged.

## Checks run on a scratch copy

* `verify.py --install` inverts every selected byte in opaque.bin, reassembles the 74 chunks with
  the pinned NASM and requires the native chunk bytes. It then installs, and
  `project_manifest.py check` passes.
* The guarded inventory (`source-revision-views-20261130/inventory.py`) passes with the adapter
  registered and yields 3,837 B with this proof as evidence. `verify.py --inventory` reports
  0 failing.
* Negative tests refuse each of these changes:
  * reader swapped
  * patch offset changed
  * literal start moved onto the gap
  * gap shifted or widened
  * following routine removed
  * pinned rule.py changed
  * installed chunk edited
  * native gap byte poisoned
* Edit test: the first gap is emitted as `CC CC CC` through the same emitter. The reassembled chunk
  differs from native at exactly those three bytes.

## Not covered

* 366 B of the census class follow other items: typed constants, items read by a non-adjacent
  routine, or items not owned yet.
* Behaviour, the full EXE checkpoint and source-edit builds are pending.
