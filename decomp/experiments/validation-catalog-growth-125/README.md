# Catalog acceptance growth: test-only migration

The action-family checkpoint exposed a frozen candidate-count assertion: accepting
six outside-index owners changes the default unresolved view from4933 to4927.
The corrected test validates the live default view and its limit behavior, then
uses a small independent fixture to require exclusion of accepted/frozen owners,
removal after new acceptance, explicit owner lookup and `--all` visibility.

This adapter changes one reviewed Git blob identity, `tools/test_native_catalog_cli.py`,
in a new inventory. The original tooling124 adapter, its inventory and historical
proofs are unchanged. Exact transition enforcement, all prior suites, native/ABI/
ownership proofs, input preservation and whole-image equality remain in force.
Two additional migration tests reject unreviewed test changes and verify that the
inventory differs from tooling124 in that one after-identity only.

```powershell
python decomp/experiments/validation-catalog-growth-125/runner.py validate --claim WINDOW_UUID --cache .local/cache310 --workers 2
```

The action-family preparation recipe still uses tooling124's unchanged pin
contract. This route extends its aggregate audit for the corrected test; it does
not change the accepted proof-input contract or grant a path-wide exception.
