# Relocation words for later Pascal bodies and source data pointers

Two kinds of PE `HIGHLOW` words are composed into a copy of the .reloc assembly
(`asm/composed_relocation_records_2.asm`); the original composed assembly stays unchanged for
the earlier proofs.

| Kind | Words | Bytes | Derivation |
| --- | ---: | ---: | --- |
| Pascal operands of 239 bodies accepted after the 2026-11-24 selection | 2,220 | 4,440 | `generate`/`source_fields` of [pascal-operand-relocations-20261124](../pascal-operand-relocations-20261124/operands.py): typed absolute fields of accepted link proofs |
| Four-byte address fields inside source-owned data (RTTI property and type cells, reflection, dynamic method tables, pointer tables, enumeration cells) | 9,246 | 18,492 | location of a field emitted by a source data route; the image holds an image address there |

Each word is `(3 << 12) | ((owner + delta) & 0xfff)` or `(3 << 12) | (field & 0xfff)`.
[physical.py](physical.py) restores the earlier chunk row, re-derives the Pascal words,
checks that the new assembly is the original with exactly the selected words composed in,
and checks every word and pointer in the image. [verify.py](verify.py) checks against a
physical inventory that every data word relocates a four-byte field inside a range built by
a source data route.

```powershell
python decomp/experiments/native-index-audit-20261116/physical/inventory.py --output .local/phys
python decomp/experiments/pascal-operand-relocations-2-20261125/verify.py .local/phys
```

Mixed build byte-exact (1a88936e). Not done: block headers (derivable only for fully owned
blocks, ~1.7 KB), words for bodies whose proofs carry no link patches, publication route.
