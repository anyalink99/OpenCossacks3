# Fourth FG publication of 2026-11-25

Template rounds 77-81 (893 game bodies, 168,283 bytes) and 1,361 bytes of rule-derived data. Round 77 (73 bodies, 22,314 bytes: the seventh agent wave, ten drafts completed by register
steering with code-free `X := X;` statements, and four drafts that prove with
[d7_literal_objects](../../toolchain/c3/d7_literal_objects.py)) on the 7231bbca base, checked with the route of
[niotid-coverage-20261125](../niotid-coverage-20261125/README.md). Round 78: 91 x87-heavy bodies (34,572 bytes) written from `dlift.py` and the derived dcc32 rules. Rounds 79-81: 729 small and mid-size game bodies (111,397 bytes) from agent waves 9-12. The chunk transition
peels exactly the fourth relocation selection and alignment fill batch (`batch.json`); [rules_check.py](rules_check.py)
checks both against a fresh physical inventory. Reviewed historical inputs: the lifter probe (literal-object binding), the new module, and the physical inventory's
adapter chain.

    python decomp/experiments/run-20261125-publication-4/runner.py validate --claim UUID --cache CACHE

Installed source bytes: 3,725,545 / 5,768,048. Source edits and runtime behavior are pending.
