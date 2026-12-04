# Guarded physical inventory v6: record v3 (inventory v5) together with the absorption views (v5-absorption)

Proposal (wave 13 ANONH, owner question Q-ANONH-1). Inventory v5
([source-revision-record-v3-20261204](../source-revision-record-v3-20261204/README.md), owner decision Q-ANONF-3) and
inventory v5-absorption ([source-absorption-views-20261204](../source-absorption-views-20261204/README.md), owner
decision Q-XGLENUM-3 = A) are siblings on the same SHA-pinned inventory v4. Each replaces one object of v4: v5 its
`history` (record v3), v5-absorption the Views class. A tree with an absorbing layer (rounds 353-355) and a recorded
revision of a C3 layer (XTopology 0x7DA104, OSWPak 0x89C664, ...) is refused by each alone: v5 by the frozen adapter
pin of an absorbed layer file, v5-absorption by record v2's check of the C3 revision.

`inventory.py` executes both wrappers from their verified bytes (SHA-256 pinned), unchanged: v5's module (it loads
pinned v4 and rebinds `history`), then v5-absorption's `install()` applied to that same v4 - the composition
v5-absorption's own docstring names - runs v5's `run()` and afterwards v5-absorption's post-checks (one Views
instance, every listed adapter ran, inputs pinned), and writes both wrappers' reports plus `source-inventory-v6.json`.
No check is added, removed or changed; on a tree with only one feature the result is that wrapper's.

Tests (`test_inventory.py`, 4): both pins match the tree; the composition binds record v3 in v4 and v3 and installs
AbsorptionViews (a subclass of v4's Views) with this file and v5-absorption pinned; a changed v5 or v5-absorption is
refused; v4's pin is kept.

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
& $py decomp/experiments/source-inventory-v6-20261204/test_inventory.py
& $py decomp/experiments/source-inventory-v6-20261204/inventory.py --output .local/source-inventory-v6/physical
```

Pending: data checks (check_data) and publication-route counterparts, as for both wrappers.
