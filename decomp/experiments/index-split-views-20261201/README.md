# Ledger View for index-split-v1 in the Guarded Inventory (December 1, 2026)

Rule `index-split-v1` (RULES4, owner decision of November 30; module
[d7_index_split.py](../../toolchain/c3/d7_index_split.py), pack `INDEX_SPLIT=1`) allows a round row to own
chunks of a fixed-index entry that lie wholly inside it (with that entry listed in the row's `splits`), while
a partner procedure owns the remaining chunks. Rounds 331–336 (RULES4 r2–r7, 1,685 bytes) passed preflight and ledger,
but inventory v2 ([source-revision-views-20261130/inventory.py](../source-revision-views-20261130/inventory.py)) halted
inside the `index-merge-v1` ledger view ([index_merge.py](../source-revision-views-20261130/index_merge.py)):
`00405B18 overlaps index entries outside index-merge-v1: 00405B84`. View v1 only allows a foreign index entry inside a
row via `merges`. Those rounds were reverted in `4509b4335`.

No frozen module was modified: the v2 versions live here and execute the SHA-256-pinned v1 modules unmodified.

## Contents

| File | Purpose |
| --- | --- |
| [index_split.py](index_split.py) | ledger view v2: `index-merge-v1` identical to v1 (pinned, executed from verified bytes) plus `index-split-v1` (`check_row`/`coverage` rules from pinned `d7_index_split.py`) |
| [inventory.py](inventory.py) | inventory v3: inventory v2 (pinned, executed unmodified; its `Views`, `frozen_inventory`, `served`) using the ledger view from `index_split.py`; report `index-split-views.json` |
| [check_data.py](check_data.py) | data checks v3: pinned `check_data.py` v2 with a single rebound name `HERE` pointing to inventory v3 instead of v2 |
| [test_index_split_views.py](test_index_split_views.py) | synthetic pairs, byte-exact agreement with v1 when no split rows exist, rejection cases, live working-tree ledger, and `ddf7f3286` |

## View v2 Rule

A row is processed if its proven ranges overlap a foreign index entry (as in v1) or if part of its own entry
lies outside it (allowed only under `index-split-v1`). All other rows are untouched. Round rows come from
`selection.json` beside each row's `proof.json` (`merges` or `splits`), and `indexed_bytes` and `size` come from
the matching-VA row in `proof.json`.

- A row without `splits` is an `index-merge-v1` row: v1 checks and view unchanged; its own entry lies wholly inside.
- A row with `splits`: ledger `ranges` is a single interval `[VA, VA + size from proof)`; the rule's `check_row` on that
  interval accepts exactly the listed `splits` and `merges` (every touched chunk lies wholly inside, no chunk is cut,
  `splits` are exactly partially owned entries, `merges` are exactly wholly owned foreign entries); touched foreign
  entries = `merges ∪ (splits without own key)`; own entry is listed as a split iff part of it lies outside the row;
  `indexed_ranges` in the ledger are exactly the own-entry chunks inside the row (ledger-generator rule). `merges` follow
  v1 checks. From a foreign split entry, only chunks wholly inside the row are added to `indexed_ranges`. The resulting
  size equals `indexed_bytes` from `proof.json`.
- Across all split rows, the rule's `coverage` holds: every chunk has at most one owner, no owner splits a chunk, and
  chunks belonging to an as-yet-unaccepted partner are marked `pending` and not credited.
- Only `indexed_ranges` of these rows and derived totals change; `VA`, `ranges`, `proof_sources`, and `full_proved_bytes`
  are unchanged; added bytes must not already be counted (`Merged index bytes are already counted elsewhere`).

Everything else is rejected: overlapping an entry unlisted in `merges`/`splits`; a split chunk not wholly inside the row;
a wholly contained entry listed as a split; own entry partially outside without `splits`; mismatched `indexed_bytes` in proof;
a split row not consisting of a single interval of its size; a foreign chunk already in the ledger; a separately accepted
merge; two owners for one chunk; or a modified pinned module.

On a ledger with no split rows, view v2 and its facts (`rows`, `bytes`, `changed`) match v1 byte-for-byte (`4509b4335` and
`bd4868096`: 17 rows, 2,176 bytes, view `9c67d35a…`, matching the integrator's inventory).

## Result on ddf7f3286 (Rounds 331–336)

Verified in a temporary detached worktree at `ddf7f3286` (the commit with all six rounds prior to revert in `4509b4335`):

- view: v1 rejects; v2 accepts 21 rows, `+3,075` index bytes (2,176 from v1 merges, 899 from split rows `00405B18` `+7`,
  `00409854` `+151`, `0040C6F8` `+96` (`28` split + `68` merge), `0040DF78` `+645` (`532` split + `113` merge));
  `00405B84` and `00409D48` (part of own entry owned by partner) verified unmodified. All three split entries
  (`00405B84`, `0040E0B8`, `00409D48`) are completely covered, `pending = 0`. Ledger-view `indexed_bytes` is 2,977,202
  (`+1,601` over `4509b4335`), `outside` is 822,833 (`+84`);
- inventory v3: `passed`, numerator **5,577,690** = 5,576,005 (integrator inventory at `4509b4335`) + 1,685;
  `installed_pascal` 3,800,035 (`= full_proved_bytes`), `source_owned_data` 1,777,655 unchanged; 139 adapters on
  the pre-revision view; 3 min 17 s;
- on `4509b4335` (no split rows), view v2 equals v1 byte-for-byte (`9c67d35a…`, 17 rows / 2,176 bytes).

## Usage

Route 14 invokes inventory v3 wherever inventory v2 was used: route `check_data.py` via this directory's
[check_data.py](check_data.py), `prepare.py --run-inventory` and numerator freshness checks, and `map.py`
(ledger view for `git show HEAD:recovery/accepted.json` uses the same `index_split.py`). The directory is pinned in the
route's `inputs-sha256.json` (`PIN_DIRECTORIES`), and `d7_index_split.py` is pinned in `FIXED_PINS`.

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
& $py decomp/experiments/index-split-views-20261201/test_index_split_views.py
& $py decomp/experiments/index-split-views-20261201/inventory.py --output .local/index-split-views/physical
```
