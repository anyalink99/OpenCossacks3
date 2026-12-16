# SynEdit Constructor and Input

Installed `TCustomSynEdit.Create`, `WMMouseWheel`, and two `TSynEditKeyStroke`
key-binding methods. The `SynLocaleProbe` harness builds from pinned editable
SynEdit sources.

The constructor preserves creation of line lists, edit history and marks,
timer, font, and rendering components. For event handlers, verified constructor
VMT and writing code pointer plus `Self` into the corresponding event field
pair. VMT types and local constants are checked separately.
Key setters are matched against every previously accepted helper and the
resource-error ABI. For wheel scrolling, confirmed `Controls.Mouse` storage
populated by `Controls.InitControls`.

```powershell
python decomp/experiments/delphi-synedit-construction-and-input-20261121/verify.py
```

Sources live in `decomp/recovered/pascal-synedit79/upstream`. After
editing, update proofs and follow the build and window testing procedure in
[CONTRIBUTING](../../../CONTRIBUTING.md). Actual source editing with full
build and in-game verification remain pending.
