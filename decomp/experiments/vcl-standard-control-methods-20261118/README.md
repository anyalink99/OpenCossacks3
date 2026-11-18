# Delphi standard control overrides

Twenty editable StdCtrls methods contribute 822 unique source bytes,
including 737 outside the historical index. They cover ComboBox and
ListBox selection and item updates, owner-draw measurement, checkbox state,
text control sizing and notifications and memo cleanup.

The [contract](contract.json) records the native VMT entries and their
dependencies. The [proof](proof.json) verifies the declared class sizes,
VMT relocation, complete managed CFG and exact replay. Each control keeps
its own selection and text collection. Item object pointers follow the
existing borrowed-data contract. Native window procedures, messaging and
storage for the controls remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/vcl-standard-control-methods-20261118/verify.py
```

The [VCL carrier](../../recovered/pascal-vcl-142/VCLProbe142.dpr) builds the
pinned source and saves source, MAP, DLL, compiler log and proof in
`.local/vcl-standard-control-methods`. For an intentional edit, isolate
the carrier and layer, refresh the contract and proof, and build the full
EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture
can exercise selection, owner measurement and change notifications.
Source-edit, fixture and engine runtime checks are pending.
