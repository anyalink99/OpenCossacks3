# Group track and bounds increment 101

Eight editable Pascal bodies cover group radius calculation, two completion
notifications, actor track removal, track reset, direct position/direction,
visibility propagation and path construction. First source attempt matched all
eight native bodies: 721 indexed bytes. This is an exact source increment, not a
claim that the entire group or path subsystem is finished.

`GroupState101.pas` uses borrowed partial class views. Their padding preserves
the observed native layout; none may be allocated, copied as owning objects or
destroyed through these declarations. Vectors are unmanaged three-Single values.
The actor virtual visibility call retains VMT slot +38. Completion identifiers
are Integers: native FindIndex compares its argument with a rounded node value.
State188/State18C deliberately expose only the observed cleared 32-bit state
words; their wider meaning is not inferred. The radius routine's three native
vector-return helpers are named by their apparent geometric role.

Recovered entry points now originate in Pascal, including the intra-module
ResetTrack calls. The compiler-only native method anchors in this unit are not
installed or credited. `targets.json` names each remaining native boundary:
collection access, track lookup and transition, native geometry queries, native
path search, vector-list mutation and group restart/target update. Native object
creation, VMTs, queue storage and group data remain external. Next dependency
work should recover these owners and helpers or connect their accepted source
APIs, with no duplicate credit for existing code.

Reproduce the focused source proof from the repository root with the configured
Python: `python decomp/experiments/fast-engine-101/verify.py`. It compiles a fresh
probe, proves whole native and compiler CFG bodies, replays every relocation and
checks interval ownership and pinned source inputs. Archives under
`.local/engine101` preserve Pascal, DLL, MAP and disassembly diagnostics. The
installed project layer is `fast-engine-101`.

Developers can edit completion rules, visibility propagation and path decisions
in these bodies. The exact verifier intentionally rejects changed behavior.
The integrating parent runs the aggregate full EXE baseline; no full image,
edited-image demonstration or engine behavior test was run in this clone.
Natural actor completion, visibility rendering and path movement remain pending.
Those stages must be validated before describing this as a completed subsystem.
