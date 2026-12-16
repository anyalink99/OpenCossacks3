# 25 HIGHLOW Words from Field Addresses

Inventory v7 at revision `7c02b1a5b` identified 25 PE32 fields where a single source owns all four bytes. For each address, the builder computes the HIGHLOW word as `(3 << 12) | (address & 4095)`. Ownership is verified against physical intervals, and placement against the relocation directory. This adds 50 bytes in the `.reloc` section.

Re-running `discover.py INVENTORY_DIR --check` verifies the selection. `verify.py` inverts all selected words in the template image and builds the affected segment via NASM. [Fields](selection.json) · [Intervals](recovery-targets.json) · [Proof](proof.json).
