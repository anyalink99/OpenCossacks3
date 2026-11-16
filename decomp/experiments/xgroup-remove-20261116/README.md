# XGroup member removal proof

One exact Pascal body covers 221 indexed bytes and supplies the group member
removal dependency used by the new clear method. `abi.json` records native
offsets, caller ABI and named native dependencies. Run
`python decomp/experiments/xgroup-remove-20261116/verify.py` under the guard.
Initial `--freeze --install` records fresh Pascal/MAP/complete CFG, relocation,
replay, input pins and ownership. Normal verification recompiles. Build
archives stay in `.local/xgroup-remove-20261116`.

Full EXE and edited behavior checks are separate obligations.
