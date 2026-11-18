# TNT Unicode collections and control events

Twenty-six editable TNT methods contribute 1,612 unique source bytes,
including 1,447 outside the historical index. They cover ANSI adapters
for wide string collections, Unicode sorting and update notifications,
control action changes, key events, hint activation and tab docking.

The [contract](contract.json) names each VMT offset or signed DMT
selector. The [proof](proof.json) checks the native and rebuilt class
layouts, dependencies, complete control flow and exact replay. The
Unicode collections retain ownership of their managed strings. The
adapters borrow the list and use caller-supplied streams. The controls
continue to use the existing ANSI bridge, native startup and VCL windowing.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/tnt-wide-controls-and-classes-20261118/verify.py
```

The [TNT carrier](../../recovered/pascal-fast-tnt-112/TntProbe112.dpr)
builds the pinned source. The verifier archives source, DLL, MAP,
compiler log and proof in `.local/tnt-wide-controls-and-classes`.
For an intentional edit, isolate the source and layer, refresh the
affected proof and build the full EXE through
[CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture can
exercise Unicode sorting, adapter streaming and caption or hint updates.
Source-edit, fixture and engine runtime checks are pending.
