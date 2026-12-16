# SynEdit Line Rendering and Highlighter Settings

Recovered twelve original bodies from `SynLocaleProbe`. The main gain comes
from `PaintTextLines`, nested `PaintLines`, and `AddHighlightToken`.
Paired VMTs and parent procedure calls confirm ownership spans for
public handlers and nested subroutines. The proof preserves the full CFG,
including string management and `TokenAccu` cleanup.
Verified the 28-byte `TokenAccu`, managed string type at offset 12,
tab and line-end glyphs, empty style set, and local calls.

Alongside rendering, wired gutter mark lookup, event-driven region
invalidation, and reading/writing highlighter settings. For registry
access, `TRegistry.Create` ABI and the full property key set are preserved.
Remaining initialization regions and managed data use their respective
native addresses from `proof.json`.

```powershell
python decomp/experiments/delphi-synedit-render-and-registry-20261121/verify.py
```

Editable sources live in `decomp/recovered/pascal-synedit79/upstream`.
After editing, update proofs and run build and window testing per
[CONTRIBUTING](../../../CONTRIBUTING.md). Source-edit demonstration and
runtime rendering/registry testing have not yet been performed.
