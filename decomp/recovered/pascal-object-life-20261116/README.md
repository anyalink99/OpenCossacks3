# Life frames and effect parameters

This increment installs 84 original Pascal methods: **5,000 unique indexed
bytes**, plus **29 separately owned finally bytes**. It is part of the main
mixed build in `../project.json`. It does not complete XObjectEffect.

`LifeFrames.pas` provides frame assignment and binary streaming, current/next
frame selection, endpoint parameters, feature/option flags, scalar interpolation,
effect serialization, callback registration/removal/draining, animation filters,
render parameter application and selected state restoration. `RemoveFrame`
checks the index and delegates removal/freeing to the native owning list.
The frame index defaults and reverse/clamp behavior preserve the original.

`TLifeFrameView` (128 bytes), `TLifeEffectView` (324 bytes), and
`TRenderEffectView` (176 bytes) are **borrowed views of native instances**.
Their compiled extents are checked against the independently named native VMTs.
Other views are prefixes, including `TZBufferEffectView`; their size is not an
allocation contract. Do not construct, copy or free these views as owning objects.
Strings, the frame list, callbacks and owner references remain in native storage.
Callback array elements are eight-byte `TNotifyEvent` values; the array descriptor
and event signature are structurally checked. A callback can change the callback
array while being invoked; `NotifyCallbacks` deliberately preserves the original
re-read and truncation order, rather than imposing new ownership semantics.

## Remaining native boundaries

The installed methods call each other through explicit checked symbols. Their
84 original implementations are no longer copied as opaque code in the main
build. Existing accepted `FrameCount` and the signed clamp service are reused
without a second source credit. The streaming, managed-string/dynamic-array RTL,
owning-list removal, owner identity/animation readers, progress setter and GL
state services remain native. The two OpenGL entry points are checked by their
actual DLL import identity. The full boundary inventory is
[`abi.json`](../../experiments/object-life-20261116/abi.json).

Support bodies that return a placeholder or do nothing exist only to let Delphi
compile a typed call boundary. **They are never installed or counted.** Do not run
`LifeProbe.dll`: it is a retention/compiler carrier, not a standalone subsystem.
Its globals are not initialized game state. White/zero vector cells and their
constant targets remain native, as do class metadata, factories and lifetime.

The original blend/alpha restore methods, aggregate restore/end-render,
constructor and indexed frame getter remain native. Their proposed source was
removed after strict proof failed; see the experiment's deferred inventory.
The constructor needs a separately justified profile for its five vector copies;
the historical constructor checker is unchanged. A future increment should finish
the render apply/restore pair, then recover owning frame/list creation and data
initialization with lifetime fixtures. This is deferred because it is outside the
proved 5,000-byte increment, not because source coverage must reach 100% first.

## Reproduce and edit

From the repository root, with a current nonconflicting shared claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/object-life-20261116/verify.py
python decomp/experiments/network-sockets-20261115/checkpoint.py validate --claim CLAIM_UUID --cache C:/cossacks-deep/.local/v54final --storage C:/cossacks-deep/.local/vl --workers 4
```

The verifier freshly compiles the Pascal, checks detailed MAP source lines,
complete CFG bounds, retained ABI/data/layout identities, exact replay and interval
ownership. The checkpoint builds the full EXE and checks the whole image against
the pinned original while preserving historical proof inputs.

The full checkpoint passed on code commit
`0f2fd867bfb702f56bc727df470a617cea3e26fa` on 16 November 2026. The complete
5,768,048-byte EXE was byte-exact, SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
Both new verifiers (this increment and the preceding local SynEdit increment)
passed in isolated snapshots. The owned execution receipt is
`.local/vl/validation-be5acf96-18f9-4e1a-a573-cf5fdab20b14/.local/fast119/execution-59e67a48061743b3be5f9919874f59b7.json`.
The subsequent documentation correction changes no compiled input or frozen proof.

For a deliberate behavior edit, copy the project into an owned experiment, change
the relevant Pascal method and use the repository's modification build profile
documented in [CONTRIBUTING](../../../CONTRIBUTING.md). The exact-recovery verifier
must reject an intentional byte change; do not refresh its frozen baseline to
make an edit pass. Validate the resulting full EXE first with owned frame/callback
fixtures, then with an owned asset snapshot/process for animation and GL rendering.
That source-edit → full EXE → behavior path is documented but **not executed for
this increment**. Natural frames, rendering, allocation/destruction and callback
mutation scenarios remain pending; exact baseline is not a runtime claim.
