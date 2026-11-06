# Editable gameplay script API registration58

13 complete original Pascal functions /61,985 full and indexed native bytes are
installed in the main recovered project. They register3,639 script declarations
against3,637 original native VM callback entries. This recovers registration,
not those handlers, the script compiler/VM or the underlying gameplay algorithms.

## Public API

- `C3ScriptObjects`: `RegisterObjectCore`, `RegisterGameObjects`, `RegisterGroups`,
  `RegisterBehaviours`. `RegisterGameObjects` registers692 entries then invokes
  the247-entry object-core registrar and propagates its AL-shaped status.
- `C3ScriptWorld`: environment, map values, players and calendar registrars.
- `C3ScriptRuntime`: GUI, triggers, user values, query machine and parser registrars.
- `C3ScriptBridge.TScriptRegistrar`: borrowed native dispatch view. Only the VMT
  pointer at offset0/width4 and virtual registration slot$30 are used. Its4-byte
  source prefix is NOT the full native compiler/VM instance size. Never allocate,
  copy or free an engine registrar using this view or replace an engine VMT.
- `C3ScriptHandlers.TNativeHandlerIdentity`: source-only external linkage cells.
  Per-unit cells let pinned Delphi emit the original immediate address references.
  Full named proof resolves every cell address to the original executable native
  handler. No cell or callback implementation is installed or counted as source.
  Markers are for owned fixtures/link proof only. In a mixed EXE the arguments are
  original native code pointers; do not dereference them as source marker records.

Declaration text is the script-facing signature. It does not describe the opaque
native VM callback calling convention. Existing VM dispatch, argument marshalling,
callback lifetime and game operations stay native. Group/source names are semantic
reconstructions; the original Pascal spelling is not asserted.

## Build, verify and edit

From repository root in the pinned recovery environment:

```powershell
python decomp/experiments/script-api-58/verify.py
python decomp/experiments/script-api-58/edit_demo.py
python decomp/decomp.py mixed build --project recovered
```

Use the normal batch working-copy workflow. The executable edit demonstration
changes only `RegisterEnvironment`'s final `Result:=True` to `Result:=False`.
It still performs the same90 registrations, then returns AL status0. The full EXE
changes exactly two opcode bytes; all other bytes and address/instruction layout
remain unchanged. The owned CPU trace accepts the new status and unchanged data.
The status's downstream interpretation by the native VM is not claimed tested.

The supported demonstration changes a scalar return status. Callback identities,
markers and declarations are sealed dependencies; rebinding, adding/removing API
entries, changing declarations or native callback implementations requires a new
proof/data integration, rather than editing identities under `--allow-changes`.

39,017 owned CPU checks compare every declaration, handler identity, order and
status with an independent native instruction-walk oracle, including the chained
object-core calls and abort-on-first/last propagation. The normal runs contain
3,886 events because the object-core function is tested both directly and through
its caller. The compiler/VM and native callbacks are never executed by fixtures;
no real scripts, game, GPU or Steam launch is claimed. The actual borrowed native
receiver lifetime and natural engine initialization are separate validation work.

The13-body61,985-byte delivery stays within the requested50-120KB batch. The
initial scene/material/mesh surveys and their compiled discovery artifacts remain
ignored local research; they contribute no source coverage or shipped binaries.
