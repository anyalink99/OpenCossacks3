# Variants: DCU slots replaced by Pascal

Nine Delphi 7 `Variants` routines that were linked from Borland's stock DCU
(`pascal-stock-rtl`, zero credit) are now built from the editable
[C3StockVariants.pas](../../recovered/pascal-variant-source-probe-20261121/C3StockVariants.pas):
**261 bytes** of source coverage. [Proof](proof.json) · [Cases](cases.json) · [Retired DCU rows](retired.json)

| Routine | Bytes |
|---|---:|
| `EmptyCompare`, `IntCompare`, `Int64Compare`, `RealCompare`, `DateCompare`, `CurrCompare` | 19, 18, 57, 39, 39, 43 |
| `TCustomVariantType.LeftPromotion`, `OlePromotion`, `RightPromotion` | 19, 8, 19 |

## Rule

This is the first batch through the general retirement rule in
[tools/recovery_dcu_retirement.py](../../../tools/recovery_dcu_retirement.py)
(tests: `tools/test_recovery_dcu_retirement.py`). A stock-DCU row may leave its layer
only when the same manifest appends a new `recovered_pascal` layer installing a
proved body at the identical interval: VA, size, file offset, baseline hash,
routine name and link-proof target. Any other change to an earlier layer is still
rejected by the ordinary prefix check. The reviewed SysUtils transition keeps its
exact pinned behaviour. Preflight and the checkpoint runner both route through it.

## Proof

`verify.py` compiles the carrier afresh and reuses the binding evidence of
[variants-pascal-remainder](../variants-pascal-remainder-20261122/README.md).
Each slot must have a single-chunk index owner equal to the DCU row, an exact
Pascal declaration, a strict operand proof and exact replay to the DCU row's
baseline hash. As a control, the shared declaration checker must refuse
`TCustomVariantType._AddRef` (`Result := -1`), which therefore stays a zero-credit
DCU slot. `VarType` is not retained by the carrier and also stays DCU.

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/variants-dcu-slots-20261122/verify.py
```

Fresh proof, ledger and preflight pass. Whole-EXE checkpoint, edit and runtime
checks are pending; the native discovery catalog is refreshed at integration.
