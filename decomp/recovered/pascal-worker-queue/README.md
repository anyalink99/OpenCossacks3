# Worker request queue and synchronized callbacks

Nine complete bodies /659 native bytes are proved:531 indexed and128 outside
the fixed index. QueueCount0084E098 /7 bytes was already installed by the base primitive layer; its existing installation
is reused without duplicate coverage or a second output range. New source coverage is524
indexed bytes plus128 outside-index bytes. This continues the
[pool lifetime/request boundary](../pascal-pool-lifecycle/README.md).

| Entry | API | Full bytes |
| --- | --- | ---: |
| 0084DF64 | ClearRequests | 30 |
| 0084DF84 | CancelQueued | 98 |
| 0084DFE8 | UpdatePriority | 89 |
| 0084E044 | FindActor | 46 |
| 0084E074 | CancelActor | 36 |
| 0084E098 | QueueCount | 7 |
| 0084E0A0 | Submit | 303 |
| 0084E1D0 | StopAndWait | 38 |
| 0084E1F8 | SynchronizeRequests | 12 |

The two outside-index callback entries have independent method-pointer references
in CancelActor/SynchronizeRequests and complete reachable CFGs ending before the
next entry/alignment. No denominator or old frozen proof is changed. Original
strict CFG/address/finally checkers prove every complete body; no new instruction
envelope or relaxed checker is needed.

## Types, ownership and API

TRequest is the full52-byte native TPathData allocation type. Its original VMT,
TObject constructor/destructor and sole managed String field at20 are checked
against compiler output. Source Submit uses that original factory; a compiler
fixture VMT is never installed. Actor references inside requests are borrowed.
Target/Origin are copied12-byte vectors and Name is an owned AnsiString reference.

TWorker, TRequestList, TActor, TActorState and TActorWorld are borrowed prefix
views. Their offsets are required by exact bodies and checked in owned fixtures;
their full native allocation sizes and ownership are not established. Never
allocate, copy or finalize native objects through these views. Only opt-in CPU
models instantiate synthetic counterparts. In particular, no native worker
constructor, worker VMT or worker allocation contract is supplied by this module.

Submit ignores terminated/disabled workers. A status100 actor searches the queue
from the tail and updates the last matching request; a stale marker without a
match creates a request. Other status values create a request even if a duplicate
already exists. Every payload field and the managed name are overwritten. An
urgent request with index greater than zero swaps places with the first request;
it does not shift intermediate items. The actor status is then set to100 before
priority adjustment.

Automatic priority clamps Count div PriorityDivisor between the two ordinal
priority bounds. Manual mode uses ManualPriority. Valid fixture priorities are
the seven Delphi thread priorities; the divisor must be positive. Zero divisor
raises the original CPU division error. Equal priority avoids the setter call.

CancelActor synchronizes CancelQueued only for a nonempty queue and status100
actor. CancelQueued removes every matching request in reverse index order. A
nonterminated worker is suspended if necessary and resumed afterward, including
an initially suspended worker. A terminated worker still has requests removed but
skips both thread controls. Cancellation preserves the actor's status marker.

ClearRequests clears the queue then clears the active request actor's world-busy
flag, if Current is nonnil. Fixtures keep the active request separate from queued
owned requests; alias safety is not established. StopAndWait terminates, resumes
if suspended, and waits only when not already terminated. Synchronization, list
ownership and actual OS thread behavior remain native boundaries.

There is no added rollback: an Add failure can leave a newly allocated request
unowned, a priority error leaves already-written payload/status, and a failed
Synchronize leaves CancelTarget set. The failure fixture explicitly frees the
model-exposed orphan afterward; that cleanup is not part of restored native code.

## Proof and supported edit

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-35/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-35/edit_demo.py --storage C:/cossacks-deep/w
```

WorkerProbe is a compile-only MAP host, never a loadable engine component. Eight new complete bodies are whitelisted in the new main-project layer; the
existing base-layer getter remains installed once. Models,
virtual-slot placeholders and metadata/factory bindings receive no source credit.
The verifier reproduces the entire unchanged batch34 chain and checks complete
native-service preimages, structural request metadata and negative mutations.

The owned edit demo inverts the urgency flag convention, rebuilds a complete EXE,
requires exactly one changed conditional-branch byte and runs revised CPU callers
using False for urgent and True for ordinary requests. Supported edits preserve
the pinned instruction layout/reference set; grown bodies need separate evidence.

20,651 owned CPU scenarios /41,388 assertions /38,386 model calls cover the bounded
priority matrix, all request arguments, name reference balance, duplicate/reuse/
stale markers, urgent swaps, all duplicate cancellation, four thread-state pairs,
synchronous callback binding, managed clear/finalization and failure side effects.
The source methods execute; OS threading, synchronization, priority and list
storage/destruction use explicit models. Natural concurrent queues, scheduler
behavior, shutdown races and game/save/replay execution remain unverified. This
increment does not close the larger movement/persistence subsystem.
