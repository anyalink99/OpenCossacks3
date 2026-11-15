# Windows sockets and Indy networking

This isolated increment recovers 50 complete original Delphi 7 Pascal bodies:
5,114 new indexed bytes and 107 independently bounded cleanup bytes outside the
fixed index. The exact inventory and profiles are in `selection.json`; rejected
candidates and their specific blockers are in `deferred.json`. Two source
carriers are installed in the main recovered project. Probe exports and all
unselected code receive no source credit and are never installed.

## API and ownership

The ScktComp increment covers socket construction and cleanup, asynchronous
notification dispatch, local/peer address access, socket initialization,
disconnect, stream/buffer transmission, buffer reception, server connection
lists and thread callbacks. `TCustomWinSocket.SendBuf` and `ReceiveBuf` retain
their original two nested finally frames. The existing strict nested profile
bounds and proves both complete bodies, including the unindexed cleanup tails.

The Indy increment covers host/IP resolution and validation, path helpers,
socket allocation/assignment, socket-handle collection construction, thread
start/destruction/termination, UDP activation and sending. Original declarations,
MAP line ownership and class/VMT bindings preserve Delphi register/stack ABI,
managed string conventions and the source's actual field layout. Detailed source
locations and declarations are recorded for every selected method in `proof.json`.

Caller buffers passed by `var` remain borrowed for the call. Socket and thread
objects retain their original class allocation, locking and destructor rules;
these units are not standalone replacements for their owning native runtime.
Managed strings use the original RTL ownership and cleanup. Socket stream
ownership follows the original ScktComp send/drop fields and source methods;
this increment does not introduce new ownership or buffer allocation rules.

The new bodies replace original image code at their existing entry points.
Already installed Pascal functions remain explicit named call targets, with no
second source credit. WinSock imports, the Indy procedure table and shared stack,
VMTs, initialized globals, resources, thread/window services and unselected
network methods remain native boundaries. Their bindings are independently
established by original IDR names, PE import identity, named classes, retained
storage contracts or preserved accepted source. Candidate operand similarity is
never accepted as code identity. The report lists referenced retained boundaries.

Data/initialization replacement and remaining constructors/exception shapes are
deferred because this task is a bounded exact-code recovery increment. The next
networking step is to close those remaining lifecycle bodies and make WinSock
and stack initialization source-owned, with an owned local socket fixture. This
increment does not claim a complete or independent networking subsystem.

## Reproduce and edit

Run from the repository root with its configured Python environment:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/network-sockets-20261115/verify.py
python tools/recovery_data.py
```

The verifier freshly compiles both original source carriers, checks MAP line
ownership, complete native/compiler CFGs, strict ABI/relocation/replay and all
installed intervals. Its exact baseline mode deliberately rejects behavior
changes. Full-image verification belongs to the aggregate fast119 checkpoint
from CONTRIBUTING.md, not to each small candidate probe.

For development, edit the named methods in
`decomp/recovered/pascal-network-sckt-20261115/ScktComp.pas` or the original `Id*.pas`
units in `pascal-network-indy-20261115`, then follow the repository's editable
mixed-build command and proof refresh procedure. Changes must preserve the native
class ABI unless the owning integration is also updated. A useful first controlled
change is an IP-validation policy, exercised through an owned loopback/UDP fixture
with explicit callers and buffers. Source edit -> full changed EXE -> behavior
verification is **pending**; no game, socket connection, user profile or installed
game files were touched by this recovery task. Exact byte equality alone does
not establish that editing or runtime stage.

## Aggregate checkpoint preparation

The first full build produced the exact 5,768,048-byte baseline image, but its
input guard rejected three newly emitted JPEG DCU/DRC files. The unchanged
conservative cache inventory encounters inactive Linux `.o` directives in the
previously accepted JPEG unit and cannot classify that carrier's outputs.

`checkpoint.py` handles this concrete build-input issue without changing the
historical source, inventory rules, cache implementation or fast119 checker.
It first freshly compiles the original JPEG carrier at the locked canonical
path, verifies that exactly its three compiler outputs were added and every
input stayed unchanged, and transfers those zero-credit outputs to the owned
validation snapshot. The ordinary fast119 execute then captures that exact
input set, freshly verifies the new networking code, builds and compares the
entire EXE, checks unchanged inventories and the ledger, and issues its normal
execution evidence. The original Repository validate/publish guard remains in
charge. No historical suite or source credit is added for JPEG preparation.

```powershell
python decomp/experiments/network-sockets-20261115/checkpoint.py validate --claim CLAIM_UUID --storage SHORT_OWNED_STORAGE --cache CANONICAL_CACHE --workers 2
python tools/recovery.py publish --claim CLAIM_UUID
```
