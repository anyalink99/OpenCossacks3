# Literal pools from a fresh compile of the installed reader layers (address reads)

Delphi 7 places the read-only literals of a routine right after its code: AnsiString and WideString objects,
PChar texts, GUIDs, set and record constants, followed by zero bytes up to the next procedure. Installed bodies
read many of them **by address** (`mov eax, offset L`, `push offset L`, `mov ecx, offset L`). Those link-proof
patches carry no access width, so [compiled-literal-operands-20261130](../compiled-literal-operands-20261130/README.md)
left them out ("reads by bodies accepted before the probe wrote binding lists"). This family owns them by the
extent the reader's own round compile lays out, with no re-probe and no new prover rule.

* **Reads** ([discover.py](discover.py) `address_reads`): a pinned, non-relative link_proof patch of an installed
  body of a compilable layer (compiled-typeinfo-tails-20261130's `plan.layers`) without an access width, whose
  native target lies in CODE. Left out: TypeInfo self cells and VMT cells (references, owned by the type
  families), installed body entries, and targets of call/jmp.
* **Pieces**: every maximal unowned run inside one opaque read that holds read targets is cut at the targets:
  `[run start, t1)`, `[t1, t2)` ... `[tk, run end)`. The first piece (the fill between the routine and its pool)
  belongs to the read of t1, every other piece to the read of its own start.
* **Value**: the piece's bytes in a fresh DCC32 compile of the reading layer at the same distance from the
  compiled target as the native piece from the native target. A piece is selected only when the compiled bytes
  equal the native bytes; a piece opening with `push ebp; mov ebp, esp` (a nested routine taken by address) is
  never selected.
* **Emission**: the accepted type emitter of editor-type-declarations-20261126 (chunk rewrite
  `compiled_literal_pools_31/`), exactly as compiled-literal-operands-20261130 (same row format, physical.py and
  verify.py with the anchor check below).

No value is taken from the native image. The native bytes are only compared.

## What this batch owns (base 88a49837a, inventory `.local/coverage30p13/physical`)

**167 pieces, 3,261 B, read by 44 layers.** By content: PChar texts (`'kernel32.dll'`, window class names of
`CreateParams`), WideString objects of the Tnt controls, GUID constants, set constants (`IdentChars`),
AnsiString objects read by address, the fill in front of each pool and the zero tail behind it.

## Checks (verify.py)

1. Pins (inputs-sha256.json): this family's inputs, compiled-typeinfo-tails-20261130's plan.py and describe.py,
   the accepted producer/adapter/verifier, the carrier compilers, DCC32, every library DCU, NASM.
2. Anchor: every row is anchored by a pinned width-less patch (compiled target, native target, function) of its
   layer whose native target lies in the piece or at its end, at the same distance in both images
   (`native target - piece start == compiled target - compiled piece start`).
3. Fresh compile witness: every layer of layers.json must be installed with identical settings; each layer is
   compiled afresh and the compiled bytes of each piece must be the row's value.
4. Every value equals the native bytes. The accepted editor-type-declarations verifier inverts every selected
   byte, reassembles each affected chunk with NASM and requires the native chunk; `--install` writes the chunks,
   the manifest rows and proof.json.

## Not covered (stay native)

* 17 pieces, 2,620 B, that the compile does not reproduce byte for byte. They are pointer tables: count dword
  plus pairs of pointers into DATA (resourcestring records `0x8Fxxxx`, ident-map entries) in the RTL/VCL
  `Initialization` bodies (0x412CB9, 0x412DA8, 0x440F9C, 0x445DE8, 0x448F6E, 0x485FE4, 0x5B136E, 0x8DFD41) and
  two address-taken nested routines (0x825E34, 0x8C732E). The compiled pointers name the compiled DATA layout;
  binding them needs DATA placements of the pointed records (DATAR/META scope), not a literal rule.
* Literals of readers that are not installed, or whose layer is not compilable by the plan (0x405257, 0x4C457C).
* Source-edit and runtime stages are pending. An edited literal changes the compiled value, and verify.py refuses
  it until discover.py regenerates the selection.
