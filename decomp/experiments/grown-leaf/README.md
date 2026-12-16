# Real Example of Growing a Pascal Function

`sub_00553934` grew from 7 to 15 bytes after adding a second assignment to the same field.
This is an example of relocating an edited body, not proof of full-game recovery
or source equivalence: the extra instruction clobbers `ECX`.

Windows `SEC_IMAGE` loaded the modified PE without running the game or initializers.
Calling through the real entry `JMP` into `.c3text` matched the freshly compiled Pascal body
across 64 cases on registers, flags, and memory. This is a standalone placement check,
not a full in-game runtime test; unknown indirect interior entries remain a risk.

Reproduction from the repository root:

```powershell
python decomp/decomp.py batch init --source recovered --project .local/edited-copy
Copy-Item decomp/experiments/grown-leaf/C3NativePrimitives.pas decomp/.local/edited-copy/pascal-primitives-fields/C3NativePrimitives.pas
cmd /c decomp\toolchain\c3\build_pe_leaf_worker.bat
python decomp/decomp.py out-of-line --project .local/edited-copy --function sub_00553934 --output .local/edited-copy/build/cossacks.edited.exe --allow-source-edits
```

The new copy directory must be empty; existing edits are not overwritten.
`cossacks.grown-demo.exe` and `placement-report.json` are the verified artifacts
of this experiment. The working byte-exact baseline in `recovered/` is untouched.
