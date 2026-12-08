# Class metadata from compiled class witnesses, seventy-second route (star, proved foreign access filler)

Versioned follow-up of CORE14's [class-metadata-witness-38-20261207](../class-metadata-witness-38-20261207/README.md)
(branch work/core14-38; route 38 must be installed first, and this route rebased on its fixed version): the same
witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_72a/`, measurement
variables `CW72_*`. Generators (`.local/wave13/META19/tools72/`): `mkw72.py` (skeleton), `lib72.py`, `mkdecl72a.py`,
`pins72.py`; search aids `hits72.py`, `explore72.py`, `scan72.py`, `fixtures72.py`, `measctor72.py`.

## New evidence kind: proved foreign access filler (COORDINATOR 2026-12-09)

`foreign_filler.py` (one shared module; copies for other routes: META19/tools/rule72_foreign_filler.py.txt,
rule72_foreign_filler_integration.py.txt, tests72_foreign_filler.py.txt) puts the approved rules Q-ANON17-W64-2,
W65-2 and W68-1 into code: field evidence `foreign filler` = the owner's filler form (FUnknown<OFFSET>, simplest
Integer / Word / Byte of the span) for a span whose every access by the class's own methods, unit routines and
accessors is recorded (`foreign`: va, routine, base, value) and proved to be an access to an object of a class
unrelated to the subject: typed field load, typed getter result, constructor result (class reference cell, dl = 1,
ClassCreate prologue), or the entry eax of a routine owned by a VMT slot (other holders descendants only) or by a
complete direct-caller set (no relocated reference: no event cell, no address-taken routine). Data flow per installed
routine (register copies, untaken [ebp + d] frame slots, calls clobber eax / ecx / edx). Any unproved access blocks the
span; IDR names are no proof. Known limitation: a virtual class method or a virtual stdcall method in a VMT slot would
not have Self in eax (none in the measured cases). evidence.declared_fields re-checks every recorded proof.
`suggest()` searches candidate proofs (a search aid, not evidence).

Tests (tests.py, 25 new, all on real accesses of the game image): one positive proof per form (VMT slot, caller set,
typed field, getter, constructor) and a whole proved span; refusals: an unproved access in the span, no access at all,
comment, name, a field typed TObject / Pointer / with an ancestor of the subject, a call result of unknown type, a
base that is merely not Self, an address-taken routine, a caller passing a different class, an incomplete caller set,
an event-cell routine (as VMT method and as caller-set routine), a constructor with another class reference, a class
name absent from the image.

Measured on the remaining filler candidates (2026-12-09): no class closes fully yet (untyped list / lookup results,
stack and edx parameters, joins); the coordinator's constructor-Self variant was measured (measctor72.py) and closes
none either, so it is not added. No declaration of this route uses the new kind yet; ANON18 ports it for TXProject.

## Declarations

* **XStars.TXStar** ($28): published Phi / Theta / Magnitude and FColor (+$18, TVector: route 38 form (a) block copy:
  four movsd in Assign 0x58B0EC and in the initialiser 0x58B134, which stores VectorMake(1, 1, 1, 1)). FColor's name
  is descriptive ("identifier not evidenced; role from code").

## Selection

Rebased on CORE17's fixed route 38 (work/core17-38 062a4be9d). Rediscovered on INTEG15 inventory pack 8
(route 38 not installed): 16 B = route 38's TOSWNonVisualViewer, TOSWMemoryViewer, TXColorTable (12 B) +
XStars.TXStar InstanceSize 0x58ADC4 (4 B, new; claim ef8d1fef). discover --check passed and tests 279/279 in the
LIGHT lane. Once route 38 is installed, this route's own share is 4 B.

## Naturalness-audit list (new)

* TXStar.FColor: descriptive name.

Full EXE checkpoint, source-edit and runtime stages are pending (as for every class witness route).
