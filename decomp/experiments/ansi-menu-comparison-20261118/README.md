# Delphi ANSI menu caption comparison

`Menus.AnsiSameCaption` and `TMenuActionLink.IsCaptionLinked` contribute
158 unique source bytes, including 15 outside the historical index.
They compare captions under the existing accelerator and locale rules,
then use the result to decide whether the linked action owns the caption.

The [proof](proof.json) verifies the action-link VMT entry, caller-owned
string temporaries, complete finally cleanup and exact replay. The
retained `StripHotkey` callable takes its ANSI input in EAX and its
result slot in EDX. Its 54 normalized instructions cover the complete
control flow of both implementations with independently bound locale data and RTL calls.
The native and rebuilt register allocations differ by one save/restore
pair and the placement of the current byte and index. That routine
retains its native implementation and receives zero source credit.
The RTL owns the locale state and the menu item owns its caption.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/ansi-menu-comparison-20261118/verify.py
```

The [caption carrier](../../recovered/pascal-ansi-menu-comparison/MenuCaptionProbe.dpr)
builds the pinned Menus unit. The verifier archives source, DLL, MAP,
compiler log and proof in `.local/ansi-menu-comparison`. For an intentional
edit, isolate the source and layer, refresh the proof, and follow
[CONTRIBUTING.md](../../../CONTRIBUTING.md) to build the full EXE.
An owned fixture can exercise escaped ampersands, an independently
overridden caption and Far East accelerator forms. Source-edit, fixture
and engine runtime checks are pending.
