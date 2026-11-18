# Delphi list action collections

Fourteen ListActns routines contribute 985 unique source bytes, including 974
outside the historical index. The layer covers item assignment, construction
and display names, indexed lookups, comparison and sorting, action target
execution, static string access and updates to the linked control.

The [proof](proof.json) checks the native VMT slots and the published
`SortType` setter. The setter and the public sort method bind the same
relocated comparator. The constructor and managed cleanup use the established
full CFG profiles. The destructor calls the existing `FreeAndNil` binding
before invoking the inherited destructor. The existing collection owns the
items and the link borrows its client. VCL metadata, notifications and the
window control implementations remain dependencies of the surrounding unit.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/list-action-collections-20261118/verify.py
```

The verifier compiles the pinned Delphi carrier and stores source, DLL, MAP,
compiler log and proof in `.local/list-action-collections`. For an intentional
edit, isolate the carrier and layer, refresh the proof and build the full EXE
as described in [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture
can exercise case-sensitive sorting, static list updates and selection
propagation. Source-edit, fixture and engine runtime checks are pending.
