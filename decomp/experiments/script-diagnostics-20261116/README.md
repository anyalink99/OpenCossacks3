# Script diagnostics recovery, 16 November 2026

Read the [module/API guide](../../recovered/pascal-script-diagnostics/README.md)
and the prior [script-engine research](../script-engine-20261025/README.md).

26 installed full Pascal bodies: **1,581 indexed bytes +88 outside-index bytes**.
The two outside-index entries are source attachment `0051F804` (36 bytes) and
base-symbol address assignment `0051FB6C` (37 bytes), independently owned by
native VMT slots. Linker `0052E7BC` has 15 additional finally/epilogue bytes.
No denominator change, partial body, alias, DCU, ASM or compiler anchor is counted.

Files:

- `proof.json`: fresh Pascal/MAP/native CFG, full byte replay, layout/native
  boundary and targeted corruption-refusal results.
- `inputs-sha256.json`: pinned source, compiler-checker dependencies, native
  metadata/identity evidence and reference RTL inputs.
- `contracts.json`: independently researched boundary roles, exact native call
  witnesses and named RTL/regex identities. Named identity validation rejected
  a preliminary `DynArrayLength` hypothesis: the real call is `DynArrayHigh`.
- `mechanism.json`: pinned disassembly for the unrecovered emitter/callback,
  relocation, source-marker and buffer-owner mechanisms. Research earns no credit.
- `deferred.json`: five rejected source candidates. Emitter local frame allocation
  and callback parameter homes did not match; no checker was relaxed. Preliminary
  drafts and carrier/MAP/log archives are retained in ignored `.local/script-diagnostics`.

The forward mapping is now explicit in recovered source:
`RecordSymbol(current code offset, symbol)` → native relocation adds the final
buffer base → recovered `AssignAddress` stores the symbol address. Separately,
debug hooks carry block/frame/line/column; source loading retains file markers.
No general inverse `PC → function → original file/line`, native stack walker,
or completed diagnostics feature is asserted.

Run `verify.py` through the recovery guard. `--draft --install` is a development
operation; `--freeze` writes new immutable proof files once. Default verification
compares freshly compiled evidence with the frozen report and installed manifest.
The complete EXE is checked for the final aggregate through canonical cache95,
using the existing `network-sockets-20261115/checkpoint.py` adapter to archive
the three generated JPEG sidecars. The local RTL integration repair is separately
verified in `script-diagnostics-integration-20261116`; original proofs stay frozen.
All validation is static; no generated DLL, game or runtime fixture is launched.
