# Instance Sizes of Two RTL Classes

Delphi writes the instance size 40 bytes before the VMT. Full compilation of `System.pas` and `Variants.pas` under existing recipes yielded 12 bytes for each instance. In the EXE, each size occupies four bytes: VA `0040129C` for `System.TInterfacedObject` and `00418C94` for `Variants.TCustomVariantType`.

Verification binds each class to its unique same-named VMT and re-checks placement of the entire interface block. The installed value comes from compiler output. Overlaps with code and prior reads from `opaque.bin` in the preceding range are checked. The standard verifier builds the affected segments after inverting the eight original bytes.

```powershell
python tools/recovery.py run --claim UUID -- python decomp/experiments/stock-class-sizes-20261206/verify.py
```

The value 12 represents the size of an interfaced instance. Editing its fields and instantiating these classes in-game were not tested separately.
