# C: capture backend and report persistence checkpoint

Status: **internal native copy backend compiles; helper persistence works on
synthetic records; game exception adapter and full G0 DLL API are pending**.
No game, generated DLL, native runtime probe or installed profile was executed
or changed. This checkpoint does not complete C or provide a deployable DLL.

## Implemented components

`CaptureCore.pas` is an internal x86 Delphi backend with 16 statically allocated
slots, each holding at most 4096 context bytes and 4096 stack bytes. A single
attempt at an atomic gate admits a producer/consumer; contention/full ring
returns Full and capture drops are counted. It does not wait in a loop. The
capture body uses fixed records/copies without JSON, strings, allocation, file
I/O or UI. The drain operation emits a 116-byte G0-layout descriptor followed by
the context and stack bytes; borrowed pointer fields are cleared and unused
exception parameters zeroed. Too-small output buffers retain the queued record.
Stop refuses while records remain; initialization/shutdown require quiescence.
The 32-bit drop counter wraps, so it is not an unlimited lifetime loss counter.

**This internal API requires valid owned input/output memory.** It does not
isolate arbitrary pointer faults, register VEH, safely read a damaged stack, or
promise that an AV inside its own copy path can be recovered. A future adapter
must establish those premises before calling it. It is deliberately exported
under `Core*` names in a compile-only carrier, not as a pretend implementation of
the complete `C3DiagInitializeV1/SubmitV1/CaptureV1/CloseV1` interface.

`decode_core.py` translates owned drained bytes to G0 fault packets. It verifies
lengths, pointer clearing, parameter count and x86 context flags; it preserves
raw context. Delphi 7's CONTEXT prefix is 204 bytes (not a claim that it contains
all extended OS context). Missing integer/control flags yield explicit zero
placeholders and warnings; those values must not be called captured registers.
Core-decoded packets remain partial until the native adapter/delivery contract
is implemented and verified. Sequence, session, generation and module identity
must be supplied from the same real capture snapshot, never from current state.

`spool.py` runs on the normal/helper path, outside the crash callback. It stores
G0 packets by content hash, flushes temporary files, then exposes a manifest only
after all referenced writes succeed. Source paths are labels, not output paths.
Existing identical records are idempotent; corrupt archive hashes fail on read.
An I/O failure leaves the event pending and creates no successful report marker.
This does not prove survival of machine power loss or filesystem corruption.

The helper `Broker` is a bounded single-consumer model. It correlates by explicit
session/event/thread identity, not PC or exception text. Distinct exceptions at
the same PC remain distinct. First-chance observation does not automatically mean
fatal: explicit report markers choose `reported`/`unhandled`; an unclassified
record stays `unclassified-first-chance`. Pending overflow increments a visible
drop count. Native reentrancy, event IDs and rate limits still need the adapter.

## Why capture precedes reporting

Windows invokes VEH before stack unwinding, so it is the proposed source of the
original context; receiving an exception there does not establish fatality.
See [Microsoft VEH documentation](https://learn.microsoft.com/en-us/windows/win32/debug/vectored-exception-handling).
Delphi/VCL report paths must be correlated later without changing the exception
disposition or advancing EIP. Their concrete game boundaries are still pending.

A future dump helper should run separately from the unstable target and serialize
DbgHelp calls, following [MiniDumpWriteDump guidance](https://learn.microsoft.com/en-us/windows/win32/api/minidumpapiset/nf-minidumpapiset-minidumpwritedump).
No dump process or automatic upload is implemented here. Raw context, bounded
stack, exact relocated script bytes, generation lifetimes, source snapshots,
module hashes and event identity must survive independently of live allocation
addresses. AV access type comes from [EXCEPTION_RECORD parameters](https://learn.microsoft.com/en-us/windows/win32/api/winnt/ns-winnt-exception_record).

## Verification

```powershell
python tools/diagnostics_workflow.py run C -- python decomp/diagnostics/capture/verify.py -v
python tools/diagnostics_workflow.py run C -- python decomp/diagnostics/capture/build_static.py
```

On 2026-11-16, 10 host tests passed: archival resolution, duplicate correlation,
distinct same-PC events, pending overflow, wrong-thread/identity refusal, I/O
failure and retry, old snapshots after address reuse, corruption refusal,
descriptor decoding, incomplete context flags and a full synthetic A -> B -> C -> D
chain through on-disk persistence and rereading the report.

The pinned Delphi compiler and library/support hashes were checked by the
existing `compile_pascal` helper. Compilation succeeded after correcting the
Delphi 7 `InterlockedCompareExchange` Pointer-var declaration. Static PE checks
confirm x86 PE32, the expected ten internal/probe exports, descriptor size 116,
ContextData offset 88, SequenceHi offset 112, context prefix size 204 and EIP
offset 184. Generated probe instructions were inspected; **none were executed**.
The compiler/MAP/PE report is [static-build.json](static-build.json); local DLL,
DCUs, MAP and compiler log are under `.local/diagnostics-capture-static/pascal/`.

Native concurrency, pointer fault isolation, overflow under actual faults,
original-context capture, DLL load/unload, helper absence during a crash and
real-game event correlation remain unverified. Compiler success is not a crash
safety proof. No original EXE intervals or recovered source credit are claimed.

## Next native integration requirements

1. Load a complete diagnostic DLL before the first compilation, outside DllMain;
   validate ABI/build and retain original exception/debugger semantics.
2. Establish bounded readable context/stack copying with nested-fault protection;
   connect VEH and the actual game report path without swallowing exceptions.
3. Publish A/B generation snapshots atomically with registration/retirement and
   use the same event sequence domain. Do not look up a recompiled address later.
4. Implement the G0 normal-path JSON/config/submit API, helper transport and
   persistence fallback. Native ring loss must be observable in each report.
5. Build a separate diagnostic EXE/DLL, inspect imports/relocations/lifetimes;
   leave real fault/runtime validation pending until authorized.
