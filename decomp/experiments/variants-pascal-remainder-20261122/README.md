# Delphi Variants from Pascal

29 bodies from stock Delphi 7 `Variants.pas` yield **11,940 bytes** of source coverage (10,079 in index, 1,861 in case tables and handler tails). `IntOp` (inline asm) is proven byte-for-byte only as a dependency with zero credit. The cycle `AnyOp` → `_VarOp` → `SimpleVarOp` is proven jointly: only the cycle pairs are specified, and each is backed by an exact proof of its body. [Proofs](proof.json) · [Inputs](inputs-sha256.json) · [Targets](cases.json)

| VA | Body | Bytes (in index) | Profile |
|---|---|---:|---|
| `0041FD74` | `_VarNeg` | 749 (581) | dense_case |
| `0041F454` | `NullCompare` | 230 (230) | ordinary |
| `0041DFD0` | `_VarFromInt` | 60 (60) | ordinary |
| `0041DE58` | `_VarToIntf` | 185 (185) | ordinary |
| `0041F608` | `StringCompare` | 105 (91) | frames |
| `0041C178` | `_VarToSingle` | 397 (283) | except |
| `0041B2D0` | `_VarToInt64` | 1088 (881) | except |
| `0041A80C` | `_VarToInteger` | 1097 (899) | except |
| `0041AC5C` | `_VarToShortInt` | 175 (148) | except |
| `0041AD0C` | `_VarToByte` | 166 (139) | except |
| `0041ADB4` | `_VarToSmallInt` | 247 (174) | except |
| `0041AEAC` | `_VarToWord` | 216 (89) | except |
| `0041AF84` | `_VarToLongWord` | 232 (157) | except |
| `0041B8CC` | `_VarToBoolean` | 836 (668) | dense_case |
| `0041ED94` | `NullOp` | 169 (169) | ordinary |
| `0041EE40` | `EmptyOp` | 149 (137) | frames |
| `0041C550` | `_VarToDate` | 846 (678) | dense_case |
| `0041CAB8` | `_VarToCurrency` | 965 (797) | dense_case |
| `0041E8F0` | `AnyOp` | 138 (131) | frames |
| `0041E97C` | `RealOp` | 146 (146) | ordinary |
| `0041EA10` | `DateOp` | 114 (114) | ordinary |
| `0041EB9C` | `Int64Op` | 501 (413) | except |
| `0041EED8` | `CurrOp` | 388 (388) | ordinary |
| `0041E4CC` | `VarStrCat` | 177 (164) | frames |
| `0041A448` | `_VarCast` | 553 (469) | dense_case |
| `0041E580` | `VarOpRare` | 842 (807) | frames |
| `0041F060` | `SimpleVarOp` | 633 (589) | dense_case |
| `0041F2DC` | `_VarOp` | 142 (142) | ordinary |
| `0041F674` | `VarCompareSimple` | 394 (350) | dense_case |

Bodies with exception profiles are installed in separate per-profile layers
(`…-except-<profile>`), as required by the builder's fixed-slot policy.
Profile `d7-except-sparse-case-v6` ([cfg](../../toolchain/c3/d7_except_sparse_cfg.py),
[link](../../toolchain/c3/d7_except_sparse_link.py), [install](../../toolchain/c3/d7_except_sparse_install.py),
tests `tools/test_d7_except_sparse.py`) is a copy of frozen v2 with two
extensions: two-level sparse `case` (byte selector table and
address table, every entry verified) and direct recursive calls to its own
entry as a fresh activation. Builder `fixed-map-bindings-127/mixed.py` adds
this profile on top of the existing chain; all other entries are delegated unchanged.
A full local tree build matched the reference EXE byte-for-byte.

## Source and API

The source is the already installed [C3StockVariants.pas](../../recovered/pascal-variant-source-probe-20261121/C3StockVariants.pas):
pinned Delphi 7 `Variants.pas` with only the unit name changed. The layer uses the same
`VariantOperationProbe.dpr` carrier as [stock-variant-operators](../stock-variant-operators-20261121/README.md);
the DPR already retains `_VarNeg` and `_VarFromInt`, and `NullCompare` is linked into the DLL via `VarCompareValue`.
All three use the register ABI. `_VarNeg` mutates the passed Variant in place and delegates string, OLE, and
custom types to already proven handlers; `_VarFromInt` writes an integer into the caller's
`TVarData` using the type from `CRangeToType`; `NullCompare` returns the comparison result
according to the global `NullEqualityRule`/`NullMagnitudeRule` rules. Ownership of Variants,
strings, and interfaces remains with the caller and the Variant runtime.

## Proof

`verify.py` recompiles the carrier, locates each body via MAP and source lines,
checks ownership of all index fragments, verifies no overlaps with installed layers or
the ledger, checks the full CFG, and runs strict replay. For `_VarNeg`, the existing dense-`case`
linker is used: table, guard, entries, and relocations are verified in both images.

Bindings:

- existing anchors from [stock-variant-operators](../stock-variant-operators-20261121/verify.py)
  (`setup`), including OleAut32 `VarNeg` and accepted `Negate*`;
- `System.@HandleFinally` ↔ `0x404D1C` from the finally-handler catalog;
- typed Variants data (`CBooleanToRelationship`, `CRangeToType`, Null rules):
  the `NullAsStringValue` operand in original finalization `0x420A04` with matching
  masked code shape, followed by byte-exact equality of the first 420 bytes of the unit's
  initialized DATA block with identical relocation positions. Binding is granted only to symbols
  within the compared prefix; data receives no source credit.
- `VarCastError` (two overloads) ↔ accepted body `0x4192B4` from `fast-script-98af`: the overload is selected
  by matching its masked body against the accepted native body.
- `IInterface` GUID for `_VarToIntf`: 16 identical relocation-free bytes at the next aligned
  address after the body in both images; receives no source credit.

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/variants-pascal-remainder-20261122/verify.py
```

## Deferred

Exploratory probes of the same carrier (script not saved) revealed the following blockers:

- `NullOp` → `_VarToBoolean`, `SimpleVarOp` → `NullOp`, `_VarOp` → `SimpleVarOp`, `_VarAdd/_VarSub/_VarMul/_VarRDiv` → `_VarOp`:
  chain closes once `_VarToBoolean` is proven (multiple fragments, finally).
- `_VarToLStr`, `_VarToWStr`, `VarCompareRare`, `VarCompareAny`, `VarTo{L,W}StrCustom`: different source version.
- `VarCompareSimple` (dense-case): `_VarToInteger` is now proven — candidate for the next batch.
- `StringCompare`, `FindCustomVariantType`: the finally frame is registered via `xor edx,edx` rather than
  `xor eax,eax`; existing finally profiles reject it.
- `_VarToLStr`, `_VarToWStr`: the native body reserves a different number of local strings than D7 `Variants.pas`
  (different source version), so this is not merely a profile gap.
- `VarArrayCopyForEach`, `FindVarData`: fresh and original body lengths differ.
- `VarInvalidNullOp` is claimed by another contributor.

## Stages

Fresh MAP/CFG/ABI/replay proofs, ownership, ledger, and preflight checks are complete.
**Full EXE checkpoint, trial edit, and in-game execution remain pending.** Catalog
`native_index_v2.json` is updated on integration. For an intentional edit, modify a body in
`C3StockVariants.pas`, preserve ABI and size, rebuild per the
[build guide](../../recovered/README.md), and test negation, Null comparison, and
integer packing in an isolated scenario.
