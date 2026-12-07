# Guarded physical inventory v9: the source revision record checked by record v8 (wave 14 ANON15)

`inventory.py` executes inventory v8 (SHA-256 pinned, unchanged; it runs the pinned inventory v7 with the
byte-identical encoder) after one rebinding: inventory v7's module global `record` (record v7,
`tools/recovery_source_revision_history_v7.py`) becomes a view whose `check_record` is record v8's
(`tools/recovery_source_revision_history_v8.py`, SHA-pinned on record v7) and whose `TOOLS` are record v7's followed
by record v8 and this file, so both are pinned in `summary.json`'s `input_sha256`. Every other attribute is record
v7's; every check of the frozen inventory, the absorption views and v8's encoder binding are unchanged.

Why: record v7 ties a retired row only to an original proof `decomp/experiments/<dir>/proof.json`. The October 2025
GLScene rounds stored their complete proofs as pass reports (`decomp/experiments/<dir>/pass<NN>/report.json`), so a
source revision of such a row (TGLSceneBuffer PushModelViewMatrix 0x4D1950, glscene-lifecycle-20261025/pass06) is
refused ("No single original proof"). Record v8's point (d) admits a pass report only under the ties its docstring
lists: ledger proof source; report without `module`; exactly one function at the VA with status
`address_resolved_exact`; name, size, compiled size, native hash (`baseline_sha256`), compiled hash/VA and link
native VA equal to the row and its link proof; and exactly one `layer-<suffix>.json` of the report's experiment that
names the retired module and holds exactly this row. Rows record v7 can tie are tied exactly as before.

Outputs: v8's (and so v7's) files, written by them; `DIR/source-inventory-v9.json` names the record tool and pins v9's
inputs.

Tests:

```
python tools/test_recovery_source_revision_history_v8.py      # 39: pins, path shapes, field tie (15 negative
                                                               # mutations), layer tie (9 negatives), build choice
                                                               # (v7 first; 6 negatives), check_record on the real
                                                               # pass06 report (10 negatives), real record = record v7
python decomp/experiments/source-inventory-v9-20261207/test_inventory.py   # 9: pins, the one binding, refusal
python decomp/experiments/source-inventory-v9-20261207/inventory.py --output DIR
```

Proof on real history (2026-12-07, HEAVY slots, clone C:/Temp/w14-ANON15 branch work/anon15-p8, clone-only): the
OSWScene RenderPoint source revision in its 7-body form, which retires PushModelViewMatrix 0x4D1950 from
glscene-lifecycle-svn-2004-06-30-GLScene (frozen at 888ec04aa, where record v7's build refused it: "No single original
proof of 004D1950 ... (record v7)"), with inventory v8 from main and these files: record v8 build K=7 joined 124
revisions; its check passed (579 rows, 172,285 B, 107 proofs); the 0x4D1950 entry names
glscene-lifecycle-20261025/pass06/report.json, the three other rows of that revision their proof.json as under record
v7; views, generator and preflight passed; inventory v9 (record v8 bytes b91e210c..., v9 bebb873c...) passed with
the unchanged numerator 5,617,794 / 5,768,048 (revisions add 0). On main d6bbdd213 record v8's check returns record
v7's summary (test RealRecord).
