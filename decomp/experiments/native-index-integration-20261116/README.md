# Discovery catalog after local-main integration

The incoming discovery audit describes the accepted ledger at `3fc463bd`.
Local main also contains four proved batches (378 bodies). Its ledger therefore
cannot satisfy the old audit's exact ledger hash. The audit reports stay frozen.

`audited-ledger.json` preserves the exact incoming ledger. `provenance.json`
pins its bytes, the incoming catalog and its unchanged generator. The adapter
first reproduces that entire historical catalog byte for byte, with only its
ledger input routed to the historical snapshot. It then checks that the current
ledger preserves every old owner, range, report and verifier assignment, rejects
overlaps, and adds the new accepted owners. Earlier candidate evidence remains
explicitly historical; it cannot override an accepted owner.

The final catalog pins both ledgers and all evidence. Its region inventory is
the historical audit snapshot, not a fresh physical accounting of the new
source coverage. This integration earns zero source credit and changes no
compiler, executable source, frozen native index, proof or build input.

```powershell
python decomp/experiments/native-index-integration-20261116/generate.py
python decomp/experiments/native-index-integration-20261116/generate.py --check
python tools/recovery.py catalog --regions --limit 1
```
