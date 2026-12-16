# Delphi Virtual Method Relocations

Across 980 Delphi VMTs, 20,788 unique HIGHLOW entries of two bytes each are installed. This accounts for 41,576 physical bytes of the relocation table. Pointers inside the VMTs themselves and method code are not included in this total.

The 32-bit PE rule uses the VMT start address and virtual method index. The field address equals the VMT base plus four bytes per slot. The low 12 bits of the entry hold the page offset of the field, and the high 4 bits encode HIGHLOW. On crossing a page boundary, output is split by the existing header of the next block. The verification procedure independently locates every HIGHLOW entry in the reference directory, checks the native pointer against the slot value, and verifies that the method lies in the executable section. Output file offsets are described in placement.json.

The main mixed build assembles asm/vmt_relocation_records.asm with the project-bundled NASM. Only intervals from placement.json remove dependence on the original template. Remaining bytes of the section, including block headers and other owners' entries, still come from opaque.bin. Physical re-accounting excludes them.

From the root of a prepared clone:

    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/vmt-relocation-records-20261124/recovery-targets.json -- python decomp/experiments/vmt-relocation-records-20261124/verify.py

Verification re-derives slot addresses from delphi_metadata.json, inverts all 41,576 bytes in a separate template copy, assembles with NASM, and compares the entire physical .reloc section against the pinned EXE. The list of verified intervals in recovery-targets.json uses .reloc section VAs. The source slot addresses themselves reside in CODE. The physical report verifies inputs, output bytes, overlaps, and total contribution. After moving VMT placement, field addresses and intra-page entry positions must be recalculated and the full EXE re-verified. Behavior modification and game launch were not tested in this experiment.
