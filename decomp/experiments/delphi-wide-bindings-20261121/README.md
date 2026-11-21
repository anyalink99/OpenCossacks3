# SynEdit word-wrap display coordinates

The Delphi 7 carrier supplies the 177-byte TSynWordWrapPlugin.BufferToDisplayPos
body at 0x8A8D38 from the existing editable SynEditWordWrap.pas. The source's
buffer coordinate is read by reference and the display coordinate returns
through Delphi's record result parameter.

The proof checks the full MAP declaration, native interval, interface
slot 3, matching class hierarchy and instance size, the 72-byte interface
Self adjustment, the reachable instructions and the call to RowCount. Strict
fixed-slot replay reproduces all 177 native bytes. In an isolated copy, the
regular Pascal installer restored the entire slot after its bytes were
overwritten.

The plugin continues to use the existing editor, row-length and line-offset
storage. To verify an edit, build the mixed project from the documented
recovered build entry and check buffer-to-display conversions on wrapped
lines and beyond the end of a line or file. The source-edit and game
runtime checks are pending.
