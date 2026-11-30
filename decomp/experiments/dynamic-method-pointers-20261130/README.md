# Dynamic method table entries of installed Pascal bodies

99 dynamic method table entries (396 bytes) in the tables of 56 classes: 90 negative dynamic indices and 9 message handlers. Each entry points to an accepted Pascal body. The rule and the replay are those of [vmt-method-slots-10-20261129](../vmt-method-slots-10-20261129/README.md). The rule now covers the dynamic method table as well as VMT slots. The chunk prefix is `dynamic_methods_30b/`, and the symbol prefix is `C3Dyn30b_`.

The table is reached through the VMT cell `vmtDynamicTable`. The offset -48 is read from System.pas. The table holds a word count, then the count `Smallint` indices, then the count method addresses.

[dynamic.json](dynamic.json) lists the class VMT, the table address, the entry position, the index and the Pascal symbol. [dynamic.py](dynamic.py) performs these checks:

- **VMT.** Every catalogued VMT has a relocated self cell, a class name and parent indirection.
- **Table.** The table pointer is relocated, and the count and the complete index list equal the class catalogue. A class without a table has no catalogued dynamic methods.
- **Entry.** Every relocated entry equals the catalogued method address.
- **Selection.** A selected entry has a HIGHLOW record, and its value is the ledger address of exactly one installed Pascal symbol (unique name, one address).

`--discover INVENTORY_DIR` selects the entries that are wholly unowned in the physical inventory and lie outside other participants' active claims ([excluded-reservations.json](excluded-reservations.json)). The mixed assembly writes `dd <symbol>` with the installed address. The native image only serves as evidence.

[verify.py](verify.py) uses the accepted producer and replay of [installed-inherited-slots-20261126](../installed-inherited-slots-20261126/README.md). It inverts all 396 bytes in `opaque.bin` and reassembles the affected chunks with NASM. Standalone verify replays the manifest view right after this layer. On a tree with later layers, the physical inventory, which peels every layer, is the check. The count, the indices, the table pointer and the relocation records stay with their current owners. Source-edit and runtime checks are pending.
