# Publication route 19 (9 December 2026)

Combined checkpoint of the wave 14 work on the route 18 base `5adbb8c2d` (route 18 by anyalink99 on route 17's
`777f3e839`). Numerator **5,619,353 / 5,621,248** (guarded inventory v10 on the pack-10 tree; +3,666 B since route 18).

```
python decomp/experiments/run-20261209-publication-19/prepare.py --source-bytes 5619353   # batch / reviewed / pins
python decomp/experiments/run-20261209-publication-19/prepare.py --check
python tools/recovery.py claim --actor INTEGRATOR --task "combined checkpoint" --resource main-publication-window
python decomp/experiments/run-20261209-publication-19/runner.py validate --claim WINDOW --cache .local/cache310
```

Transition (`batch.json`): 41 new ledger experiments = 41 fresh verifiers (39 source revisions without credit, template
rounds 357/358 and CustomDirectoryCell), no DCU retirement, no new absorption, 84 data overlays with their declared layer
checks (5 with the ledger at freeze), 7 cache replay modules.

What differs from route 18 (no check removed or weakened; Q-PUB-3):

* `check_data.py`: route 17's data checks v8, executed from their SHA-256-pinned bytes, with exactly two rebindings:
  the inventory is v10 (source-inventory-v10-20261208: v9's record v8 check, v8's encoder and v7 run unchanged) and the
  layer views are v10's ChronologicalViews (revisions and absorptions undone in their recorded order). Inventory v7
  refuses this tree (initialized-globals-2-20261130: 'Changed input'). Before them, inventory v10's
  `check_chronology.py` must verify chronology.json against Git.
* `prepare.py`: numerator from inventory v10; pins inventories v8-v10 and record v8; `chronology.json` is not pinned
  (continued by every later absorbing layer, like the record and views files; the inventory pins it in its own
  input_sha256).
* `runner.py`: route 18's, with this BASE and OUTPUT. The record stays checked by record v7 (no recorded revision of
  this transition ties a pass-report proof).
* `map.py` (only with `--with-map`; not run by this checkpoint) also lists route 18's data overlays.
* Claims of data batches are finished with `recovery.py finish --data-inventory` (route 18's finish_data.py is not
  copied).

Pending (unchanged by this route): source edits of the new bodies and in-game behaviour checks.
