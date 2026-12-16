# G0 Diagnostics Contract

Interchange and DLL ABI version: **1**. Priority is script source positions;
second stage is recovered Pascal source lines. The contract does not imply diagnostics
are already wired into the game. All native/runtime stages remain pending.

Owners: A creates `source_map`, B creates `generation`, C creates `fault_event`, D
resolves addresses. Shared validator — [wire.py](wire.py); examples and checks —
[verify.py](verify.py). New fields are allowed only inside `extensions`; changing the
meaning of a core field requires a new version and integrator approval.

## Data Interchange

Long-term format is UTF-8 JSON with `schema_version: 1` and `kind`.
Bytes are base64-encoded, hashes are lowercase SHA-256. Addresses are unsigned 32-bit
integers, not floats; the event sequence counter is an unsigned 64-bit integer. JS
readers must use a lossless integer parser. IDs are non-empty strings, unique within
their scope; production session/generation IDs must prevent reuse across runs. A path
is metadata, not an instruction to open an arbitrary file on the recipient's machine.
Do not use it for extraction without safe path resolution; resolution uses the stored
bytes and verifies the hash.

`canonical` sorts keys and appends LF, but source and code SHA hashes are always
computed over raw bytes, never over JSON text representation. Limit input file size
per product policy before validation; the validator does not protect against unbounded
memory consumption from an untrusted file.

## `source_map` and A Coordinates

Required fields: `map_id`, `files`, `merged`, `segments`, `locations`.
`files` contains `file_id/path/origin/encoding/sha256/content_b64`; `origin`
distinguishes vanilla, mod, and dynamically generated sources. `merged` contains
`encoding/sha256/content_b64` of the exact buffer passed to the compiler, without an
appended null terminator. Do not normalize anything after hashing.

All offsets are **zero-based byte offsets**, half-open intervals `[start,end)`.
Supported encodings: utf-8, ascii, cp1251, cp1252, and latin-1. Decoding is strict.
If the real encoding is not established, A must report a blocker or propose an
extension; guessing a codepage for prettier text is forbidden.

`segments` completely cover merged bytes without gaps or overlaps:
`merged_start/end`, `file_id`, `source_start/end`, `precision`, `reason`.
For `exact`, byte sequences are identical and mapping inside the segment is linear.
`anchor` indicates only association with a source range after transformation, without
exact per-character mapping. Loader insertions use `synthetic`, null file/offsets, and
a non-empty reason. A repeated include is a separate segment; provenance must not be
reconstructed solely from the last filename.

`locations` contains `location_id/file_id/source_start/source_end/precision/reason`.
A location is the source range of a statement or expression: `exact` or `anchor`.
An empty range is allowed for a point. B references `location_id` without fabricating
false positions for code with no correspondence. Parser/tokenizer coordinate origin and
base conversion must be proved by A/B; G0 does not guess them.

A/B boundary: A provides host API `resolve_merged_span(source_map, start, end)` for a
byte range in merged input. The result is a location record or an explicit reason why
exact binding is impossible; a span crossing multiple files cannot be attributed to the
first file. Until compilation finishes, `source_map` is a local draft. B collects used
locations via A's API, then A/B seal the complete `source_map` with a unique `map_id`
and register it before `generation`. Once registered, a document cannot be mutated
under the same ID. While A is not ready, B uses a test-supplied location provider; a
synthetic provider does not count as the game loader.

For display, `byte_position` computes **1-based line, 0-based byte column**.
CRLF counts as a single line break; LF and lone CR are also line breaks. Offsets in
the middle of CRLF are not assigned to source statements. UIs may separately compute a
column in Unicode codepoints; byte count must not be presented as a visual column.

## `generation` and B Addresses

Required fields: `session_id`, `build_sha256`, `generation_id`, `program_name`,
`source_map_id`, `base_address`, `allocation_size`, `code_size`, `code_sha256`,
`code_b64`, `registered_seq`, `retired_seq`, `spans`.

`code_size` is the actually encoded byte count; `allocation_size` may be larger.
Spans apply only to `[0,code_size)`, sorted and non-overlapping.
Each span: `start/end/function_name/location_id/precision/reason`.
`exact`/`anchor` require a location; `unknown` requires null location and a reason.
Gaps are allowed, but resolve only as unknown, never to the nearest line.
Inline/generated helpers and prologues without proved links are not attached to an
adjacent statement. Multiple spans may reference the same source position.

Address = `base_address + final offset`. Position before final encoding/relocation is
not a final offset. Before acceptance, not only sizes/hashes are checked, but also links
to the specific `source_map` via `validate_generation(g, source_map)`. Structural
validation of `generation` without `source_map` does not confirm these links.

All generations and events share one session sequence. A generation is live when
`registered_seq <= fault.sequence < retired_seq`; null retirement means it was not yet
closed at snapshot time. Replacing code creates a new ID even at the same address.
Overlapping live generations are forbidden. Registration and retirement are published
as immutable snapshots; history is retained for earlier faults.

