# Declared Delphi virtual methods

A class's own virtual slots (introduced or overridden methods, whose pointer differs from the parent's slot) point to the class's method. After template rounds 113-148, 2,186 such slots (8,744 bytes) point to a ledger body with exactly one installed Pascal name. [declared.json](declared.json) lists each class VMT, slot and the qualified Pascal symbol; the mixed assembly writes `dd <symbol>` and the value comes from the installed MAP/ledger address of that name, not from the native image.

[declared.py](declared.py) checks every class against `delphi_metadata.json` and the Delphi 7 VMT ABI (self cell, class name, parent indirection), that each slot has a PE HIGHLOW record and is declared in the class, that the parent does not hold the same pointer (inherited slots belong to the inherited-slot batches), and that the symbol is unique. `--discover INVENTORY_DIR` selects unowned slots outside other participants' active claims ([excluded-reservations.json](excluded-reservations.json)). [verify.py](verify.py) then uses the accepted producer and replay of [installed-inherited-slots-20261126](../installed-inherited-slots-20261126/README.md): it inverts all 8,744 bytes and reassembles the 56 affected chunks with NASM.

The relocation records of these slots stay with their current owner. Source-edit and runtime checks are pending.
