# G0 Shared diagnostic contracts

Status: implemented and host-validated, 16 November 2026. Task G0,
resource claim `7b65e8f7-205e-4944-8855-d769eb184446`.

## Delivered

- [Contract](README.md): version 1 source_map/generation/fault_event packets,
  original-byte coordinates, exact/anchor/unknown separation, generations and
  build/session identities, A/B location-provider boundary, C capture ownership,
  D output requirements and future E boundary.
- [wire.py](wire.py): strict packet validation, base64/hash and range checks,
  cross-source references, duplicate JSON key refusal, canonical UTF-8 serialization.
- [DiagnosticsABI.pas](DiagnosticsABI.pas): proposed x86 stdcall diagnostic API,
  unmanaged pointers with explicit lengths and a packed capture descriptor.
- [verify.py](verify.py): reproducible synthetic examples and ten host tests.

## Validation

Executed:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run G0 -- python decomp/diagnostics/contracts/verify.py -v
```

Result: **10 tests passed**, exit code 0. Tests cover serialization, corrupted
hashes/bytes, coordinate conventions, interval boundaries and overflow, lifetime
ordering, missing references, unknown generated code, unsupported versions,
duplicate JSON keys, module overlaps and independent 32-bit descriptor offsets.

The descriptor test is a host layout check, not a compilation of the Pascal unit
or a native ABI execution proof. C must compile and verify matching producer and
DLL layouts before installation. Existing strict native checkers were not changed.

## Pending and ownership

No game, generated DLL, or native runtime probe was executed. No loader hooks,
code encoder instrumentation, exception capture, source-edit EXE or runtime
behavior is delivered by G0. Native code/ledger/project manifest remain unchanged;
this work earns no recovered-source credit. Existing native views remain borrowed.

A must establish actual loader transformations and source encoding. B0 must
establish coordinate propagation and final code-buffer lifetime before B chooses
instrumentation points. C owns crash safety and full OS CONTEXT capture. D must
preserve uncertainty instead of inventing a stack or nearest source line.

The next worker imports this G0 commit, then uses the README, validator and
synthetic examples as the shared interchange contract. Any incompatible change
requires a new contract version and explicit review of affected packages.
