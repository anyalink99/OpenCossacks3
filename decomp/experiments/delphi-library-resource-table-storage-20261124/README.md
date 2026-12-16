# Delphi Resource Loader Tables

The standard mixed build assembles tables from Pascal declarations and verified element addresses. In each NASM block, the first field is the element count, followed by address pairs: destination where the loader writes the string, and source from which it loads the resource.

| Unit | Declaration | Table address | Entries | Bytes |
| --- | --- | --- | ---: | ---: |
| ExtCtrls | `ColorToPretyName` | `00445DE8` | 47 | 380 |
| Menus | `MenuKeyCaps` | `00485FE4` | 18 | 148 |
| IdComponent | `IdStati` | `005B1370` | 9 | 76 |

Total 604 unique bytes. Initial array slots, Windows resources, and handler code are accounted for separately.

[Generator](resource_tables.py) compiles three source Delphi 7 DLLs. For each unit, it takes element names and order from Pascal, binds the array to its MAP symbol, and checks both lifecycle calls against their full accepted proofs. To resolve addresses independently, all three original tables are inverted in an EXE copy prior to lookup. Resource texts and relative descriptor positions determine a unique match for the entire declaration. For `Menus` and `Indy`, the single relocatable import slot of each resource is checked separately; `ExtCtrls` uses a direct descriptor address.

[Verification](verify.py) recompiles fresh, replays CFG and bytes of all six procedures, and checks interval ownership. In an isolated copy of `opaque.bin`, all 604 bytes are inverted: the three legacy build blocks retain the inversion, while the three blocks with [generated declarations](physical.py) restore the reference. Prior ASM files remain accessible by hash. Generator verification compares the remainder of each block against its historical source.

```powershell
python tools/recovery.py run --claim CLAIM --batch decomp/experiments/delphi-library-resource-table-storage-20261124/cases.json -- python decomp/experiments/validation-catalog-122/compiler_paths.py decomp/experiments/delphi-library-resource-table-storage-20261124/verify.py
```

To edit, change resource declarations and entry order in Pascal, then recompile and update proven bindings. Changing the entry count affects fixed intervals and requires new ownership verification. [Full build](../../recovered/README.md), custom edit verification, and in-game execution remain for separate integration testing.