Before execution is installed, metadata and bytes must be prepared and their visibility
order synchronized with event snapshots. On diagnostic failure, normal compilation does
not artificially succeed or fail: the record is marked unavailable and native behavior
is preserved per the explicit C/B contract. Never read live Delphi objects from a fault
handler. Lifetime and concurrent access to native buffers require B0 research and do
not follow from these new records.

## `fault_event` and C Capture

Required fields are listed in `validate_fault`. Original exception
`code/flags/address/parameters`, ten x86 `registers`, full raw `CONTEXT` in
`context_b64`, stack (`stack_address`, `stack_b64`), loaded `modules`, and
`generation_ids` of a consistent snapshot are preserved. Empty raw context is permitted
only as an incomplete capture explained in `notes`; checking completeness is C's
responsibility.

`frames`: `pc/pc_kind/method/generation_id/module_id`. `pc_kind` is fault, return, or
proved callsite; `method` is context, ebp, scan, or instrumented. Capture may store
only the initial frame and raw stack bytes; D reconstructs the stack with the method
explicitly labeled. Stack scan results must not be trusted as exact. Return PC must not
be decremented by 1 without establishing the calling instruction.

`last_observed`: `thread_id`, `generation_id`, `location_id`, `sequence`. These are
separate observations, not part of the exact stack and not a replacement for the crash
site. `capture_status` is complete/partial, and `notes` explains limitations.
`fault.sequence` is captured together with the snapshot and never assigned
retroactively when writing the file.

Exception capture mode is observation followed by continuing normal handler search.
A first-chance record is not equivalent to a fatal report. Correlation with Delphi/VCL
handling, deduplication, and rate limiting remain C's task. For AV, raw `parameter[0]`
values 0/1/8 mean read/write/execute; any other value is unknown, not write.

## DLL ABI and Ownership

Preferred architecture: explicit hook points in the diagnostic EXE and a separate x86
DLL. Installing hooks into the baseline via an unproved signature is not part of G0.
[DiagnosticsABI.pas](DiagnosticsABI.pas) defines new types, does not replace VMTs, and
forbids owning operations on borrowed native views.

Exports with the exact names below, all `stdcall`, returning a `LongWord` status:

- `C3DiagInitializeV1(ConfigData, ConfigBytes)`: UTF-8 JSON with version=1,
  `session_id`, `build_sha256`, `spool_directory`, `ring_slots`, `max_context_bytes`,
  `max_stack_bytes`; exact limits/validation and I/O belong to C. Executed once outside
  `DllMain` before script registration. Concurrent initialize calls are forbidden.
- `C3DiagSubmitV1(Kind, Data, Bytes)`: `source_map=1`, `generation=2`. JSON from this
  contract. Normal path only; the DLL copies the data before returning. A separate
  retirement update for an existing generation allows only `null → seq`, and all other
  fields and bytes must match. Repeating an identical submission is idempotent.
- `C3DiagCaptureV1(Data)`: packed 116-byte x86 descriptor. `ContextData`/`StackData`
  are borrowed only until return. Capture copies into pre-allocated bounded slots; on
  exhaustion it returns `Full` without throwing an exception.
- `C3DiagCloseV1()`: outside handler/`DllMain`, after producers stop. Data needed for
  already recorded events must be persisted before freeing.

Do not pass `AnsiString`, interfaces, dynamic arrays, or Delphi memory ownership across
modules. Never free foreign buffers. No export lets exceptions cross the ABI. Unknown
`Size`/`Version` is rejected.
Status constants: OK=0, Unsupported=1, Invalid=2, NotReady=3, Full=4, IOError=5.
When diagnostics are disabled, native execution/exception semantics are unchanged.

Descriptor offsets: Size=0, Version=4, ThreadId=8, ExceptionCode=12,
ExceptionFlags=16, ExceptionAddress=20, ParameterCount=24, Parameters=28,
ContextData=88, ContextSize=92, StackAddress=96, StackData=100, StackSize=104,
SequenceLo=108, SequenceHi=112. This is a new ABI; its actual D7 compilation and DLL
compatibility must be verified by C before integration. G0 does not claim them as
native proof.

## D and E Boundaries

D accepts only matching session/build/map identities. Output:
`schema_version`, `event_id`, `frames`, `last_observed`, `warnings`, `resolver_version`.
Each resolved frame keeps the original PC/kind/method and outcome:
`exact`, `callsite`, `last-observed`, `symbol-only`, or `unknown`; reason, function,
generation/module, file/hash, line/byte-column, and source excerpt are reported
separately. A heuristic frame never receives `exact` status merely because its address
falls inside a map.

Native map E must link the SHA of the installed EXE/module and RVA to the source file
and its hash. Until package E is agreed upon, D outputs native module/RVA without
promising a Pascal line. Deferred symbolization of an old event is valid only using the
map for its exact machine code. Rewritten source from another build does not apply.

## Verification and Delivery

`python decomp/diagnostics/contracts/verify.py` checks synthetic packets, identities,
boundaries, coordinates, incompatible/corrupted inputs, and ABI offsets with an
independent x86 descriptor. The game, DLL, and native probes are not executed.
Real compiler inputs, exact script hooks, I/O crash safety, Pascal line transfer, and
runtime behavior are not proved by synthetic packets.
