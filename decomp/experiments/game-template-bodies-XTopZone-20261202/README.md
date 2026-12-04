# Source revision: the zone destructor in its real unit XTopology

No byte credit. The accepted row 0x7DA104 (save-replay-20-storage, 145 B, the C3 storage view `TZone.Destroy`) moves
into one revision layer whose unit is the real XTopology with the XTopology revision's declarations of TXTopZone and
TXTopology (see [the unit README](../../recovered/pascal-game-template-bodies-XTopZone-20261202/README.md)). The
builder is the XTopology revision's (round 231's) with the names changed; verify.py is that revision's with
COUNT/BYTES 1/145.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` and `.3` (0x7D9D54, 0x7D9D78:
TXTopZone's neighbour and hop arrays) with the native names and unit, which compiled-typeinfo-tails-45-20261204 then
owns through the body's patches. The XTopology revision owns `.5`..`.11` through TXTopology.Destroy, which does not
read `.2`/`.3`; every remaining reader of them is a C3 storage or update view.

Owner decisions used: those of the XTopology revision's declarations (B2 for the objects at TXTopology 0x14/0x38..0x40;
invented names of the records without TypeInfo, 2026-12-01). Note for the integrator: unlike the template revisions,
the revised row comes from a C3 subsystem layer (pascal-topology-storage); source revision v1 allows any
recovered_pascal layer, and the layer keeps its other 22 rows and its source unchanged. Its original proof is
decomp/experiments/save-replay-20/proof.json (layer module save-replay-20-storage != experiment directory), so the
revision is recorded with record v3 (tools/recovery_source_revision_history_v3.py, owner decision Q-ANONF-3) and
inventories use inventory v5 (source-revision-record-v3-20261204). Prepared by ANONB (wave 11,
`.local/wave11/ANONB/near/near-XTopZone-*`), staged by ANONG, frozen in a clone by ANONH (wave 13); recorded by the integrator.
