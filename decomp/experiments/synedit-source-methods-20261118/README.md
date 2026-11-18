# SynEdit text, search and command methods

Forty-six editable methods from the pinned SynEdit 2.0.6 snapshot
contribute 2,968 source bytes outside the historical index. They cover
text buffer updates and streaming, search, highlighting, bookmark and
gutter assignment, editor commands, keyboard and focus events and window
lifecycle callbacks.

The [contract](contract.json) records exact native VMT offsets or signed
DMT selectors for the named editor classes. The [proof](proof.json)
verifies the corresponding compiled class widths, callee and import
bindings, complete CFG and exact replay. The editor owns its text buffer
and local display state. Event data is borrowed during callbacks, and
collections keep their existing ownership of their strings and items.
VCL, Windows and the remaining SynEdit units still supply drawing, message
delivery and the surrounding editing state.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/synedit-source-methods-20261118/verify.py
```

The [SynEdit carrier](../../recovered/pascal-synedit78/SynProbe.dpr)
builds the pinned source. The verifier archives source, DLL, MAP, compiler
log and proof in `.local/synedit-source-methods`. For an intentional
edit, isolate the source and layer, refresh the proof and build the full
EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture
can exercise buffer changes, command callbacks, search and highlighting.
Source-edit, fixture and engine runtime checks are pending for this batch.
