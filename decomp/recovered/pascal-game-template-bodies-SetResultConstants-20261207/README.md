# GB008649F8 set constants (source revision, no byte credit)

`GB008649F8.pas` holds round 88's routine 0x8649F8 (`function sub_008649F8: TS`, TS = set of 0..31) with its three
set constants as set literals instead of `dep_<VA>` variables. Eliminated dependencies: the data stand-ins
`dep_00864A30/34/38`. Remaining boundaries: the two Boolean methods `dep_00864A80`/`dep_00864A3C` (unidentified
class). Behavior and source-edit tests: pending.
