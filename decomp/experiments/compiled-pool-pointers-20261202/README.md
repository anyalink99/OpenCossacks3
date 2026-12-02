# Literal-pool pointer tables from a fresh compile, translated by proved bindings (compiled-pool-pointers-v1)

[compiled-literal-pools-20261201](../compiled-literal-pools-20261201/README.md) and its batch 2 own the pool pieces
that a fresh compile of the reading layer reproduces byte for byte. They left out the pointer tables: mostly the
`_InitResStrings` tables of the RTL/VCL/Indy `Initialization` bodies (System.pas: `cnt` dword, then pairs of the
address of a string variable inside an initialized typed constant and the address of the resourcestring), a
table of resourcestring descriptor addresses in a VCL `Initialization` pool, and a few small template-body tables.
The fresh compile reproduces every non-pointer byte; each pointer names the compiled image's own layout.

This family owns such a piece without reading any value from the native image except for comparison:

* **Piece**: the literal-pools piece of a width-less address read of an installed body (same discovery as
  compiled-literal-pools, compiled at the link-proof distance), restricted to pieces that hold a relocated dword.
  The relocated cells of the two images must coincide; every other byte must equal the compiled byte (a differing
  lead-in of fill bytes in front of the first cell stays native; any other difference refuses the piece).
* **Value**: the compiled bytes with each pointer cell replaced by the native target of its **binding**. A cell
  without a binding (and a cell that crosses the piece boundary) stays native and the piece is cut around it.
* **Bindings** (compiled target C -> native target T), each an already proved correspondence:

  | rule | proof |
  | --- | --- |
  | `patch` | (C, T) is a pinned link_proof patch or an installed body entry of the reading layer (plan.address_map of compiled-typeinfo-tails-20261130; an address bound twice is dropped). |
  | `object` | T lies in an owned typed constant `Unit.Name` (source_owned_data row of an accepted family: symbol, va, size, evidence proof); the fresh compile's detailed MAP has the public `Name` in module `Unit` at Cs, the object fits before the next public, both objects have the same relocation layout and the same bytes outside it, and C - Cs == T - Ts. |
  | `object_patch` | as `object` when the owner's symbol is not a MAP public (SysUtils.DefCalendarNames = the four calendar arrays): the compiled object is placed by the unique patch/entry anchor of the reading layer inside the native object. |
  | `resstring` | B6 resourcestring content binding: C and T are TResStringRec descriptors (relocated pointer to the image's module cell + string identifier); their RT_STRING texts are equal and unique among the descriptors of each image; T is owned as `Resource N module` (linked-resource-descriptors-20261128). |
  | `resstring_cell` | the import cell of a `resstring` pair: C is the only relocated DATA cell of the compile outside every MAP module segment holding the compiled descriptor, T is the only relocated native DATA cell outside owned typed constants holding the native descriptor, and T is owned as `Resource N import_cell` or `InitializedGlobals4.G<VA>` (B6, initialized-globals-4-20261201). |

  No binding is guessed from the pointer value: every rule needs an accepted owner of T or a pinned patch.
* **Ownership record**: every ownership query of the bindings (native address -> owner or none) is stored in
  bindings.json (`owners`) with the evidence proofs (`evidence`, pinned in inputs-sha256.json). verify.py replays
  the bindings from that record; with `--inventory` (required for `--install`) every recorded owner must equal the
  owner in a fresh guarded inventory of the base.
* **Emission**: the accepted editor-type-declarations-20261126 emitter (chunk rewrite `compiled_pool_pointers_32/`),
  exactly as compiled-literal-pools (same row format, physical.py and verify.py structure).

## Checks (verify.py)

1. Pins: this family's inputs, the literal-pools discover.py machinery, plan.py/describe.py/layout.py, the accepted
   emitter, carrier compilers, DCC32, every library DCU, NASM, the route-producer inputs and every owner evidence.
2. Every row lies in its piece and is anchored by an installed width-less read at the same distance in both images;
   no row overlaps a mixed-build route producer (EPSILON2, ComCtrls.DownMessage).
3. Each layer is compiled afresh in its pinned layout (layout.py identity) with its detailed MAP. In each row the
   relocated cells coincide, every cell is bound, and `discover.bind` re-derives the rule and evidence of every
   cell from the fresh compile, its MAP, the descriptors of both images and the recorded owners.
4. The translated value equals selection.json and the native bytes; the accepted verifier inverts every selected
   byte, reassembles the affected chunks with NASM and requires the native chunks; `--install` writes the chunks,
   manifest rows and proof.json.

## Not covered (stay native)

Cells whose target is not owned (resourcestring import cells of Indy/Graphics/Controls not yet owned, the
`HintWindowClass` typed constant, template-body targets), descriptor pairs with a non-unique text, pieces whose
compile differs outside pointer cells (readers of rounds 339-345 whose pools are code or not yet taken by the
literal-pools families), and pieces that cross the compiled image. Source-edit and runtime stages are pending: an
edited table changes the compiled value, and verify.py refuses it until discover.py regenerates the selection.

## Re-derivation on the route-16 tree (2026-12-02)

Route 16's data check (`verify.py --inventory` on the HEAD inventory) refused the record installed at d82586978:
initialized-globals-6-20261202 (installed later) owns six Indy resourcestring import cells that bindings.json had
recorded as unowned (0x8FBD50, 0x8FBF00, 0x8FC168, 0x8FC2D4, 0x8FC4A0, 0x8FCA58, now `InitializedGlobals6.G<VA>`).
The rules are unchanged: discover.py was rerun on this family's own manifest view of route 16 (newer overlays peeled,
two later source revisions undone, as check_data assigns it) with route 16's HEAD inventory in which only this
family's 1,472 B were marked free again; `discover.py --check` reproduced it, pins were regenerated and the family was
reinstalled in place under its claim (`verify.py --install`, only `chunk_005b1012.asm` and its manifest row change;
chunk_00891032 stays rewritten by class-metadata-witness-7 over this family's unchanged row). The nine refused
cells of the Indy `_InitResStrings` piece 005B136E now bind as `resstring_cell`: 37 rows / 1,472 B ->
**29 rows / 1,508 B** (+36 B; resstring_cell 348 -> 384 B, refused 240 -> 204 B). initialized-globals-6's proof.json
is now an owner evidence (pinned).
