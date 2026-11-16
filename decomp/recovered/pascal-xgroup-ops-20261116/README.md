# XGroup member and state source

This Pascal layer implements member addition and clearing, command list
rebuilding, member lookup, state reset/selection and state setup. It uses
borrowed native views of group, member, formation, state, player and army.
The group owns none of those objects in this source layer. Native methods
remain for list mutation, command storage, player state and vector binding;
their uninstalled compiler anchors receive no source credit.

Run `python decomp/experiments/xgroup-ops-20261116/verify.py` for exact source
proof, then the canonical full EXE build and whole-image comparison from
`CONTRIBUTING.md`. Source edits to these methods are supported for a new
proof run; edited behavior in the engine has not yet been demonstrated.
Member deletion internals, list allocation, native data and VMT ownership
remain to be recovered before the larger subsystem can be treated as editable.
