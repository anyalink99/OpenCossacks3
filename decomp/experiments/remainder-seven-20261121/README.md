# Seven Checks on the EXE Remainder

The experiment started from local commit `c0047432`. In this clone, two independent checks yielded 95 newly installed bytes. Both functions passed fresh Delphi recompilation, full CFG verification, source binding, byte-exact replay, and standard preflight. The prior 14,173 ledger entries were preserved. [Verification result](acceptance.json).

| Check | Result on saved inputs |
|---|---|
| First rejected instruction | Across 428 entries at 57 addresses, recorded side, instruction, and neighboring visited instructions. Among 37 addresses with SEH failures, 19 first rejected `pop dword ptr fs:[0]`. Checked three specialized Delphi profiles; two addresses matched graph shape, though full ownership bounds were not confirmed. |
| Pascal lines and finalization | All 154 refusals across 39 addresses belonged to `finalization`. Thirty addresses matched an explicit section statement line. Only `Variants.Finalization` could simultaneously be tied to the matching startup-table slots of both images (body size 120 bytes). Accessing data at `008FFCDC` requires identity proof; full span is not established in the index. [Separate check](lifecycle-results.json). |
| Destructor slot | Filtered out all 20 addresses. In the probe build `TSynEditMarkList` inherits `TObject` (16 bytes); in the EXE it inherits `TList` (32 bytes). Native slot `-4` points to an already-installed body. |
| Linker retention of procedures | Generator builds a DPR from exported typed wrappers. Two fresh builds compared an export-free control against a four-wrapper probe. The detailed MAP gained two `VarIsArray` overloads, private `GetVarDataArrayInfo`, `VarCopyNoInd`, and `VarArrayDimCount`. Both `Increment` versions were already present in the control. |
| Nested function | In `Variants.VarArrayCopyForEach`, both images initialize coordinates with stride 4 and bounds with stride 8. Field addresses, parent-frame passing, callback site, and loop condition identify the target nested `Increment`. A same-named function from another parent also passes byte comparison and is rejected by owner check. Installed 91 bytes at `00419C3C`. [Proof](proof.json). |
| Size and ownership | Across all eight historical addresses, body length differed between images. No overlaps with foreign proven intervals appeared in these eight cases. Saved both bounds, last instruction and return, trailing accessible bytes, and next native boundary. |
| Gap search | Found 8,969 bounded bodies in free gaps, 7,613 with a verified external call or VMT reference, of which 3,507 are under 48 bytes. A fresh probe installed 4 bytes of `AppEvnts.TMultiCaster.BeginDispatch`. `jpeg._fflush` returns a constant in source. For 15 anonymous addresses, 8–47-byte matches were found requiring identity proofs. [Counter proof](../appevnts-dispatch-gap-20261121/proof.json). |

## Reproduction

In a configured clone, `verify.py` and sibling `../appevnts-dispatch-gap-20261121/verify.py` rebuild both proofs in temporary directories. `--install` is for initial layer installation. Inventory checks verify hashes of sources, DLLs, and MAPs across all 39 historical builds; the scanner archive supplies their paths. On another machine, restore archive input paths or mount the corresponding directory.

```text
python screen.py --scan <current-sync-scan.json> --graph <graph.sqlite> --snapshot selection.json --out diagnostics.json
python lifecycle.py --scan <current-sync-scan.json>
```

`selection.json` pins the remote ledger revision and union of reserved intervals at selection time. `screen.py` restores the local ledger and project from the experiment's starting commit and runs with two workers. Full per-address and per-build rows are in [scan diagnostics](diagnostics.json). Counts refer to addresses with established ownership boundaries and this source-module set. Recovery speedup from these changes was not measured.

Both layers are wired into the clone manifest. Testing logic edits requires a standard full-EXE build and separate execution scenarios for multidimensional `Variant` array traversal and nested event dispatch. Source-edit testing, in-game execution, and full checkpoint await a separate run. Data and initialization for the rest of the image remain owned by the mixed build.
