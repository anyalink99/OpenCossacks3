# XGroup action operations proof

Two exact Pascal bodies cover 89 indexed bytes: action creation and indexed
removal. `abi.json` records the class-reference constructor, list ABI,
ownership and deferred lookups. Run
`python decomp/experiments/xgroup-actions-20261116/verify.py` under the guard.
Initial `--freeze --install` records complete fresh Pascal/MAP/CFG, relocation,
replay, pins and ownership. Regular verification recompiles; archives live
under `.local/xgroup-actions-20261116`. Full EXE and edited behavior checks
remain separate.
