# Fourth alignment fill batch

The rule of [linker-alignment-fill-3-20261125](../linker-alignment-fill-2-20261125/README.md), applied to the
gaps that bodies and data installed since have closed on both sides: a 1-3 byte unowned CODE gap that ends on
a four-byte boundary between two source-owned items, inside the opaque reads of a chunk with the checked
emission route. Zero bytes before a string, the Delphi code fill otherwise; gaps whose native bytes differ
stay native. [physical.py](physical.py) removes this batch's rows and re-applies the rule from the declared
neighbours; [verify.py](verify.py) checks every declared neighbour against a physical inventory.

```powershell
python decomp/experiments/native-index-audit-20261116/physical/inventory.py --output .local/phys
python decomp/experiments/linker-alignment-fill-4-20261126/verify.py .local/phys
```

Mixed build byte-exact (1a88936e).
