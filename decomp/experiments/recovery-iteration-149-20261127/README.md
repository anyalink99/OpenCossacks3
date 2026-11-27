# Canonical builder iteration 149

Iteration 126 with one change: the installer chain head is
[d7_case_record_copy_install](../../toolchain/c3/d7_case_record_copy_install.py) instead of `zlib104_source_install`.
The new head calls the whole unchanged chain and adds one dedicated-layer installer (the generic one of
`d7_switch_install`, as for the RegExpr profiles) for rows proved under `d7-guarded-dense-case-record-copy-v1`; their
replay is `d7_case_record_copy.replay` (the SHA-pinned `d7_case_link` with only the `movsd`/`rep movsd`/`movsb` copy
encodings admitted). `baseline.py` pins the three added modules in its inputs. `profile_baseline.py`, `timing.py`,
`measure.py`, `build_report.py` and `admitted-tasks.json` are copies of iteration 126.

Build entry: [checkpoint-speed-3](../checkpoint-speed-3-20261127/build_speed.py) (checkpoint-speed-2 with this
iteration's `profile_baseline.py`). A tree without such rows builds exactly as under iteration 126; the whole-image
byte and SHA-256 comparison with the pinned original still decides the result.
