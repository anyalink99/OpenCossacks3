# XGroup collection API proof

Three exact Pascal methods cover 91 indexed bytes: collection item lookup,
item creation through native `TCollection.Add`, and tick iteration. The Delphi
7 `Classes` unit remains an unchanged dependency. `abi.json` records native
class layout, VMT cell, caller ABI and deferred work.

Run `python decomp/experiments/xgroup-collection-20261116/verify.py` under
the recovery guard. Initial `--freeze --install` records full Pascal/MAP/CFG,
relocation, replay, ownership and input pins. Normal verification recompiles
the source. Build archives stay under `.local/xgroup-collection-20261116`.
The aggregate full EXE and edited behavior remain separate obligations.
