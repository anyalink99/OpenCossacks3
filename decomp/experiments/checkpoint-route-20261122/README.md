# Standing checkpoint route

`tools/recovery_fast_validate.py` runs `runner.py` here. It is the iteration 126
checkpoint plus catalog generator v2 and the reuse-aware ledger metadata from the
[pilot publication](../pilot-publication-20261122/runner.py). Before this route the
documented command still used the frozen 20261116 catalog generator, which refuses
the ledger once an accepted entry gains an install-only reuse label.

`reviewed-inputs.json` lists the tooling at its accepted identities. A batch that
leaves those files unchanged passes it as is; a batch that changes validation
tooling adds its own runner and reviewed inventory on top of this route.

The accepted-owner overlay `decomp/reference/native_index_recovery_overlay_v2.json`
is derived data: the catalog check regenerates it exactly with generator v2, so a
changed overlay, like the coverage map, needs no inventory entry.
