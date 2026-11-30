# Linker structures from a typed description

[cossacks_pe.toml](../../recovered/pe-linker/cossacks_pe.toml) describes what the Delphi 7 linker 2.25 wrote around
the code and data of `engine.exe`: the MZ header and DOS stub (as 16-bit instructions and a message), the COFF and
optional headers as named fields and linker options, the section order and attributes, the data directories, the
import list (library -> routines), the exports clause, the TLS directory and its relocation block. The image layout
enters as named facts: six section content sizes and five symbol addresses. [pe_linker.py](../../toolchain/c3/pe_linker.py)
renders it; derived values (raw sizes and offsets, VAs, SizeOfCode/InitializedData/Image, entry point, directory
entries, export ordinals and name order, TLS pointers, file-alignment padding) come from the linker rules in its
docstring. The `drm-free` variant renders `decomp/game-g/cossacks.exe`; the `steam` variant adds the SteamStub
`.bind` record and wrapper entry and renders the historical image the mixed build reproduces.

The batch owns **2,547 bytes** the build still read from the opaque template ([selection.json](selection.json)):

| Structure | Bytes | Placement |
| --- | ---: | --- |
| PE headers (DOS header and stub, PE/COFF/optional headers, 16 directories, section table, reserved record, fill) | 1,024 | new row `pe_linker_30/chunk_00400000.asm` |
| Export directory and `.edata` padding | 512 | new row `pe_linker_30/chunk_0090c000.asm` |
| TLS directory and `.rdata` padding | 512 | new row `pe_linker_30/chunk_0090e000.asm` |
| DLL names `GLU32.dll`, `PowrProf.dll`; `.idata` padding | 267 | composed into the import chunk |
| CODE padding after the last item | 88 | composed into `delphi_startup_units/chunk_008f1034.asm` |
| `.rdata` relocation block (4 HIGHLOW, 2 ABSOLUTE) and `.reloc` padding | 144 | composed into the relocation chunk |

The composed lines replace `opaque` reads through the field emitter of
[reachable-operand-relocations-20261126](../reachable-operand-relocations-20261126/producer.py); new rows are ordinary
fixed-address NASM chunks without `opaque` reads.

## Checks

`python decomp/experiments/pe-linker-structures-20261130/verify.py` (about 5 s; DCC32 of `decomp/recovered/tools/Delphi7`):

1. Pinned inputs; both references by SHA-256.
2. Both variants render every structure equal to the reference (19,652 bytes each, including the already owned
   import directory and DATA padding). The DRM-free header equals the accepted Steam-to-DRM-free transformation of
   [drm-free-reference-20261127](../drm-free-reference-20261127/README.md); the variants differ in exactly 19 bytes.
3. Layout facts: section sizes equal the build manifest; the program block starts with `push ebp; mov ebp,esp`;
   `TlsIndex` holds -1 and is the cell of the accepted TLS access GB00407D08; `SFEncodeDT` is the accepted body
   GB00873690; both GPU flags are the BSS cells set to 1 by the accepted GB008D0254. The import directory equals the
   accepted layout of [pe-import-layout-20261124](../pe-import-layout-20261124/README.md).
4. [oracle.py](oracle.py): a program written from the description and linked by Delphi 7 reproduces 11 structures
   (4,168 bytes), among them the reserved section record and the reverse export numbering.
5. Replay: all 2,547 bytes are inverted in the opaque template; NASM assembles the 3 composed and 3 new chunks to
   the native bytes.
6. Eleven one-line edits of the description change exactly the expected bytes (stack commit, timestamp, linker
   version, an export name, the TLS index address, the `.tls` size in two structures, a DLL spelling, section and
   reserved-record attributes, the program entry, an unused symbol changing nothing).

`--install` writes the six chunk sources, replaces three manifest rows, appends three rows (tag `pe_linker_proof`),
packs the manifest and writes proof.json. [physical.py](physical.py) is the inventory adapter.

## Remaining dependencies

The six content sizes and five symbol addresses are layout facts of the fixed-address build, bound to evidence but
not yet computed from section contents. The import list was read once from the native directory
([discover_imports.py](discover_imports.py)), like `pe_inventory.json`. The build still starts from `opaque.bin`,
whose header other builder stages parse. The DVCLAL resource (16 bytes, compiler edition key) and the relocation
entries of other pages stay outside this batch. Runtime loading of an edited header is not exercised.
