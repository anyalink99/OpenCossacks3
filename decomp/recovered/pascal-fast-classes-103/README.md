# Original Classes Pascal increment

This layer installs 129 complete pure Pascal bodies from the unmodified official
Delphi 7 `Classes.pas`: 7,939 unique indexed bytes and 99 separately owned finally
bytes outside the fixed index. `upstream.json` records the official ISO and exact
source hash; the original copyright notice and bytes are preserved. This private
repository copy does not change the upstream license or authorship.

The selected collection, list, stream, reader/writer and component methods are
listed in `../../experiments/fast-classes-103/selection.json`. Original class
declarations retain their native field layout, calling convention and managed
value semantics. The carrier exports `Keep` solely to make compiler methods
available for proof; the carrier entry point is not installed into the game.

Only the selected method bodies are installed. Native VMTs, RTTI, class globals,
initialization, resources, allocation and unselected RTL/VCL callees remain owned
by the original image and are reached through explicit verified bindings. Do not
instantiate carrier-side classes or substitute its VMTs in the game. The retained
resource cells and named ABI dependencies are recorded in the proof. Forty-seven
additional strictly matched dependency nodes, stock DCUs, assembly routines and
empty/default scaffolds contribute no source credit.

Supported editing starts with a selected original Pascal method while retaining
its native object contract. Reproduce the baseline with:

```powershell
python decomp/experiments/fast-classes-103/verify.py
python decomp/decomp.py mixed build --project recovered
```

The verifier freshly compiles the original source and proves complete MAP/CFG,
relocations, native ownership and exact link replay. An intentional source change
needs a new experiment and revised evidence; frozen baseline receipts are not
rewritten. A full image is the parent integration responsibility. No source-edit
behavior demonstration or runtime scenario was executed for this increment under
the current fast recovery request; the Classes subsystem is not declared complete.

This removes the original code dependency for the selected method intervals.
Next work should recover remaining connected methods and independently describe
the required metadata/resources before replacing their native ownership.
