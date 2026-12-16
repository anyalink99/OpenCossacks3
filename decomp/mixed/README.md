# mixed/ — Historical Checkpoint

This directory preserves the previous frozen mixed-build baseline.
It is not the current project and must not replace it in new instructions.

Current portable snapshot: [../recovered/](../recovered/README.md).
From the repository root:

```powershell
python decomp/decomp.py mixed build --project recovered
```

Historical results: [../docs/mixed-build.md](../docs/mixed-build.md).
Directory roles and retention rules: [project layout](../../PROJECT_LAYOUT.md).
This baseline is preserved for comparison; the "historical" label does not mean
permission to delete it.
