# Optional module: anonymous TypeInfo records from the pinned library DCUs (rule candidate)

Needs an owner decision. Same family as
[compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md) (its pinned elements.py,
version 1's plan.py and describe.py, the accepted type emitter; chunk prefix `compiled_typeinfo_tails_31b/`), with
one relaxation of the element witness (`library=True`):

* the unit of an anonymous enumeration or dynamic array may also be a library DCU of the layer
  (`decomp/recovered/tools/Delphi7/lib/<Unit>.DCU`, pinned with the compiler), not only a unit compiled from a
  Pascal source of the layer;
* a static array or record may also be reached from an outer record that the layer pairs by a pinned patch or a
  unique name, not only from one declared in its sources.

Everything else is version 2: the outer record pairing, the same name (`.NN`), the whole-record rule, the fresh
compile witness, the native comparison.

## Why it is a separate decision

Version 1 (installed) already models named records whose TypeInfo the layer's image takes from a library DCU (for
example TOwnerDrawState from Windows.dcu through StdCtrls' alias, and TFormatSettings from SysUtils.dcu through
a template's patch). Version 2 refuses the anonymous records behind them, so that every anonymous record comes
from a unit compiled from source. The records here are therefore not from a natural source of the project but from
Borland's DCUs, which are the same binary inputs the game was linked with (the source of Windows.pas and
SysUtils.pas exists, but no installed layer that compiles them from source links these types).

## What it would own (scratch s4 after version 2; scratch s3: guarded inventory +279 B)

| Record | Layer | Bytes |
| --- | --- | ---: |
| Windows `.1` (TOwnerDrawState's enumeration odSelected..odComboBoxEdit, unit name Windows) | pascal-commctl (StdCtrls.pas from source aliases Windows.TOwnerDrawState; Windows.dcu) | 175 |
| TOwnerDrawState's CompType | same | 4 |
| SysUtils `.24`, `.34`, `.44`, `.54` (TFormatSettings' ShortMonthNames, LongMonthNames, ShortDayNames, LongDayNames: array of string) | game-template-bodies-276-20261123 (patch of the TFormatSettings global's finalization; SysUtils.dcu) | 84 |
| TFormatSettings' field types 7..10 | same | 16 |
| **total** | 2 layers, 7 records | **279** |

Full EXE checkpoint, source-edit and runtime stages are pending.
