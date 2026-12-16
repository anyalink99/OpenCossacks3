# Dialog Constructor, SynEdit Caret, and Single IsNan

Installed `Dialogs.TMessageForm.CreateNew`, `SynEdit.TCustomSynEdit.SetCaretXYEx`,
`SynEdit.TCustomSynEdit.InvalidateRect`, and `Math.IsNan(const AValue: Single)`.
These are four full Pascal bodies totaling 768 bytes from three Delphi 7 harnesses.

For dialog creation, expanded local stack, allocation flag, and
Delphi handler restoration are verified. SynEdit methods are bound via VMT.
Caret movement preserves both `finally` blocks, standard paint-lock release,
and coordinate ABI. The `Single` predicate takes four bytes and
tests the mantissa mask as a numeric literal without relocation.

```powershell
python decomp/experiments/delphi-construction-caret-and-float-20261121/verify.py
```

Sources reside in `decomp/recovered/pascal-vcl-142`,
`decomp/recovered/pascal-synedit79/upstream`, and
`decomp/recovered/pascal-delphi-wide-and-math`. Edit, build, and
window-testing procedures are documented in [CONTRIBUTING](../../../CONTRIBUTING.md).
Full-build editing and in-game behavior have not yet been tested.
