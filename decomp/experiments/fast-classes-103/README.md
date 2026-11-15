# Official Classes source proof

The source is the byte-identical Delphi 7 Enterprise Classes unit from the official
Embarcadero ISO, with provenance in the installed source directory. No generated
Pascal, assembly translation, byte container or DCU method receives source credit.
The scope is 129 selected pure Pascal bodies / 7,939 indexed bytes plus 99 canonical
finally bytes, all owned as complete intervals. Overloaded ambiguous MAP symbols,
assembly, previously accepted bodies and empty/default scaffolds are excluded.

`bodies.json` orders 176 strict body proofs so a new direct callee binding is added
only after its complete body succeeds. Forty-seven nodes are zero-credit dependencies.
`selection.json` states the credited subset. Existing unchanged complete-CFG,
constructor and relocation helpers supply the proof; final byte replay is exact.
Named native class VMT identity and slots, pinned historical ABI declarations and
existing RTL terminals close the external boundary. The three retained resource
cells are independently identified by complete resource texts, relocation and
module ownership. Native metadata, initialization and resources remain installed.

```powershell
python tools/recovery.py run --claim 191bc207-5262-49fc-87bc-3581193a50d2 -- python decomp/experiments/fast-classes-103/verify.py
```

`verify.py --freeze --install` creates the first receipt and project layer. Later
runs compare the fresh proof and immutable input hashes. Ownership checks include
the native index, base Pascal manifest, every other layer and accepted ledger.
Source audit checks original provenance, unique declarations and absence of ASM
for each credited method. Original `.pas`/`.dpr` bytes use scoped `-text` attributes.

Fresh local proof and compilation are executed for this batch. Full image assembly
is deferred to the parent aggregate; source-edit behavior and runtime checks are
explicitly pending. Historical suites were not rerun, per the user's current speed
request. This is a source increment, not a completed Classes subsystem.
