# Delphi ActnList unit registration

The ActnList initializer at `0x470ABC` contributes 42 unique source bytes
outside the historical index. Its Pascal statements register
`TCustomActionList` and `TContainedAction` in that order for `TControl`.
The call target is the installed `Classes.GroupDescendentsWith`.

The [proof](proof.json) follows the native startup root to
`PackageInfoTable` and verifies the two entries at row 78. The rebuilt
Delphi carrier independently places the matching initializer and
finalizer at row 51. The four-byte counter lives in private zero-filled
BSS and has two relocated references, one in each entry. The initializer
passes full CFG and relocation replay. The paired finalization envelope
also replays byte-for-byte and remains retained compiler glue with zero
source credit. The startup tables and BSS allocation retain their native
ownership.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/actnlist-unit-registration-20261118/verify.py
```

The verifier rebuilds the pinned
[ActnList carrier](../../recovered/pascal-fast-vcl-117/RTLProbe117.dpr)
and archives source, DLL, MAP, compiler log and proof in
`.local/actnlist-unit-registration`. For an intentional edit, isolate
the affected source and layer, refresh the table and registration proof,
then build the full EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md).
An owned startup fixture can verify grouping order and repeated init/fini
transitions. Source-edit, fixture and engine runtime checks are pending.
