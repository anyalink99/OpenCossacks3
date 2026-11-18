# Delphi static list action ownership

Three editable constructors in Classes and ListActns contribute 231
source bytes, including 95 outside the historical index.
`TOwnedCollection.Create` establishes the owner, `TListControlItems.Create`
initializes sorting policy, and `TStaticListAction.Create` creates and
associates its collection.

The [proof](proof.json) checks the complete Delphi constructor frames,
class sizes and inheritance, static constructor call chain and the
virtual item-class factory. All three bodies pass relocation and exact
replay. The action owns its collection and the collection owns its items.
The collection borrows the owner pointer. Allocation, metadata and the
underlying native VCL runtime remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/list-action-ownership-20261118/verify.py
```

[ListOwnershipProbe](../../recovered/pascal-list-ownership/ListOwnershipProbe.dpr)
builds Classes and ListActns from the pinned Pascal sources. The verifier
archives source, MAP, DLL, compiler log and proof in
`.local/list-action-ownership`. For an intentional edit, isolate the
source and layer, refresh the constructor proof, then build the full
EXE through [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture
can exercise subclass item factories and destruction. Source-edit,
fixture and engine runtime checks are pending.
