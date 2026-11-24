# Delphi linker alignment fill, second batch

Same rule as [the first batch](../linker-alignment-fill-20261125/README.md): zero bytes before a
string object, the Delphi code fill (`90`, `8B C0`, `8D 40 00`) before anything else. This
batch covers gaps whose neighbours are built by other source data producers (script
declaration strings, Pascal constants, class/VMT structures from assembly producers), which
the manifest does not list as items. Each row therefore declares its neighbours
(`prev`, `next` in `code`, `string`, `struct`); the installer derives the fill from `next`,
and [verify.py](verify.py) checks every declaration against a physical inventory.

3,479 gaps in 62 chunks, **6,999 bytes**. 1,042 bytes of candidate gaps differ from the rule
(mostly a string followed by code with zero fill) and stay native.

```powershell
python decomp/experiments/native-index-audit-20261116/physical/inventory.py --output .local/phys
python decomp/experiments/linker-alignment-fill-2-20261125/verify.py .local/phys
```

Not done: 3,144 bytes in chunks without the checked emission route, publication route.
