# source/ — Partial Pascal Matching Workbench

Individual modules are reconstructed here and their bodies are verified for
machine-code equivalence against the reference binary. **This is not a complete game source project.**
The output of a plain `decomp.py build` must not be treated as a finished game EXE.

Building the full game: [../recovered/](../recovered/README.md), command from the repository root:

```powershell
python decomp/decomp.py mixed build --project recovered
```

Accepting new bodies requires a fresh compilation and independent verification of boundaries
and address dependencies, not just similar pseudocode or a matching function name.
Further recovery: [../README.md](../README.md),
[batch pipeline](../docs/batch-automation.md).
General directory roles: [project layout](../../PROJECT_LAYOUT.md).
