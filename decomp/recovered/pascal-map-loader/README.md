# Map loader 00714940

`C3MapLoadNative.TLoadProject.LoadMapStream` is the complete recovered Pascal
loader, installed by the `save-replay-03` layer in the main recovered project.
The full native interval is `[0x714940, 0x715E05)`: 5,317 bytes, four ordinary
finally frames, 3,984 indexed bytes and 1,333 independently owned outside-index
bytes. Only this body is installed or counted. No fixture, facade, new VMT,
initializer or dependent serializer is installed.

## API and supported source edits

```pascal
function TLoadProject.LoadMapStream(Stream: TStream;
  Profile: AnsiString; Fast: Boolean): Boolean;
```

The Delphi register ABI uses EAX=borrowed project, EDX=borrowed stream,
ECX=managed Profile by value, a stack Boolean and `ret 4`. Profile is retained
and released by the compiled managed-string frame. The loader neither closes
nor frees the caller's stream. Its format reads preserve original unchecked
`Read` behavior and signed 32-bit positions; this is not a hardened parser.

The method restores map identity, snapshot, replay manager and map sections;
selects recorded/requested/fallback player state; reconnects the native scene,
map, sprite, script and stored-data loaders; prepares scene caches and loading
GUI; and restores the prior project mode under two explicit update/lock
finally frames. A third explicit finally is empty in the original. The fourth
frame releases all managed locals and temporaries.

`Fast` is reduced to False when the 32-byte identity differs or is absent.
Same-map reuse skips the names/globals/scene prefix. `LoadKind` has no explicit
assignment on that branch in the original: the exact Delphi managed frame is
zero-filled. This native dependency is preserved. Do not introduce an extra
read, default assignment, validation, early return or stronger stream method
while claiming byte identity.

The original recognizes `Core.Ver` and advances nine bytes, not an invented
`Core.Ver[` search token. Environment tags are `EnvironmentBegin` and
`EnvironmentEnd`. A missing `GameMapBegin` returns False; an unsupported header
still runs the GUI/finalization tail and returns True. Empty or failed native
reads keep their original behavior. `Result` is deliberately reused to save
and restore two Boolean flags; a separate local changes register allocation.
The saved timestamp is read into a local, while GUI time uses project +E0.

Developer edits can change loader decisions, fields, section processing,
loading progress and render-context setup. The reproducible owned edit demo
changes the loading render-context DPI from 96 to 120, rebuilds the complete
EXE, verifies its exact change scope and runs the changed routine in fixtures.
Natural engine loading/rendering and real saved games have not been tested.

## Borrowed graph and native boundaries

Every `TLoad*` class is a non-owning ABI view, not a recovered owning class.
The project view is 448 bytes of the native TXProject's 468-byte instance.
Opaque gaps carry no ownership or inferred managed fields. `TLoadObject` is
an access view used at several retained object types: its largest declared
prefix must never be used as an allocation size for those native objects.
Do not allocate, copy, free or finalize native instances through these views.
Fixture-created objects are synthetic objects, not game instances.

`TLoadRenderContext` is a local 264-byte unmanaged record. Its accessed slots
are proved by the complete caller and checked by a real Delphi fixture:
viewer +00; camera position/direction +08/+18; matrix pointer +38;
width/height/DPI +3C/+40/+44; flags +60/+61/+62; borrowed state +64;
position/direction +68/+78; scalar values +88/+8C; camera vector +F0;
flags +100/+101/+102. Unused bytes remain opaque. The names of scalar/flag
slots are descriptive access labels, not a claim to the whole GLScene type.
`TLoadTimes` is two Double values, 16 bytes. Neither record owns pointers.
The map identifier is a `string[32]` (33-byte capacity), serialized as 32 bytes.

All native callees and global slots have explicit symbol bindings and pinned
native evidence in the experiment. DeltaTime and PrepareEnabled are borrowed
four-byte pointer slots; pointees are Single and Boolean respectively. Native
constructors/VMTs and graph serializer implementations stay native. The facade
implementations and `LoadFixtureHook` exist only for compilation and owned
callbacks. The main build installs only `LoadMapStream`, using its original
native bindings and original VMTs. This completes the original 66-entry
candidate set, not every child serializer or the full map/replay subsystem.

## Reproduce

From a configured task checkout, run expensive work with the active loader
claim through `tools/recovery.py run --claim CLAIM -- ...`:

```text
python decomp/experiments/save-replay-03/verify.py
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/save-replay-03/edit_demo.py --project .local/loader-edit-01
python tools/recovery.py ledger --check
```

The verifier recompiles the full source, independently bounds all native and
compiled finally continuations, replays the unchanged address linker proof,
checks native overlap and named stock ABI identities, rejects damaged proofs,
and executes `LoaderChecks.dpr`. Fixtures cover owned synthetic graphs,
streams, explicit callbacks, context layouts, state-selection alternatives,
legacy identity compatibility, absent render buffer and exception unwinds.
No installed assets, configuration, Steam libraries or game process is used.
