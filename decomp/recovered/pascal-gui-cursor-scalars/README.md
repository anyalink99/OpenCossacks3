# GUI cursor scalar policies

Three candidate Pascal methods exactly match native entries `005A6B44`, `005A6B60`
and `005A6B80`: 68 indexed bytes, **not installed or credited yet**. They set cursor
coordinates, change its integer index and change its Boolean state flag.
The flag's wider UI meaning is not established by this scalar increment.

`TCursorView` and `TCursorPositionView` are borrowed prefixes, not owning types.
Never allocate, copy or free a native object through these declarations. The
coordinate method requires a valid position object at offset `$44`, writes
Single coordinates at `$1C/$20`, and preserves Delphi's integer conversion.
Index and flag changes call the existing native refresh method `005A6BA0` only
when the value differs. Its compiler anchor is not installed or counted.
No constructors, GUI services, image resources or native refresh implementation
are replaced; those dependencies remain for a later connected recovery step.

## Build and supported edit

Use the configured recovery Python and the shared claim/run workflow:

```powershell
python decomp/experiments/gui-cursor-scalars/verify.py --draft
```

On 13 November 2026 the three strict proofs, 18 negative cases and 102 real-source
fixture calls passed. The complete EXE build failed in the unchanged previous
`pascal-assets-88/MaterialResourceCache88.pas`, line 214: the pinned Delphi compiler
exited with `0xC0000005`. An isolated invocation reproduced the failure without
executing the new methods. No complete baseline or edited EXE passed in this run.
The provisional layer was removed from `project.json`; accepted ledger and root
coverage remain unchanged. Full local proof/MAP/compiler archives remain in
`.local/gui-cursor-scalars/proof-archive`. Failed text-control probes are separate
ignored drafts and also receive no credit.

The prepared `edit_demo.py` demonstration, **not yet validated**, requires the
candidate layer to be installed in an owned development checkout first. It
changes `Value<>CursorIndex` to `Value>=CursorIndex`: smaller indices are ignored,
equal indices refresh again, larger indices update. Its required result is a
byte-exact full baseline and a full edited EXE with one changed branch byte.
The real Delphi source fixture currently passed the baseline policy, including
negative/large indices, integer-to-Single rounding, Boolean transitions, actual
type offsets and preservation of unrelated memory. The refresh callback is
explicitly modeled; the full images and game entry are not executed by this test.
Native cursor lookup/lifetime, user input, refresh/render behavior and valid
resource-index ranges remain unverified. This does not complete GUI recovery.

The integration prerequisite is restoring the unchanged prior asset compiler
path on this host, then running the prepared complete-build/edit check, freezing
proofs, updating the ledger and performing the required publication validation.
No historical certificate is present in this task's new local cache, and a cold
certification was not started. Do not report this pilot as an integrated increment.
