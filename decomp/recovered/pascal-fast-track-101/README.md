# Camera track point I/O and indices101

Six exact Pascal methods,746 bytes: point ReadFromStream/WriteToStream,
track GetCount/SetCurrentIndex/GetFirstIndex/GetLastIndex. This fills the source
boundary called by existing native track-level serialization and interpolation.
Read/write order is five1-byte flags,six Single coordinate components,and four
Single parameters. It preserves native virtual stream calls and notifications.

The40-byte point and60-byte track declarations are borrowed prefixes,not owning
layouts. Coordinates expose only their40-byte prefix. Native objects,lists,
streams,VMTs,initialization and ownership stay external. Never construct,free,
copy or finalize these views. The reader invokes coordinate00890D34 to preserve
native change notification. StreamRead/Write remain virtual+0C/+10; their error
and short-read behavior is unchanged. Point creation and whole-track interpolation
are not yet sourced by this batch. Explicit bindings are documented in abi.json.

Supported source edits concern these serialization/index methods,subject to
maintaining native ABI/layout and the exact baseline build contract. Runtime
behavior and end-to-end source-edit demonstration are not tested in this fast
batch. The main manifest installs all six methods; this is not completion of
the camera subsystem. Next step is recovery of connected track interpolation
and storage lifetime with their own fresh body/ownership evidence.
