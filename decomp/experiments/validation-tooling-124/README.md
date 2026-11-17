# Reporting-tool checkpoint migration

This bounded adapter admits the reviewed reporting, measurement and candidate
navigation changes by exact before/after Git blob identity. It rejects any other
revision, deletion or historical change and checks that no changed input belongs
to a historical proof pin inventory. The affected tooling suites run at the
checkpoint. The existing metadata, ownership, native index, source proof and
whole-image checks remain in force through Process123/Catalog122/Fast119.

The one named action-dispatch verifier uses a repository-root-relative pin
manifest, including tools outside `decomp`. The adapter verifies its complete
inventory, original pins, tracked paths, hashes and absence of linked paths.
All other verifiers retain the original input-manifest contract.
The sole generated input is `decomp/game/cossacks.exe`: its bytes must match both
the committed baseline EXE and the accepted ledger's binary hash. Other untracked
inputs remain forbidden.

Local checkpoint command, with an active resource claim and committed inputs:

```powershell
& .local/recovery310/Scripts/python.exe decomp/experiments/validation-tooling-124/runner.py validate --claim WINDOW_UUID --cache .local/cache310 --workers 2
```

This route is explicit; it does not modify the default validator or historical
frozen scripts. It adds no source credit and makes no speedup claim.
