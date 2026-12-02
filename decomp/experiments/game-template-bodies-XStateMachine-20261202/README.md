# Source revision: TXStateMachineStack.sub_00865458 in its real unit XStateMachine

No byte credit. The accepted row 0x865458 (round 133, 169 B) moves into one revision layer whose unit is the real
XStateMachine with the real class TXStateMachineStack (see [the unit README](../../recovered/pascal-game-template-bodies-XStateMachine-20261202/README.md)).
The builder is round 133's (the same as the RealUnits revision's) with the names changed; verify.py is the RealUnits
revision's with COUNT/BYTES 1/169.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` (0x8622EC, array of
TXStateMachineStackItem, 38 B unowned) with the native name and unit, which compiled-typeinfo-tails-3-20261202 then
owns through the body's patch (whole-record rule). Every template reader of `.2` (rounds 131, 133, 136, 142) compiles
the right ordinal, but its unit is named `GB<VA>`, so DynUnitName differs and the whole-record rule refuses it.

Owner decision used: B2 of 2026-12-02 (field typed as the nearest declarable ancestor): the field at 8 holds the
stack's parser object, whose class is not declared here, and is typed TObject.
