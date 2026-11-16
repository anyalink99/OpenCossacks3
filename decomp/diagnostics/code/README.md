# Final code maps: B implementation checkpoint

Status: **host reference implemented; native producer and live registry pending**.
This checkpoint does not complete B or provide a diagnostic game executable.
It earns no recovered-source credit and changes no installed native bytes.

`map_builder.py` implements the G0 generation format. Logical command IDs carry
explicit source locations; each final flattened command either copies an origin
or records why it has none. One logical command may produce several final
commands. Zero-byte markers do not produce machine spans. Encoding must follow
the final order with contiguous observed Position values. Sealing requires an
owned snapshot of all final, relocated bytes with a separately supplied allocation
capacity. Failed compilations can abort without publishing a generation.

The caller, not this host model, must prove the origin and observe the native
compiler. Synthetic tests are not evidence that native hooks already exist.

`GenerationRegistry` retains immutable source identities and historical generations,
rejects overlapping live allocations, and orders registration/retirement with
session sequence numbers. Repeated identical operations are idempotent. Snapshots
are deep copies; buffer reuse cannot overwrite an older snapshot. Python locking
is for the offline reference only, never for the native exception callback.

## Native connection still required

Use the bounded observations and exact instruction witnesses in
[`diagnostics-code`](../../experiments/diagnostics-code/README.md). Required adapter
steps, in their native order:

1. Obtain A's actual compiler-input byte offsets and immutable source locations.
   Do not infer file origins from marker-like source text or an assumed include tree.
2. Associate stable origin IDs with logical commands; temporary `TCommand` pointers
   are not durable IDs. Propagate IDs through copies and final flattening at
   `0052EA54`, including explicit unknown origins for generated helpers.
3. Observe Position before/after final encoding at `0052E322` -> `0052DA48`.
   `Finish` resolves symbols first. Save actual Position before `0052E369` resets it;
   returned size comes from capacity, not Position.
4. Seal bytes after relocation at `0052E331` -> `0052DE34`, and before publication.
   Source and generation IDs must identify exactly that final snapshot.
5. Retire the old generation before `0051F8A8` frees its buffer through `0051F1A0`.
   Publish a replacement only at its established installation boundary. Cover
   reset/destruction (`0051F904`, `0051F7C8`) and failed-stream cleanup
   (`0052D9B4`). Static observations do not yet establish a concurrent atomic
   snapshot protocol shared with C.
6. Inspect debugger bridges/watcher and preserve the existing debugger recipient.
   Keep thread-specific last-observed context separate from exact PC mappings.

No native adapters, patch manifest, debugger multiplexing, compiler source edits,
or crash-safe publication are implemented here. Their layout, ownership, ABI and
build verification remain required; no guessed hook addresses should be installed.
Runtime/source-edit validation is pending under the explicit static-only scope.

## Additional parser/debugger witnesses

`inspect_bridges.py` and immutable `bridge-evidence.json` record four bounded
native windows and verify all 24 source-point callsites against the pinned image.
They are inspection witnesses, not new function ownership or a complete CFG.
The first two bridge entries are absent from the current ownership row list;
that does not invalidate the inspected instructions or establish recovery credit.

- `00535774` uses EDI as the token pointer at its 12 EmitLocation calls;
  `00535B90` uses ESI at its 12 calls. All load raw column from token +15 and
  raw line from +19. Thus token +04 can be captured at those exact sites before
  reuse, preserving the absolute byte position established by A0. Reading it
  later from a guessed compiler/tokenizer field is not justified.
- `0051D010` calls debugger interface slot +10 (SourcePoint) and returns with
  `ret 16`. `0051D0C4` calls slot +0C (EnterProgram), `0051D174` slot +14
  (LeaveProgram); both return with `ret 8`. These are different ABI adapters.
- The bridges obtain the existing debugger interface, create a temporary watcher
  through `0051B6FC`, invoke it, and destroy the watcher through `00404574` in
  cleanup. Constructor stores establish Block +08, Frame +04, Line +0C and
  Column +10. Enter/leave construct zero line/column values.
- The watcher pointer must never be retained after the callback. Diagnostics
  should copy bounded fields and preserve delivery to the original debugger.
  No callback multiplexing is installed here. Exception exits do not prove a
  matching leave event, so a reconstructed enter/leave stack cannot silently be
  treated as complete. Last-observed remains separate from the PC map.

Verified on 2026-11-16: four windows fully decoded, ten pinned bridge/constructor
instructions checked, and 24 dispatch argument patterns checked against image
bytes. Native thread/reentrancy behavior remains pending.

## Verification

```powershell
python tools/diagnostics_workflow.py run B -- python decomp/diagnostics/code/verify.py -v
```

Result: 7 tests passed on 2026-11-16. They cover one-to-many flattening, generated
and zero-width commands, encoding-order failures, aborted compilation, precision
downgrade, identity conflicts, historical snapshots, address reuse, failed atomic
registration, and concurrent host registration. No game, DLL or generated native
code was executed. Tests use G0 synthetic fixtures, not the user's crash samples.
