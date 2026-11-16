# XGroup state and formation source

This layer recovers state machine access, group name, collecting cancellation,
random offset, timing, and current/target position selection. The installed
methods are in `XGroupRecovered.pas`; `XGroupProbe.dpr` keeps them reachable for
the pinned Delphi 7 compiler. Partial class declarations are borrowed native
views, not allocation or destruction contracts. Stub methods are uninstalled
compiler anchors and receive no source credit.

The installed path uses native state machine construction and methods, the
native player/context accessors, formation rows, history count/point, and
central-position calculation. Native VMTs and data initialization remain
dependencies. The grouping logic is editable, but replacing any of these
dependencies needs its own source, ownership, and full-image proof.

Run `python decomp/experiments/xgroup-20261116/verify.py` for a fresh Pascal,
MAP, full CFG, relocation and replay proof. Rebuild the complete EXE using
the pinned project and canonical cache commands in `CONTRIBUTING.md`, then
compare the full image. A source edit followed by engine behavior checking
is pending; the current proof covers the unchanged binary baseline only.
The XGroup subsystem is not complete.
