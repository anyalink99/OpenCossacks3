# Relocation block headers and padding from declared entries, batch 2

Producer, physical adapter, discover and verify of [relocation-block-layout-20261130](../relocation-block-layout-20261130/README.md)
(v2 rule), unchanged except for the chunk prefix `relocation_block_layout_32/chunk_` (spec/tmp names 30c -> 32), an
empty `excluded-reservations.json` (no other actor holds claims) and the module name. The predecessor is the chunk of
[owned-field-relocations-6-20261202](../owned-field-relocations-6-20261202/README.md): the owned-field batches 3-6
declared the last undeclared entries of 20 blocks since batch 1 ran.

**80 B in 20 blocks**: `SizeOfBlock` of 14 complete blocks (56 B) and 12 ABSOLUTE padding entries (24 B), each written
from the declared entries (`dd 8 + 2 * (n + p)`, `dw (0 << 12) | 0`); placement from the original directory as in
batch 1. Still waiting (discover's `remaining`): 1,732 B of undeclared HIGHLOW entries, 264 B of headers and 120 B of
padding of blocks with undeclared entries. The chunk composes over `owned_field_relocations_01g/chunk_0090f000.asm`.
