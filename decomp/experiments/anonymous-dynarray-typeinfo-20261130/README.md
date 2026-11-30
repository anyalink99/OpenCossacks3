# Local anonymous dynamic-array TypeInfo from the compiler (`.NN` records)

A local `array of T` makes Delphi 7 emit a TypeInfo record in front of the routine that declares it:

| Field | Bytes |
| --- | ---: |
| PPTypeInfo self cell | 4 |
| kind 17 (tkDynArray) | 1 |
| name `.NN` | 1 + n |
| elSize | 4 |
| elType | 4 |
| varType | 4 |
| elType2 | 4 |
| DynUnitName | 1 + u |

The name is the unit's running anonymous-type ordinal, written with its digits reversed (`.01` is 10), so a
recovered unit reproduces it only if it declares the unit's types in the original order. This family owns the
records that a fresh compile of an accepted reading layer reproduces byte for byte, together with the code
fill around them.

| Unit | Witness layer | Records | Record bytes | Code fill | Total |
| --- | --- | ---: | ---: | ---: | ---: |
| XDScriptSteamAPP | game-template-bodies-SteamAPP-20261130 (source revision) | 143 | 6,045 | 486 | 6,531 |
| SysUtils | sysutils-bool-and-exception-display-20261120 | 2 | 68 | 0 | 68 |
| Classes | classes-property-and-reader-20261120 | 1 | 33 | 0 | 33 |
| ComCtrls | vcl-listview-notify-20261120 | 2 | 68 | 4 | 72 |
| ComCtrls | stock-comctrls-header-tabs-toolbar-20261124-official-vcl-130 | 1 | 34 | 2 | 36 |
| IdStackWindows | delphi-indy-service-lookups-20261121-01 | 1 | 39 | 4 | 43 |
| IdGlobal | delphi-indy-stack-global-lifecycle-20261121-01-lifecycle | 2 | 67 | 0 | 67 |
| **total** | | **152** | **6,354** | **496** | **6,850** |

XDScriptSteamAPP covers slots 0..142 with slot 80 included; slots 143 and 144 are not covered. Its names
are reproducible only after the source revision game-template-bodies-SteamAPP-20261130, which declares the
unit's class and puts all adapters in one unit. The stock units' accepted layers already compile to the
native names. Wave 5's measurement had recompiled other readers of them, or used a compile that is not the
round's.

## Derivation ([witness.py](witness.py), [declare.py](declare.py))

* **Witness compile.** The reading layer is compiled fresh with the accepted carrier compile
  (`save-replay-38/carrier_compile.py`, `compile_pascal`) and the layer's own pinned compiler, libraries and
  sources.
* **It is the round's compile.** Each reader row's compiled body must hash to its link proof's
  `compiled_sha256` at its `compiled_va`.
* **Pairing.** The reader's link-proof patch on the native self cell gives the compiled record.
* **Comparison.** The compiled record must equal the native record byte for byte: the name `.NN`, elSize,
  varType and DynUnitName. The self cells are the exception, since each holds its own record address.
* **Element types.** elType and elType2 are nil, or the self cell of a named TypeInfo record. In the second
  case the native image must hold exactly one record of that kind and name behind a self cell, and the
  value is that cell. The bound cells are String (0x401118), Integer and TComponent.
* **Code fill.** When the reader starts right after the record, the fill between them must be identical.
  The same holds for the fill between the preceding row of the layer and the record.
* **records.json** is that witness output. verify.py re-derives it and requires equality.
* **declare.py** lays the values out in the TypInfo.pas layout. The self cell is emitted as
  `dd <cell>+4`. A field that crosses a chunk boundary is selected in two parts. One case: the DynUnitName
  of `.201` (slot 99) at 0x70101A.

No value is taken from the native image. The native bytes are only compared.

## Why the names now match

`.NN` is a per-unit counter. A compiler measurement (scratch fixtures, `.local/wave6/ANON/tools/oracle.py`)
shows what moves it:

* **These take one ordinal each:**
  * every class declaration, in the interface or the implementation;
  * every local dynamic array or local record type;
  * an interface `var` of an anonymous record or dynamic-array type;
  * entering the implementation section.
* **These take none:**
  * named types;
  * static arrays and sets;
  * method-pointer types;
  * open array parameters;
  * record fields.

The native unit declares exactly one class, TSteamCallbacksManager (its tkClass TypeInfo is the only one
with unit XDScriptSteamAPP). Its adapters' arrays are numbered `.3`..`.147`, so slot s gets `.(s+3)`.
The earlier split sources declared no class and numbered from `.2`.

## Checks run on a scratch copy (`C:/Temp/anon/s`, base = working tree 20:17 plus the revision round)

* `verify.py --install`:
  * pins;
  * witness re-derivation of all 152 records;
  * native values;
  * the accepted editor-type-declarations verifier, which inverts every selected byte, reassembles each
    affected chunk with NASM and requires the native chunk;
  * install of the chunk rewrites, rows and proof.json, and the manifest pack;
  * the adapter's `owners()` total.
* `discover.py INV --check` reproduces records.json, selection.json and recovery-targets.json.
* The negative tests (`.local/wave6/ANON/tools/tests.py`) refuse each of these:
  * a record name changed in records.json (`.3` to `.2`);
  * a unit name changed;
  * a fill byte changed;
  * the revision source reverted to the old split layer (the witness compile is then not the round's
    compile);
  * an edited pinned file.

## Not covered

* Slots 143 and 144 (`.146`, `.147`): their rows stay in the earlier layers, because a revised layer must
  keep at least one row. Those layers' sources do not reproduce the names.
* `.148` (TSteamCallbacksManager method 0x70444C, round 270) and `.149` (0x705024, round 277). They become
  reproducible when both methods move into the XDScriptSteamAPP unit after the adapters, by a further source
  revision. No anonymous type lies between them in the native unit.
* Other units: see the survey in `.local/wave6/ANON/README.md`.
