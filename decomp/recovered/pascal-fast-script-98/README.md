# PFX manager binding propagation

Twenty-one complete Pascal bodies /1,079 unique indexed bytes implement a connected
PFX manager collection/item binding family. All matched on the first source attempt.
These are editable borrowed views, installed through the fixed-address mixed build.

`TPfxCollectionView.ItemAt` returns nil for a negative/out-of-range index and a
borrowed collection item otherwise. Its ten `SetBinding0..9` methods update the
stored 32-bit service reference only when changed, then notify every item in order.
`TPfxItemView.SetCommon` dispatches the common service reference to one of nine
manager kinds. The nine `SetBinding1..9` methods forward only for their matching
kind; other kinds remain untouched. Neutral binding names intentionally avoid
claiming a more specific object/resource type than the inspected native contract.

These views inherit pinned Classes layouts: item prefix12, Name+0C, Backend+10;
collection prefix24, Active+18 and binding references+1C..40. Name is native-owned
AnsiString storage, never assigned by these bodies. The native collection owns its
items. All backend/service references are borrowed. Do not allocate, copy, finalize
or free these declarations as owning object types. The unchecked backend calls
retain the original lifetime preconditions.

The 21 installed bodies now come from Pascal, including direct source calls between
collection and item methods. Classes Count/GetItem, manager kind detection0075F3C0
and 18 backend services remain explicit native boundaries. Their compiler anchors
are uninstalled and receive zero source credit. Constructors, destruction, name
lookup, type changes and parser serialization are outside this increment. The next
step is extending the connected name/type/resource dispatch family with independent
RTTI or managed-string contracts; no opaque byte containers are introduced.

Reproduce strict proof with configured Python through shared claim/run:

```powershell
python decomp/experiments/fast-script-98/verify.py
```

Full source, MAP, compiler log, native/compiled CFG and exact address replay are
preserved by the verifier. The current user explicitly prioritized fast exact
source recovery with minimal test/validation work. No bespoke behavior fixture,
full-image edit demonstration, native game execution or cold historical validation
was run for this family. Those remain pending and are not represented as passed.
The parent integration task performs any common full build for the assembled batch.
This is a recovered/integrated source increment, not a behavior-complete subsystem.
