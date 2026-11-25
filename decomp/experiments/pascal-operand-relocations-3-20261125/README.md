# Relocation words for Pascal bodies and source data installed since the second selection

PE `HIGHLOW` words composed into a copy of the .reloc assembly
(`relocations-3/composed_relocation_records_3.asm`) on top of the previous chunk source (the second
selection with the TX64 registry composed onto it), which stays unchanged for the earlier proofs.

| Kind | Derivation |
| --- | --- |
| Pascal operands of bodies accepted after the second selection | `generate`/`source_fields` of [pascal-operand-relocations-20261124](../pascal-operand-relocations-20261124/operands.py): typed absolute fields of accepted link proofs; words a later route already owns (TX64 registry) are left to it |
| Four-byte address fields inside source-owned data installed since | the field lies wholly inside one range a source data route builds and holds an image address |

Each word is `(3 << 12) | ((owner + delta) & 0xfff)` or `(3 << 12) | (field & 0xfff)`; no word of the two
earlier selections is selected again. [physical.py](physical.py) restores the previous chunk row, re-derives
the Pascal words, checks that the new assembly is the previous one with exactly the selected words composed
in, and checks every word and pointer in the image; [verify.py](verify.py) checks the data words against a
physical inventory.

```powershell
python decomp/experiments/native-index-audit-20261116/physical/inventory.py --output .local/phys
python decomp/experiments/pascal-operand-relocations-3-20261125/generate.py .local/phys   # once, on the predecessor tree
python decomp/experiments/pascal-operand-relocations-3-20261125/verify.py .local/phys
```

Mixed build byte-exact (1a88936e).
