# Second publication of 2026-11-25

The second agent's `work/niotid/rtl-vcl-scan-20261124` batch, integrated through
`work/FG/niotid-integration-20261124`, on top of `origin/main` b92643d2: **+26,767 bytes**
(3,171,223 -> 3,197,990 / 5,768,048).

- 54 Pascal layers with 83 bodies (RTL, VCL, SynEdit, Indy, TNT, Variants), 19,008 bytes in the ledger.
- 54 initial-state chunks from 6 data experiments (resource arrays, SysUtils/Buttons initial
  arrays, calendar and file constants, PE initial state, VCL ordinal and initial state); their
  verifiers check own rows with `own-rows-v2` (README of each experiment).
- [niotid-chunk-fields-20261124](../niotid-chunk-fields-20261124/README.md): the branch's string,
  set and operand fields composed on top of the published 2026-11-25 overlays: 417 fields, 6,729
  bytes; fields that the published read-only literals already own are skipped.

The route is [the first publication of the day](../run-20261125-publication/README.md) with two
changes: chunk rows may change only through `niotid-chunk-fields` and by appending chunks of the
six branch producers (prefix list in [runner.py](runner.py)); the transition test peels the branch
fields before the 2026-11-25 overlays and also runs the branch data verifiers. The 54 new assembly
files are listed in the reviewed inventory.

    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261125-publication-2/runner.py --refresh-inventory --gates-only
    .local/recovery310/Scripts/python.exe decomp/experiments/run-20261125-publication-2/runner.py validate --claim UUID --cache .local/cache310 --workers 4

Source edits and runtime behavior of the branch bodies are pending.
