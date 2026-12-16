# Preliminary Inventory of EXE Contents

[Progress](../../../PROGRESS.md) · [Snapshot Tables](report/tables.md) ·
[JSON](report/summary.json) · [Subsystems CSV](report/systems.csv) ·
[IDR Groups CSV](report/units.csv)

First snapshot: **November 16, 2026**, actor **Niotid**. This is a planning map for
investigation, not a new proof or a new coverage denominator. It accounts for
**all 5,768,048 bytes of the pinned EXE**, each exactly once.
Subsystem attribution is approximate.

![EXE contents and preliminary subsystem map](report/overview.png)

## First Snapshot Results

- Fixed index: **2,997,258 bytes**, roughly **52% of the file**. It includes
  both recovered and not-yet-recovered bodies.
- Outside the index in executable sections, **704,368 bytes of static Delphi
  string candidates** and **215,521 bytes of verified VMT fragments,
  class names, and RTTI headers** are identified. This is not the full volume of strings and metadata.
- **1,391,845 bytes** of executable sections remain an unseparated mix of
  unknown code and data. Another **799 bytes** are long zero runs of
  unestablished purpose; they are not automatically treated as alignment padding.
- **17,937 bytes** are proven source ranges outside the index, including
  body-owned tables and trailing regions.
- The remaining **440,320 bytes** are PE headers, resources, relocations, imports/exports,
  and data sections. Their internal layout is not yet completely mapped.
- Separately, **37,021 bytes** of BSS/TLS exist in the virtual image, occupy
  no space in the EXE file, and are excluded from the file pie chart.

The ledger for this snapshot already includes a new UI batch: **1,032,229 indexed Pascal
bytes**, **1,050,166 full proved bytes**. That is an upstream update, not an output of
creating this map. Earlier chat charts showed the prior point.

## How to Read Subsystems

This axis is independent of the physical breakdown: every byte has one physical
class and one subsystem category. Subsystem rows sum to the entire EXE size;
the "in index" and "outside index" columns are disjoint.

**1,844,460 bytes (31.98% of the file) are not yet assigned to subsystems.** Unknown
bytes may enlarge any row. Network, audio, and compiler totals on the chart are not
claimed as full subsystem sizes. Shared RTL functions are attributed to their implementing
library rather than duplicated across callers. Serializers inside game classes may be
counted under the game subsystem. Group boundaries are an explicit analytical convention,
not a recovered original source tree.

Three evidence tiers are tracked separately from the unknown remainder:

1. **Entry point or accepted batch — 2,267,547 bytes.** Named IDR unit,
   consistent RTTI hints, or accepted Pascal batch assignment. This is a
   semantic hint, not a proof of module structure. IDR names take precedence over
   descendant lists of shared implementations; discrepancies are stored in JSON.
2. **Regional hypothesis — 1,116,867 bytes.** Between adjacent symbols of the same
   named IDR unit, within 64 KB, inside one executable section. Unit boundaries do
   not overlap; the last symbol is not stretched to the end of the section.
   One explicit exception: the previously studied compiler window
   `00517000–00536300`, filling only unknown attribution.
   This is a **study window, not proven compiler ownership**.
3. **Bounded metadata structure or PE area — 539,174 bytes.**
   Verified VMT/class names and physical PE service sections.

The breakdown of evidence tiers by subsystem is in `systems.csv`. Unit grouping rules live
in the tool's `subsystem()` function and may be adjusted with justification.
`_UnitNNN` numbers are not expanded by guesswork or `PACKAGEINFO` order;
their address groups are exported to `units.csv` as targets for further study.

## Physical Accounting Method

Inputs: EXE, `native_ranges.json`, `pe_inventory.json`, `delphi_metadata.json`,
`metadata_links.json`, `derived/cossacks_idr.map`, the script-compiler study fingerprint,
and the accepted ledger. Input and algorithm SHA-256 hashes are recorded in JSON.

PE headers are parsed directly from the file. Section sizes, addresses, and hashes are checked
against the stored inventory. Virtual ranges are translated to physical offsets;
virtual BSS/TLS are tracked separately.

Disjoint class priority:

1. Index ranges, split by the ledger into proven Pascal and remaining index.
2. Union of proven ranges outside the index, with no double counting.
3. VMT headers via self-pointer and individual slots via actual method addresses;
   class names and short RTTI headers by content. Entire RTTI graphs or neighboring
   regions are not automatically claimed.
4. `AnsiString` candidates: refcount `-1`, valid length, null terminator,
   printable payload. False positives are possible; this is not a full data classifier.
   Unicode and short strings may be missed.
5. Zero runs of 16+ bytes and the remaining unclassified volume.

Index and proven ranges take precedence over string and metadata scans.
Checks verify absence of index overlaps, file size, index total,
indexed Pascal, full proved union, off-index proof, subsystem totals, and hashes.
The original EXE is never executed.

## Updating

From the repository root, after `sync` and registering a maintenance resource:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/exe-inventory-20261116/inventory.py
python decomp/experiments/exe-inventory-20261116/plot.py
```

The analyzer uses only the Python standard library. Plotting is a separate
optional command using Matplotlib (version 3.10.9 used).
These commands update only `decomp/experiments/exe-inventory-20261116/report/`. Numbers in this guide refer
to the first snapshot; after re-running, `tables.md`/JSON/CSV hold the current figures.

For a detailed address audit:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/exe-inventory-20261116/inventory.py --output .local/exe-inventory-audit --ranges
```

`physical-ranges.csv` contains half-open physical ranges, class,
subsystem, and evidence tier. It does not replace shared recovery claims.

## Next Refinements

1. Analyze the largest unnamed IDR groups and bind them to units using
   independent facts; never extrapolate a guess across an entire group unchecked.
2. Inspect function entries, branches, and data references in the mixed remainder
   to distinguish instructions from tables and strings.
3. Expand Delphi structure accounting: full RTTI, initialization/finalization,
   interfaces, dynamic methods, exception handlers.
4. Track source-data ownership and dependencies on the original image separately.
   This map does not measure standalone build readiness.
5. After the address audit, evaluate a new index version while preserving comparable
   historical metrics.

Full reanalysis, historical proof compilation, EXE builds, and game launches
were neither performed nor required for this preliminary inventory.

First-snapshot check: 68,478 contiguous physical ranges without gaps or overlaps,
with class and subsystem sums equal to the EXE size. Executable-section and
off-index remainder totals were independently cross-checked against the main build manifest.
Re-running produced byte-identical JSON/CSV/Markdown; an EXE copy with one flipped
byte was rejected by SHA before generating outputs. The chart was visually inspected.
