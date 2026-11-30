# Relocation block headers and padding from declared entries (v2)

A PE32 base-relocation block is `PageRVA` (dd), `SizeOfBlock` (dd) and one 16-bit entry per relocated field of
the page. The Delphi 7 linker pads an odd entry count with one `IMAGE_REL_BASED_ABSOLUTE` word (0), so that every
block stays a multiple of four bytes. [declared-linker-page-headers-20261126](../declared-linker-page-headers-20261126/README.md)
recovered headers lying between two declared entries of different pages, and a size only when the next derived
header followed on the next page. This v2 derives each block from the entries that the predecessor chunk already
declares as source expressions (`dw (3 << 12) | (SITE & 0xfff)` in all spellings, `vmt_slots`):

* `PageRVA` = the page of the declared entry sites of the block minus the image base (all sites on one page);
* when every HIGHLOW slot of the block is declared: `SizeOfBlock` = 8 + 2 * (n + p) for n entries and p padding
  slots, written `dd 8 + 2 * (n + p)`, and the padding entry `dw (0 << 12) | 0`.

The original directory only places the blocks, as in every relocation family: [selection.json](selection.json)
lists `[header offset, end offset, padding offset or 0]`, and the adapter checks it against an independent walk of
the original directory. Whether a trailing slot of an odd block is padding or an undeclared entry cannot be read
from the declarations, so the padding slot is a placement fact; inferring it from the parity of n failed for two
blocks whose last entry is still undeclared, which the replay rejected.

The batch owns **3,288 bytes** in 704 blocks, after
[owned-field-relocations-2-20261130](../owned-field-relocations-2-20261130/README.md):

| Field | Count | Bytes |
| --- | ---: | ---: |
| `PageRVA` (every block that still read it opaquely has a declared entry) | 247 | 988 |
| `SizeOfBlock` of complete blocks | 338 | 1,352 |
| ABSOLUTE padding entries of complete blocks | 474 | 948 |

## Checks

* `verify.py` (`--install`): pins, block walk, derivation from the predecessor chunk, every derived field inverted
  in a copy of the original image, NASM rebuilds the chunk to the native bytes. The install writes
  `relocation_block_layout_30c/chunk_0090f000.asm`, the row and proof.json and packs the manifest.
* [physical.py](physical.py): the same derivation against the installed chunk and the native bytes, for the
  guarded inventory.
* Negative and edit tests on the scratch copy: see INTEGRATION.md.

## Remaining dependencies

596 bytes of headers and padding stay opaque because their blocks still contain undeclared entries: 392 B of
`SizeOfBlock` and 204 B of padding in 208 blocks. They follow automatically, by rerunning discover.py, once the
remaining entries of the block are declared (the next owned-field batch after their fields are installed). By the
field owners those blocks wait for: unowned CODE only 478 B (179 blocks), unowned DATA 50 B (9), NASM-translated
bodies 22 B (7), mixed 46 B (13). Block placement is still read from the original directory.
