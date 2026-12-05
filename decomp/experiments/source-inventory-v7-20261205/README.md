# Guarded physical inventory v7 and source revision record v7: old-format ties of retired rows

Coordinator decision Q-INTEG11-1 option A (2026-12-05, approved in principle; versioned tools on the SHA-pinned record
v6 and inventory v6, no pinned or frozen tool edited). Three wave-13 source revisions were refused by record v3's ties
of a retired row (record v6 builds with them; inventory v6 checks with record v3's check_record):

| revision | retired row | refusal | admitted by |
| --- | --- | --- | --- |
| ANONJ-1 OSWUtils | SplitIndex 0x89B208, layer object-graph-07 | original proof `decomp/experiments/object-graph-07/proof.json` has no `module` (old proof format) | (a) |
| ANONJ-4 OSWImposter | 0x55E79C, layer glscene-corona-tangent-20261122-fast-behaviours-156 | proof function has `symbol`, no `map_symbol` | (b) |
| DATA10 OSWFileIODirs | 0x4C37DC, layer game-template-bodies-168-20261123 | layer file changed by absorption rounds 353/354 (not recorded revisions) | (c) |

`tools/recovery_source_revision_history_v7.py` (record v7; executes record v6 from its verified bytes):

- (a) a proof without `module` ties only when it is one of the row's ledger proof sources and its path is
  `decomp/experiments/<retired layer module>/proof.json`; a proof with `module` must still name its directory.
- (b) a proof function without a `map_symbol` key is compared by `symbol`, which must equal the row's `map_symbol`;
  every other proof/link field and record v3's symbol tie are unchanged.
- (c) a commit in a retired layer file's first-parent history that is neither its round nor a recorded revision is
  admitted only when it is the round commit of an absorbing layer of the current manifest whose `source_absorption`
  declaration (unchanged since that commit) absorbs rows of the retired layer, and the file changed there by exactly
  dropping the declared rows at their declared positions.
- build: record v3's `original_proof` first; (a)/(b) only when record v3 finds no single proof (so every row record v3
  ties keeps its proof; the stored record rows must still be reproduced). Memory: record v6's shared layers.
- `check_record`: record v3's code with (a)/(b) in the proof tie; same summary on every record record v3 accepts.

`inventory.py` (inventory v7) executes inventory v6 from its verified bytes and, after v6's composition, binds record
v7's `check_record` where v6 bound record v3 (inventory v4, v3 and v5 read one object; everything else is record v3's
module). Record v7, the record tools it pins and this file are pinned in every inventory's input_sha256;
`DIR/source-inventory-v7.json` names them. (c) concerns the record build only; the inventory reads no Git history.

Tests: `tools/test_recovery_source_revision_history_v7.py` (25: pins/bindings; tie predicates; build's proof choice
incl. record v3's choice kept; real-record check = record v3's summary; mutations of a real entry: module-less proof
accepted at the layer experiment, refused at another directory (negative), symbol-only accepted, symbol mismatch
refused (negative), changed bytes refused; scratch Git repository for (c): recorded absorption admitted, negatives:
unrecorded change, absorption plus another change, undeclared dropped row, wrong position, other module declared,
change not at the absorbing round, declaration changed later, retired row still tied to the round) and
`test_inventory.py` (4: pins, the one rebinding, changed v6 refused, tie rules).

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
& $py tools/test_recovery_source_revision_history_v7.py
& $py decomp/experiments/source-inventory-v7-20261205/test_inventory.py
& $py tools/recovery_source_revision_history_v7.py build    # one record build (~7 GB as record v6)
& $py decomp/experiments/source-inventory-v7-20261205/inventory.py --output DIR
```

Pending: data checks (check_data) and publication-route counterparts, as for inventory v6.
