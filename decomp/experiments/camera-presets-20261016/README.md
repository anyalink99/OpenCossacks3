# Camera presets: work in progress

The selected scope is named camera presets, capture/apply and smoothing, followed
by an observable source modification. This directory is an isolated experiment,
not the production recovered project. `CameraPresets.pas` includes explicitly
marked compiler-only external placeholders; those bodies must never be installed.

Checkpoint `pass19`: **30/30 implemented bodies / 3755 native bytes** match after
verified address binding: all 18 API wrappers and 12 internal helpers, including
165-byte name lookup, 175-byte initialization, 295-byte capture and 594-byte apply.
The two repaired finally bodies include 30 previously unindexed bytes. These are
experimental bodies, not a production coverage increment. No game behavior or
complete subsystem recovery is claimed at this checkpoint. `pass1`/`pass2` retain
the earlier proof checkpoint; intermediate attempts remain in local scratch.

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

Managed record allocation/copy/finalization requires a structural RTTI proof:
120-byte record with exactly two AnsiString fields at offsets 108 and 112. The
type names may differ; pointer relocations, record size, managed kinds and field
offsets must match. @PStrNCpy, @Initialize, @Finalize, @New and @Dispose also have
complete body proofs; the allocator remains an explicit IDR-identified runtime
boundary. Methods are discovered through an opt-in MAP mode; graph editing keeps
its original symbol and instruction restrictions.

Some compiler-only aliases (PresetIndexOf/DeleteIndex/CaptureCameraView) point
to bodies separately proved under class-method names. Other boundaries, including
the scene graph, camera motion engine, normalization and shared containers/RTL,
remain outside this module. Matching those calls does not recover their bodies.

`evidence/` contains read-only Ghidra decompilation of the internal functions;
native ASM, not the decompiler's inferred argument types, decides source/ABI.
