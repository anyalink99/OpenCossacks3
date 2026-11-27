# Zero alignment before source-owned data items

The Delphi 7 compiler and linker start typed constants, PChar and AnsiString literals, export name tables and other
data items on 4-byte boundaries and fill the 1-3 bytes before them with zeros. The linker-alignment-fill batches own a
gap only when the next item is an installed Pascal procedure or a typed string declaration; gaps before items of other
data producers (script declarations, OpenGL/Steam/audio/Winsock export names, typed static strings, Pascal constants,
diagnostic storage) stayed opaque. This batch owns 3,896 such gaps (7,878 bytes).

[align.py](align.py) `--discover INVENTORY_DIR` selects a gap when it is 1-3 zero bytes in CODE ending on a 4-byte
boundary, both neighbours are owned by installed sources, the next item is source-owned data beginning exactly at the gap's
end, and the gap is outside other participants' active claims ([excluded-reservations.json](excluded-reservations.json)).
[selection.json](selection.json) records each gap and the item after it; every gap lies in the opaque reads of the
item's NASM chunk. The mixed assembly writes it as `dw`/`db C3AlignZero27` (equ 0) through the accepted field producer
and replay of [installed-inherited-slots-20261126](../installed-inherited-slots-20261126/README.md): [verify.py](verify.py)
re-checks zeros, boundary and section, inverts all selected bytes and reassembles the 53 affected chunks with NASM.
`python align.py INVENTORY_DIR` re-checks the selection's neighbours against an inventory taken before installation.
