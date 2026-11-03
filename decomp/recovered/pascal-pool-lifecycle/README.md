# Pool lifetime and worker request boundary

Seventeen complete Pascal bodies are installed: the previously unindexed
274-byte TXWorld destructor and sixteen worker wrappers /340 indexed bytes.
Two setters,007D75C8 and007D75D4 /22 bytes, were already accepted experimental
source and are reused without duplicate credit. New coverage is318 indexed and
274 outside-index bytes. The fixed index/denominator is unchanged.

| Native entry | API | Full bytes |
| --- | --- | ---: |
| 007D73C0 | TPool.Destroy | 274 |
| 007D74D4 | DisposeWorker | 30 |
| 007D74F4 | SuspendWorker | 21 |
| 007D750C | ResumeWorker | 21 |
| 007D7524 | Submit | 114 |
| 007D7598 | StopAndWait | 15 |
| 007D75A8 | IsSuspended | 14 |
| 007D75B8 | SynchronizeRequests | 15 |
| 007D75C8..007D7610 | Seven option setters | 77 |
| 007D761C | QueueCount | 18 |
| 007D7630 | CancelActor | 15 |

## API, storage and ownership

C3PoolLifetime.TPool is a complete108-byte owning storage declaration matching
the original TXWorld VMT, destructor slot and every managed field. Cells/Paths/
Blocks/Profiles reuse the exact types from C3PoolCollision. Original native VMTs
and managed-finalization metadata stay installed. LifetimeProbe is a compile-only
MAP host and must never be loaded. Only the seventeen whitelisted bodies reach
the game image; model methods and fixture VMTs are excluded.

This continues [pool storage](../pascal-pool-collision/README.md). Original VMT
dispatch and native call sites now reach the editable destructor/wrappers. The
parallel Pascal declarations are ABI views of the same native type, not distinct
engine allocations. Do not create a second pool with the inherited TObject
constructor: native creation remains the fully recovered007D719C implementation.

The worker at pool+58 is owned by the pool. DisposeWorker stops/waits, frees the
worker, then writes nil. A stop exception leaves the pointer intact and does not
free it. StopAndWait alone retains ownership. SuspendWorker/ResumeWorker consult
the suspended byte at worker+0E. IsSuspended returns True for an absent worker;
QueueCount returns zero. Other wrappers are no-ops for an absent worker.

TWorker describes only a borrowed prefix through+68. It is not an owning native
class declaration and does not establish the native worker's full allocation
size. Never construct, copy or finalize native workers through this view. The
original worker VMT remains in use; synthetic fixture subclasses are CPU-only.
Uninterpreted option fields retain offset-based names instead of guessed meaning.

Submit forwards a borrowed actor, two const12-byte vectors, two Boolean flags,
three signed integers and an AnsiString value. The wrapper retains/releases its
string using the original finally path, including exceptions. The queued worker
implementation remains a retained native boundary in this increment. Vector and
actor lifetime beyond the synchronous wrapper belongs to that implementation.
CancelActor and SynchronizeRequests retain their original worker implementations;
these wrappers alone do not establish thread safety or scheduler semantics.

Destruction stops the worker first, destroys every cell, clears three matrices,
frees eleven collections, saves the context's mask pointer, frees the context
then the saved mask, releases the node set through its retained native helper,
and frees topology. Original FreeInstance metadata finalizes Profiles. The native
destructor dereferences Context without a nil guard: partial construction or a
malformed pool is not established as safe. Destructive resize rollback remains
outside this increment.

## Proof, supported edits and behavior

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-34/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-34/edit_demo.py --storage C:/cossacks-deep/w
```

The verifier reproduces the entire unchanged batch33 chain. Existing strict
MAP/CFG/address/finally checkers bound all complete bodies. Pool VMT/layout,
structural arrays, native service preimages and targeted corruptions are checked.
No old checker or frozen report is changed.

The owned edit demo changes the absent-worker IsSuspended policy from True to
False, rebuilds a complete EXE, checks the exact changed instruction bytes and
executes revised CPU goldens. Edits must preserve the pinned instruction layout
and reference set; grown bodies require separate placement evidence.

81 CPU assertions /15 model calls execute the real seventeen source bodies.
They check nil guards, suspend/resume gating, all option fields and request
arguments, normal/exception string reference balance, stop-failure ownership,
repeat disposal, four dimension combinations, destruction order, model allocation
balance and real managed-profile finalization. OS threading, worker queues and
collection destructors are explicit models. Natural game/save/replay execution,
concurrent requests, native shutdown races and native partial-construction failure
recovery are not verified; the larger subsystem remains open.
