# TWideStrings Text and File Streams

Seven `TWideStrings` methods are installed from Pascal. `Add`, `GetTextW`, `GetTextStr`, `LoadFromFile`, `SaveToFile`, `SaveToStream`, and `SetTextW` occupy 752 unique bytes, including 683 bytes outside the frozen index. Fresh Delphi MAP confirms the sources. Full CFG and relocation replay confirm the boundaries and byte-exact match of all bodies. [Bounds](forecast.json) · [Proofs](proof.json)

`GetTextW` allocates a NUL-terminated UTF‑16 string. Text methods use the verified CRLF constant. File wrappers own the created stream and free it in `finally`. Bindings to string-allocation functions, the file constructor, and virtual methods are verified separately.

After editing `TntWideStrings.pas`, build the [full EXE](../../recovered/README.md) and test reading and writing files with Unicode names, mixed line endings, and an empty list. Post-edit behavior and live-game verification remain pending.
