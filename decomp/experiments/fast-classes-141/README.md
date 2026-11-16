# Original Classes reader and ancestor lookup

Three original Delphi 7 Pascal bodies add 308 unique indexed bytes. Fresh
compiler, detailed MAP, complete CFG, strict ABI/relocation and exact replay
checks cover the installed bodies and their true native intervals.

TObject.ClassType remains a zero-credit native boundary. The independently
named compiled and native complete bodies both load the Self VMT into EAX
and EDX and preserve the stack balance and flags. The native form uses one
owned scratch stack word. Classes.GetLookupInfo has a distinct native owner
but stays outside this install. Larger property writer cases are deferred at
unresolved remaining dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/fast-classes-141/verify.py
```

The full-image check belongs to the aggregate checkpoint. Source-edit and
runtime demonstrations are pending. See the [module guide](GUIDE.md).
