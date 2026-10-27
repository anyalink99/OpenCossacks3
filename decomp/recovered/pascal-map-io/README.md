# Map and replay IO: second integrated increment

The main project installs **11 complete Pascal bodies: 4,557 indexed bytes and
130 independently owned handler/continuation bytes**. Five of the six remaining
roots from batch 01 are now restored, together with six direct dependencies.
The original 66-candidate scope has 65 accepted bodies. This does not complete
game-state loading or the native object/scene serializers.

[Installed addresses](API.md), [wire-format details](FORMAT.md),
[proof and reproduction](../../experiments/save-replay-02/README.md).

## Source and ownership

`C3MapIO.pas` contains file-save/load orchestration, both map stream writers and
the replay splice writer. `C3MapTags.pas` contains the restored TagObject script
entry. `C3MapNative.pas` contains four restored string/section IO helpers, the
native lowercase variant, borrowed prefixes and compiler/fixture boundaries.
The record writer reuses the canonical batch 01 source through a unit search
directory; no second copy of that module is versioned.

Only the exact manifest whitelist is installed. Facade bodies, fixture globals,
class VMTs, initialization and the DLL carrier are excluded. Native callees keep
their original code and VMTs. Native `TXProject` instances are 468 bytes and inherit
`TComponent`; the 448-byte IO prefix is borrowed and deliberately does not model
that ownership hierarchy. Do not allocate, copy or free game project, GUI,
map, scene, context, player, manager or root objects through these views.
The fixture process constructs its own complete compiler classes, not game objects.

The local stream returned by the native progress-stream constructor is freed
through its original native VMT. The compiler facade is never substituted for
the native constructor, destructor or stream implementation. Its native class
identity is independently checked (`TOSWProgressStream`, 16 bytes, `TStream`).
The callback is `TNotifyEvent`: EDX supplies a stream object, not a percentage.

The script entry borrows `State`'s managed string data for the call. Context
lookups and state-name resolution remain native. Repeated context expressions
are intentional: replacing them with local temporaries changes D7 register
allocation and no longer reproduces the baseline.

## Native behavior preserved

File opening precedes the cleanup frame. Opening/early setup failures can leave
UI/workers suspended. A failed cleanup callback skips later cleanup operations.
Load completion clears the pending filename/flag only after the normal path;
an exception preserves them. These are observable native behaviors, not changes
to improve error handling.

TagObject assigns its Boolean result only for the tagged-object branch and the
no-object branch. The game-object and player branches begin recording but leave
the result byte unassigned. Callers must not depend on that result for those
branches; the baseline recovery preserves it exactly.

String lengths and IO return values retain the original handling. This increment
does not add a general malformed-save validator. The lowercase helper transforms
ASCII A-Z only, preserving all other byte values and embedded zeroes. It replaces
the common native entry, so intentional edits to it affect every native caller.

## Editing and verification

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-02/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-02/edit_demo.py --project .local/OWNED_FRESH_MAP_EDIT
```

Supported fixed-slot edits preserve instruction boundaries, placement and the
proved reference set. The demo changes the replay record-kind byte from 2 to 1,
rebuilds the full EXE, checks its exact byte scope and executes updated golden
checks in an owned project. It demonstrates an intentional wire-format change;
engine/network compatibility is not established by that demo.

The verifier runs **48,258 owned checks** over memory streams, explicit callbacks,
failure paths, all byte values for lowercase, both map writers, mode/kind/state
branches and offscreen VCL bitmap previews. Twelve negative checks reject invalid
proofs or changed references/literal dependencies. Stock RTL/VCL span identities
are checked separately and earn no source credit. Engine threads, natural map
loading, rendered frames and installed assets are outside these tests.

The independent bounds checker recognizes exact ordinary finally frames; the
existing address linker, complete CFG checker and main replay linker are unchanged.
All full code bytes, MAP bounds, address patches and native ownership are preserved.

## Remaining native root

`00714940` is the full map loader: **5,317 bytes**, including **1,333 bytes outside
the fixed index**. Its four finally frames and complete native CFG are now bounded
independently. That is native ownership evidence, not recovered Pascal. The
loader's compatibility branches, object graph, scene/cache and GUI reconstruction
still need complete typed source. Other retained sub-serializers remain explicit
native boundaries; the subsystem is not declared complete.
