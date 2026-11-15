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

## Aggregate checkpoint output archive

The initial full builds produced the exact 5,768,048-byte baseline image, but
its input guard rejected generated JPEG DCU/DRC files. The unchanged conservative
cache inventory encounters inactive Linux `.o` directives in the previously
accepted JPEG unit and cannot classify that carrier's outputs. The DCUs contain
changing compiler metadata, so precompilation does not stabilize their hashes.

`checkpoint.py` handles this concrete issue without changing historical source,
shared inventory rules or any build/link/CFG/proof checker. Its compiler service
archives and removes exactly `JConsts.dcu`, `jpeg.dcu` and `ScriptProbe98aa.drc`
after the real pinned JPEG compilation, retaining DLL/MAP results. It first
asserts that those are the only new sidecars and that every source byte stayed
unchanged; afterward the complete source inventory must equal the original.
Negative controls require rejection of source mutation or an unexpected output.
The adapter's own hash and output contract enter the authenticated cache context.

The exact original build/apply code objects and full fast119 execute checks run:
new networking proof, full EXE, before/after inventories, historical preservation
and ledger. Repository validate/publish still owns the receipt. Compiler sidecars
are archived locally, are never installed, and receive zero source credit. No
historical suite is rerun for this narrow output-management step.

```powershell
python decomp/experiments/network-sockets-20261115/checkpoint.py validate --claim CLAIM_UUID --storage SHORT_OWNED_STORAGE --cache CANONICAL_CACHE --workers 2
python tools/recovery.py publish --claim CLAIM_UUID
```
