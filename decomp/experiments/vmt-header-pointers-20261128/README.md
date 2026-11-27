# VMT header pointers to source-owned class metadata

915 cells (3,660 bytes) of Delphi 7 class VMT headers: the TypeInfo (664), class name (118), dynamic method table
(105), published method table (14) and field table (14) pointers of classes whose pointed-to item is already owned by
an installed source declaration (type descriptors, class reflection tables, editor type declarations and other
producers). [hdr.py](hdr.py) checks each class against `delphi_metadata.json` and the System.pas VMT ABI (self cell,
class name, parent indirection), that the cell sits at its vmt offset with a PE HIGHLOW record, and - from the physical
inventory before installation - that the target is the start of an owned item; [selection.json](selection.json)
records cell, field, class, target and the target item's symbol and evidence. The mixed assembly writes
`dd C3Hdr28_<hash>` with an equ to the declared item's address through the accepted field producer and replay of
[installed-inherited-slots-20261126](../installed-inherited-slots-20261126/README.md); [verify.py](verify.py)
inverts all selected bytes and reassembles the 62 affected chunks. `python hdr.py INVENTORY_DIR` re-checks that every
target is still an owned item start. Relocation records of these cells stay with their current owner.
