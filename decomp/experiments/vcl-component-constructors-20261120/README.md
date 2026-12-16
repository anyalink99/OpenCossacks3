# VCL Graphics, Grid, and Component Constructors

Five Delphi 7 constructors totaling 451 unique bytes are installed.

| Constructors | What they initialize |
| --- | --- |
| `Graphics.TBrush.Create`, `Graphics.TPen.Create` | Brush or pen resource via existing manager, parameters from typed record |
| `Grids.TSparsePointerArray.Create` | Section size, index mask, shift, and initial directory state |
| `ExtCtrls.TImage.Create`, `ExtCtrls.TTimer.Create` | Picture object and its handlers, timer state, and window callback |

Verification checks the standard constructor ABI, D7 MAP, full CFG, and relocations.
For graphics, replay of previously accepted record consumers and managers is reused.
For the sparse array, two named Pascal tables are verified against a unique contiguous
block in `DATA`. `TPicture` is bound via RTTI, instance size, and relocated VMT.
The layer installs only the constructor bodies; graphics records, tables, RTTI,
managers, and handlers retain their existing owners.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/vcl-component-constructors-20261120/verify.py
```

`--work NEW_DIRECTORY` saves the DLL, MAP, and log. After editing source,
build the [full EXE](../../recovered/README.md) and test object creation and
destruction, initial properties, and handler callbacks. Source edits,
global checkpoint, and in-game execution have not yet been verified.
