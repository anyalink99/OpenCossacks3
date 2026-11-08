# Archive filename loading wrappers

Nineteen borrowed, address-qualified archive views expose `SetFileName(const Value: AnsiString)`.
Class identity is intentionally unresolved: the address suffix identifies the exact native entry.
The method checks file existence, opens a stream in mode `$20`, invokes the retained class-specific
`Load(Stream)` entry, assigns the managed filename only after successful loading, and frees the
stream in `finally`. A missing file leaves the object untouched. Load exceptions leave the
previous filename unchanged and release the opened stream.

The views describe only the prefix ending with the native AnsiString field. Never create,
destroy, copy, clear or initialize these views as owning objects. Obtain the pointer from the
native owner. `Reserved004` is opaque. The native owner retains the filename and object lifetime.
The wrapper owns only the stream returned for this call. `Load` borrows that stream synchronously.
No source VMT, facade body or placeholder data is installed. The fail-closed source facades
exist for compilation and are explicitly bound to the retained native routines by `targets.json`.

`decomp/experiments/archive-loaders-70` contains full source/MAP/CFG/SEH/relocation proofs,
corruption refusals, source exception/lifetime tests and an owned full-EXE source edit demonstration.
Native file decoding and native archive ownership remain boundaries, not recovered implementations.
