# XGroup exact source batch

Twelve native XGroup methods have 399 bytes of exact Pascal source. The
independent ABI and native binding evidence is in `abi.json`. Run
`python decomp/experiments/xgroup-20261116/verify.py` under the recovery
guard. Initial proof creation uses `--freeze --install` once; regular runs
freshly compile Delphi source and compare Pascal/MAP/complete CFG, relocation,
replay, pins and interval ownership. Archives stay in `.local/xgroup-20261116`.

The associated source is in `decomp/recovered/pascal-xgroup-20261116`.
The aggregate full EXE and engine behavior/edit stages are separate and
pending until the local combined checkpoint. Three unsuccessful candidates
are listed in `abi.json` and have no source credit.
