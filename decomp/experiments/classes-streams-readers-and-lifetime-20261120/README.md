# Delphi Classes Streams, Serialization, and Lifetime

This batch installs 36 bodies from [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas). They cover stream operations, property reading and writing, string list serialization, container and component destruction, and thread utility routines.

A fresh Delphi 7 build confirms owners via MAP and source lines. Verification covers full CFGs, checks every native interval, and replays linking to exact byte equality. For `THandleStream.Seek`, the full `Int64` `FileSeek` overload, passing the high word by address, and the `SetFilePointer` import are separately verified.

All bodies participate in the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). Existing boundaries of system calls, owning objects, and virtual methods are preserved. Modified-EXE and behavior tests remain pending.
