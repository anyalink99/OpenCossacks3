# Daily Source Code Coverage of Cossacks 3

This time series begins on October 3, 2026 — the day the first byte-proven Pascal function was recovered. The final entry reflects installed source coverage measured under the same rules as the [EXE coverage map](../../decomp/experiments/semantic-coverage-map/README.md). Full build status and behavioral verification history are documented in [PROGRESS.md](../../archive/act1-history/PROGRESS.md).

![Daily source code coverage since October 3](progress.svg)

[daily.csv](daily.csv) can be used to plot cumulative coverage, daily gains, and comparisons against the historical index metric. Green segments mark days with positive growth; gray segments mark days with no recorded change.

## Accounting Methodology

- Starting November 27, 2026, the denominator is **5,621,248 bytes of the core executable** — the official DRM-free EXE (the Steam binary without the SteamStub `.bind` wrapper; see the [transition notes](../../decomp/experiments/drm-free-reference-20261127/README.md)). The entire series has been recomputed against this denominator (snapshot schema 3); numerators are unchanged, as `.bind` never belonged to game source code.
- For each calendar day (Kyiv time), the series selects the last first-parent commit on the target branch that touched the accounting inputs, keyed by committer timestamp. On days without such commits, the previous snapshot is carried forward. Report-only commits do not alter the snapshot ID or date. Dates reflect when results landed in the selected branch history; local drafts and standalone experiment dates may differ.
- Prior to the first hybrid build, installed coverage is zero. The first isolated 14-byte match on October 3 is recorded at `0da78331:decomp/reference/first_match.json`. During October 4, the first hybrid build already contained 2,317 bytes of Pascal (`14682059`), and the final snapshot of that day reached 17,572 bytes (`aa5eb0f3`).
- For early builds, sizes are computed from installed intervals recorded in historical manifests. Once the [accepted ledger](../../recovery/accepted.json) was introduced, coverage counts Pascal byte ranges present in both the build manifest and the ledger. The total includes proven tails outside the old index and the four bytes of the `EPSILON2` source declaration starting November 10. The final snapshot follows the exact same accounting as the physical map. The `SetDown` table verified on a separate layer was still awaiting a full checkpoint at the time of that snapshot and was therefore excluded from its published counter. ASM blocks, DCU blobs, binary remnants, and experimental function bodies outside the main build are excluded from the primary line.
- The legacy denominator was 2,997,258 indexed bytes. For normalization, the integer source numerator was divided by the full 5,768,048-byte wrapped EXE, equivalent to multiplying the legacy percentage by `2,997,258 / 5,768,048` before rounding. For example, the historical 44,982 indexed bytes on October 16 equal 1.500771705% of the legacy index and 0.779847879% of the full EXE under the historical numerator (which includes experiments). The primary line for that same day counts only installed source and records 40,828 bytes, including proven bytes outside the legacy index.

## CSV Fields

| Fields | Description |
| --- | --- |
| `date`, `snapshot_commit`, `snapshot_on_date`, `manifest_source` | Calendar date, snapshot commit hash, whether a commit occurred on that date, and manifest data source. |
| `code_bytes`, `source_data_bytes`, `source_bytes`, `exe_bytes`, `source_percent` | Installed code bytes, accounted source data bytes, their sum, EXE size, and percentage of the full executable. |
| `daily_delta_bytes`, `daily_delta_pp` | Day-over-day change in bytes and percentage points. |
| `installed_indexed_bytes`, `installed_off_index_code_bytes`, `historical_index_bytes` | Breakdown of installed code bytes and size of the legacy index. |
| `installed_index_percent`, `installed_index_percent_of_exe` | Installed indexed bytes as a share of the legacy index and of the full EXE. |
| `ledger_indexed_bytes`, `ledger_index_percent`, `ledger_index_percent_of_exe` | Historical ledger numerator (including experiments) and its share of the legacy index and full EXE. Empty prior to ledger adoption. |

## Reproducing the Series

The standard [coverage map generator](../../decomp/experiments/semantic-coverage-map/README.md) writes `history/daily.csv` and `history/progress.svg` into its output directory after generating the map. Its final row is cross-checked against the fresh map for revision, EXE size, source byte count, and ledger fingerprint.

The generator reuses rows from the accepted table by snapshot commit hash. Local runs target `origin/main`, while checkpoints pass the pinned Git commit of the accepted base. Compatibility is verified against the calculation version and the Git blob of the native index. When a new commit lands on the same date, its snapshot is recomputed and daily deltas are recalculated across the rebuilt date sequence. For a full rebuild from Git history, run `collect.py --rebuild`.

To generate a standalone slice, run the commands below from the repository root. By default, `HEAD` is used and the series ends on the day of the last change to accounting inputs. Use `--ref`, `--from`, and `--through` to select a local ref and an inclusive date range. On Windows, dates outside 2026 may require the `tzdata` timezone package.

```powershell
python docs/recovery-progress-history/collect.py
python docs/recovery-progress-history/plot.py
```
