# Camera presets: work in progress

The selected scope is named camera presets, capture/apply and smoothing, followed
by an observable source modification. This directory is an isolated experiment,
not the production recovered project. `CameraPresets.pas` includes explicitly
marked compiler-only external placeholders; those bodies must never be installed.

Checkpoint `pass2`: 21/21 implemented bodies match the native executable after
verified address binding: 16 API wrappers and five manager/access helpers. The
two six-float property wrappers and deeper capture/apply/storage implementations
remain to be recovered. No game behavior or complete subsystem recovery is
claimed at this checkpoint.

`inventory.py` records pinned native bytes, direct calls and preflight results.
It locally extends two incomplete indexed bodies (DeleteCameraInfo and the
manager's name lookup) by a strict relocated finally handler and epilogue, with
no overlap against other owned chunks. The production index remains untouched.
Recovery accepts native A5 MOVSD copies and narrowly recognized managed-local
finally epilogues; the edited-code graph profile remains unchanged.

`build.py --round NAME` compiles the current candidate source into a new immutable
round directory and runs complete MAP/CFG/body proofs. Native helper contracts
are explicit. Runtime bindings use the pinned catalog and unique Delphi 7 IDR
fingerprints. The @LStrFromString thunk is independently proved against the
native body using the identified @LStrFromPCharLen callee. A callee identity is
not a claim that the callee's source has been recovered.

`evidence/` contains read-only Ghidra decompilation of the internal functions;
native ASM, not the decompiler's inferred argument types, decides source/ABI.
