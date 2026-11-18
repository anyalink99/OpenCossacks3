# TNT menu caption synchronization

Three methods contribute 807 unique source bytes, including 27 outside the
historical index. The `TTntMenuItem.Caption` getter synchronizes the wide
caption when the inherited ANSI accelerator moves. The setter preserves that
synchronization and updates the inherited caption through the existing
callback. `SyncHotKeyPosition` makes the wide text follow the ANSI accelerator,
including the Far East form.

The [proof](proof.json) checks the published `WideString` accessors, exact
managed cleanup, the locale import cell, exception class and wide ampersand
literal. The native `WStrInsert` helper retains its runtime implementation.
The complete code and normalized branch trace prove its Delphi argument and
local roles across the two observed spill layouts. Its allocation and copy
calls and the setter's `SysFreeString` import are bound separately. The
retained ANSI callback and RTL helper receive zero source credit.

The menu item owns its caption fields. The result slot and source borrowed
by the routines retain the existing managed-string ownership. Locale startup,
windowing, metadata, and the ANSI comparison outside this layer remain
native dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/unicode-menu-captions-20261118/verify.py
```

The verifier builds the pinned [TNT carrier](../../recovered/pascal-fast-tnt-112)
and retains Pascal, MAP, DLL, compiler log and proof in
`.local/unicode-menu-captions`. For an intentional edit, copy the carrier and
source to an isolated experiment, repoint the layer and refresh its proof
before the full EXE build in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
Use an owned fixture for accelerator movement, caption replacement and
Far East formatting. Source-edit, fixture and engine runtime checks are pending.
