# Publication of 2026-11-25

Rule-derived source data on top of `origin/main` a081764d, 67,957 bytes:

| Experiment | Bytes |
| --- | ---: |
| [linker-alignment-fill-20261125](../linker-alignment-fill-20261125/README.md) | 23,047 |
| [linker-alignment-fill-2-20261125](../linker-alignment-fill-2-20261125/README.md) | 6,999 |
| [pascal-operand-relocations-2-20261125](../pascal-operand-relocations-2-20261125/README.md) | 23,788 |
| [enum-typeinfo-20261125](../enum-typeinfo-20261125/README.md) | 10,867 |
| [pascal-literal-constants-20261125](../pascal-literal-constants-20261125/README.md) | 3,256 |

No code bodies change. The mixed build gains one layer on top of the zlib chain
([alignment_fill_install.py](../../toolchain/c3/alignment_fill_install.py), two router lines in
`decomp/decomp.py`); the physical inventory gains five composed ownership steps, each restoring the
earlier chunk rows for the earlier proofs. The route is the
[delphi-wave2 checkpoint](../delphi-wave2-checkpoint-20261124/README.md) runner with this batch's
reviewed inventory. The build needs the pinned Borland C++ 5.0 at `.local/tools/bc50`.

    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261125-publication/runner.py --refresh-inventory --gates-only
    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261125-publication/runner.py --fast-build
    python decomp/experiments/run-20261125-publication/runner.py validate --claim UUID --cache .local/cache310 --workers 4

Neighbour checks that need the inventory or a compiler run separately:
`linker-alignment-fill-2-20261125/verify.py`, `pascal-operand-relocations-2-20261125/verify.py`,
`enum-typeinfo-20261125/verify.py` (all passed on 9dd28ba6). Edited images and runtime behavior are
pending.

The route keeps the wave-2 checks and reviews this batch's change explicitly:

- metadata: chunk rows may change only through the five overlays; peeling them (literals,
  enumerations, fill batch 2, fill batch 1, relocations) must give exactly the previous rows;
- [transition_test.py](transition_test.py) replaces the wave-2 transition test: it runs that test
  unchanged on the predecessor state (overlays peeled, router without the two new lines), then the
  inventory neighbour checks, the Delphi 7 enumeration compile and the C relocation compile.
