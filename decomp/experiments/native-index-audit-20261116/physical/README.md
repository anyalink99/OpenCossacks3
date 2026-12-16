# Physical Accounting and Byte Provenance

`report/physical-ranges.csv` covers `[0, 5768048)` exactly once:
75 715 contiguous non-empty intervals. Bounds are half-open file offsets;
for mapped PE sections, VA is provided. Headers, padding, and unrecognized regions
are not excluded. BSS/TLS: 37 021 memory bytes separately, since they have no bytes in the file.

Each interval has independent axes:

- `physical_kind` — conservative classification from the previous inventory tool,
  recomputed on current inputs in a separate temporary folder. The old report was not changed.
- `build_origin` — final provenance after installed Pascal/DCU replacements.
  ASM is marked only inside valid chunks of the old index, not across the
  entire size of NASM containers that hold `incbin` holes. Literal fallbacks
  are separated from ASM; retained opaque does not automatically mean unknown data.
- `source_availability` — installed Pascal, accepted experimental
  Pascal outside the build, source data, or no accepted Pascal source.
- `system_hint` / `attribution_tier` — subsystem hypothesis and source evidence
  level, not proof of ownership. `owner_id` references `owners.json`.

Each axis independently sums to the file size. Sums across different axes
cannot be added. `summary.json` includes their cross-tabulation, sections, and input SHAs.
CFG proposals from `../boundaries/` receive no source credit and do not replace
conservative semantic labels; they carry their own VA/range and caveats.

Primary metric: **1 076 974 / 5 768 048 = 18.671377215%**. Installed bodies
account for 1 076 970 bytes; four DATA bytes come only from the `tools/recovery_data.py` path.
Legacy mixed retains those four bytes from the original. For DATA, the previous
proof, current Pascal SHA, and exact emitted bytes were verified; no fresh build was run.
All installed bodies were checked against baseline SHA and accepted extents; overlaps
are rejected. 80 experimental bodies / 4 826 bytes are not installed and are excluded
from the numerator. ASM, DCU, literal fallbacks, and opaque are not counted as Pascal source.

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/native-index-audit-20261116/physical/inventory.py
```

Pass `--output PATH` for a new snapshot. The script modifies only output,
never the native index, manifest, ledger, or historical proofs. Complete physical
coverage means no unaccounted bytes, not full recognition of functions,
data, and metadata, removal of original-binary dependence, or game readiness.
