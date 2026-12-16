# zlib 1.0.4 Streams

The `zlib-104-streams` layer installs 16 Delphi 7 bodies totaling 1,444 bytes: 1,000
bytes inside the fixed index and 444 bytes outside it. Complete boundaries, Delphi MAP,
ABI, CFG, address fields, and exact replay are confirmed. Verification of the stock
layer installer restored all 16 slots from Pascal into a copy of the reference image
where those slots had been filled with `CC`; the result matched the reference
byte-for-byte.

`TCompressionStream` and `TDecompressionStream` operate on the passed `TStream`. The
wrappers hold the stream reference and position, while codec state memory is allocated
and freed by its calls through Delphi callbacks. The layer installs constructors,
destructors, stream operations, error handling, and callbacks. Original VMTs, RTTI,
resource cells, version literals, the compression-level table, and the codec remain at
native addresses. A separate local BCC32 build now reproduces all nine C-core objects
from source. A trial substituting both code and data produced the reference EXE, and a
standalone Delphi program verified streams and the effect of a C edit. The regular
layer build still binds the codec to native addresses.
[Local build and verification results](../../experiments/zlib-104/README.md)

`ZLib.pas` comes from the pinned Delphi 7 snapshot. In the Windows section, nine object
entries and their declarations are replaced with seven compilation facades keeping the
original signatures. Every call to them from installed code binds to the identically
named native symbol. The layer installs only the 16 bodies listed in the manifest. The
DLL probe exists for reading MAP and machine code.

To make edits, start with `Read`, `Write`, or `Seek` and build the mixed EXE per the
[project workflow](../README.md). The current installer requires a compatible slot size
and verifiable address fields. Test results by reading and writing via owned streams,
including EOF and `Seek`. Edit demonstration, behavior tests, and a combined EXE
checkpoint for this branch are pending.

[Proofs and commands](../../experiments/zlib-104/README.md)
