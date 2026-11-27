# Virtual method slots of installed Pascal bodies (batch 3)

1,329 more VMT method pointers (5,316 bytes) that the [inherited](../inherited-method-pointers-2-20261127/README.md) and [declared](../declared-method-pointers-20261127/README.md) batches left open:

- 129 standard Delphi 7 slots at negative VMT offsets (`SafeCallException` .. `Destroy`, offsets -32..-4 checked against System.pas), which `delphi_metadata.json` does not list;
- slots whose method is a ledger body of any installed Pascal layer, including the generated primitive layers (`C3NativePrimitives.sub_XXXXXXXX`), not only a recovered Pascal layer or the base project.

[slots.json](slots.json) lists each class VMT, byte offset, the Pascal symbol and the class that declares the pointer (the class itself for 356 declared slots, otherwise the nearest ancestor holding the same pointer). The symbol must name exactly one accepted address; the mixed assembly writes `dd <symbol>` with that installed address. [slots.py](slots.py) checks the class identity, name and parent indirection, the HIGHLOW record of each slot, the catalogued method address where the metadata lists the slot, and the declaring class. `--discover INVENTORY_DIR` selects unowned slots outside other participants' active claims ([excluded-reservations.json](excluded-reservations.json)).

[verify.py](verify.py) uses the accepted producer and replay of [installed-inherited-slots-20261126](../installed-inherited-slots-20261126/README.md): it inverts all 5,316 bytes and reassembles the 57 affected chunks with NASM. Standalone verify replays the manifest view right after this layer; on a tree with later layers the physical inventory, which peels every layer, is the check. Relocation records of these slots stay with their current owner. Source-edit and runtime checks are pending.
