# Aggregate Checkpoint for New Relocation Entries

The pipeline inherits checkpoint-speed-2. When NASM producers change, it verifies the prior list against a pinned digest, exactly one new entry against proof.json, and all remaining manifest fields with the prior checker. A separate fresh verifier checks VMTs, 20,788 entries, inversion of 41,576 bytes, and building the checked section via the standard mixed build command. The composite test preserves the historical 2,879-byte check and verifies the physical mask difference before and after the new producer.

Integrator commands inside their clone, after pulling results from other contributors:

    python tools/checkpoint_prepare.py --runner decomp/experiments/vmt-relocation-checkpoint-20261124/runner.py --refresh-inventory --gates-only
    python tools/checkpoint_prepare.py --runner decomp/experiments/vmt-relocation-checkpoint-20261124/runner.py --fast-build
    python decomp/experiments/vmt-relocation-checkpoint-20261124/runner.py validate --claim WINDOW_UUID --cache .local/cache310 --workers 4
    python tools/recovery.py publish --claim WINDOW_UUID

On first run, prepare may update reviewed-inputs.json. Review and commit those changes before the full checkpoint. Both warmup and validator invoke the same checkpoint_transition_test.py. Invoking with another runner preserves its previous test selection if no local checkpoint_transition_test.py sits beside the runner.

Once the verified package lands in remote main, the contributor finishes the data claim from their clone:

    python decomp/experiments/vmt-relocation-checkpoint-20261124/finish_data.py --claim DATA_UUID

The command re-fetches remote and verifies owner authority in the shared claims protocol, source Git blobs, physical proof, installed chunk, and exact interval equality between the claim and accepted data. Coordination stores accepted_main and a link to data_proof. The function ledger remains a separate accounting source.
