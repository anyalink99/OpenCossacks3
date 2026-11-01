# Save/replay batch17 evidence

This source increment adds **62 unique full bodies / 3,385 native bytes**:
3,357 inside the unchanged native index and 28 finally-continuation bytes outside.
The original hard ceiling is 30,000 full bytes. The result is an integrated typed
value lifetime, descriptor storage/completion and callback adapter increment.

`build.py` recompiles three small carriers and bounds each compiled body by MAP
and complete reachable CFG. Native bounds use the pinned index and the unchanged
strict finally grammar. `verify.py` proves every byte, replays the full links,
checks dependency ABI spans and explicit unmanaged-pointer-array typeinfo,
executes owned CPU fixtures and compares the exact production whitelist.
Original address/CFG/SEH checkers retain their hashes. No new checker backend or
runtime identity source credit is introduced.

`proof.json` contains complete original/compiled bytes, instruction sizes, CFG
ownership, patches, input/source pins, dependencies, typeinfo bindings and
180 per-body negative checks. `inputs-sha256.json` pins reproduction inputs. DLL,
MAP, DCU and compiler logs are freshly generated in local temporary storage;
they are not Git inputs. `integrate.py` reconstructs the three main-project
layers from fresh proofs and refuses overlap with existing installed bodies.

Run through a current shared claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-17/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-17/edit_demo.py --storage C:/cossacks-deep/w
```

5,120 owned CPU checks / 1,376 explicit model calls cover the scope in the
[API and ownership guide](../../recovered/pascal-typed-lifecycle/README.md).
The edit demo changes the measure-callback arity policy, rebuilds the complete
EXE and runs revised fixtures. Baseline and edited game EXEs are not launched.
Natural engine save/load, replay frames and arbitrary external files remain
untested. The four retained entries in `retained-native.json` receive no credit.
The accepted `00520F94` getter is reused without counting or installing it twice.
