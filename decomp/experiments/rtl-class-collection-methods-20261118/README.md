# Delphi RTL collection and streaming methods

Fourteen editable Classes methods contribute 789 unique source bytes,
including 777 outside the historical index. They cover string insertion,
sorting, updates and stream output, collection membership, persistent
name paths and `TComponent.UpdateAction`.

The [contract](contract.json) records the native VMT entries and signed
DMT selectors, with named external bindings. The [proof](proof.json)
checks both dispatch layouts, complete control flow and exact replay.
The string list owns its storage and managed strings. Streams and action
arguments are borrowed for the call, and collection membership keeps
the existing RTL ownership rules. The runtime still supplies the object
registry, allocation and underlying stream operations.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/rtl-class-collection-methods-20261118/verify.py
```

The [RTL carrier](../../recovered/pascal-fast-rtl-123/RTLProbe123.dpr)
builds the pinned Delphi source. The verifier archives source, DLL,
MAP, compiler log and proof in `.local/rtl-class-collection-methods`.
For an intentional edit, isolate the source and layer, refresh the
proof and follow [CONTRIBUTING.md](../../../CONTRIBUTING.md) for the
full EXE. An owned fixture can exercise persistent paths, string list
sorting, stream output and action updates. Source-edit, fixture and
engine runtime checks are pending.
