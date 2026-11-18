# Delphi Win32 value and geometry helpers

Five editable methods in Windows and Types contribute 108 unique
indexed source bytes. They pack two words into a long integer,
convert between `TPoint` and `TSmallPoint`, and construct
`TRect` values from edges or dimensions.

The [contract](contract.json) records the independently named native
entries. The [proof](proof.json) checks both complete CFGs, the
Delphi register and record result ABI and exact replay. The helpers
operate on values or caller-provided result slots. Windows and Types
continue to supply the record definitions used across the application.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/win32-value-helpers-20261118/verify.py
```

[Win32ValueProbe](../../recovered/pascal-win32-value-helpers/Win32ValueProbe.dpr)
builds the pinned Windows and Types units. The verifier archives source,
MAP, DLL, compiler log and proof in `.local/win32-value-helpers`.
For an intentional edit, isolate the carrier and layer, refresh the
proof and build the full EXE through
[CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture can check
negative coordinates and edge values. Source-edit, fixture and engine
runtime checks are pending.
