# Serialization and restoration increment

This module installs 59 completely matched Pascal bodies. The kernel slice is
`CopyValue` (0070D4D4, 524 bytes), `LoadArray` (0070C374, 125) and `LoadKnown`
(0070BB04, 527 including 64 bytes of guarded jump tables). `LoadNodes` and
`LoadClass` still have nonmatching compiler output and stay native. Their drafts
are excluded from the production whitelist and receive zero source credit.

`CopyValue` copies compatible scalars, managed strings, class members and arrays.
Compatible class layouts use member order; changed layouts use member names.
Changed arrays copy the common length only when element kinds agree. Both bounds
are inclusive. Unhandled conversions preserve the original no-op behavior.
Descriptors, member offsets, source and destination buffers are borrowed. Managed
strings must be initialized and finalized by their actual owner; these views do
not authorize copying complete engine objects or allocating borrowed prefixes.

`LoadKnown` consumes the existing wire format using a known descriptor: primitive
bytes, managed strings, nested arrays and class callbacks. Kind 1 seeks rather
than assigning. The native callback mode byte remains in native global storage.
Array and class recursion enables callbacks independently of the outer flag.
`LoadArray` delegates array lookup/creation to the already recovered schema API,
and adds the original failure diagnostic.

The remaining installed bodies cover descriptor construction and notifications,
map/worker reset, player/group preparation and restoration, mode transitions,
texture preparation, topology flood propagation, zone centers and bounds, and
custom record package headers. See `targets.json` in the experiment for the exact
entry list. Unmatched parent phases, factories, native services, fixture models
and stock runtime helpers are excluded from installation and counting.

Descriptor classes mirror native instance widths and inherited ownership. Lists
own only entries whose Owner matches their owner when OwnOnly is set. The list
factory binds the original native class slot. Native VMTs and managed tables are
retained. The topology zone view is an 88-byte borrowed prefix of a 100-byte native
object; it is never an owning native allocation. Buffer, player, renderer and
project views likewise expose only the fields needed by these bodies. Their
constructors/destructors and the omitted fields remain native. CPU fixture
classes allocate and free only their own objects, with explicit opt-in models.

## Verification and editing

From the task worktree, use its current owned claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-19/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
```

The verifier recompiles real Pascal, checks independent native/MAP bounds, every
non-address byte, named native dependencies, complete CFG and canonical finally
cleanup. The separate dense-case/finally profile accounts for code and table data,
checks guards and relocations, and rejects malformed frames. Historical checkers
are unchanged. The new builder preserves all legacy paths; batch16 has a wrapper
that audits the one backend import change and still compares its entire original
frozen proof.

Owned CPU fixtures cover scalar/string/class/array transfer and wire callbacks,
descriptor construction and list ownership, and topology propagation across open
and separated grids. They do not execute the game, installed scripts, rendering,
or natural save/replay flows. The player, renderer, mode and custom-header slices
have full binary proofs; their natural runtime scenarios remain unverified.

Supported changes include array recursion callback policy in LoadKnown, compatible
copy policy, descriptor formatting and topology propagation rules. A change must
pass a full EXE build with `--allow-changes` and an owned fixture that asserts the
new behavior. The controlled edit demonstration changes array recursion callback
policy in a separate owned project copy. Never amend frozen earlier proofs to
accept a new edit. Kernel completion still requires full matching of LoadNodes
and LoadClass and owned save/replay integration scenarios.

## Refined neighbour layout (batch20)

The older 88-byte TZone/TNeighbour views are borrowed only. In particular the
4-byte Path slot in the older TNeighbour view is not an owning AnsiString: native
metadata and serialization identify a dynamic array of 16-byte track-point records.
Do not assign, copy or finalize that borrowed slot using its older placeholder
spelling. Use the complete typed records and ownership rules in
[pascal-topology-storage](../pascal-topology-storage/README.md). The frozen batch19
proofs and installed byte intervals are unchanged.
