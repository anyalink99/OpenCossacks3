# Class metadata from compiled class witnesses, second route

Versioned follow-up of [class-metadata-witness-20261130](../class-metadata-witness-20261130/README.md) (installed,
3,319 B). 133 fields (798 bytes) of Delphi class metadata of 49 classes and 6 enumerations come from accepted Pascal
declarations compiled by the pinned DCC32: InstanceSize cells (196 B), class-name ShortStrings (297 B), enumeration
TypeInfo (261 B), tkClass TypeInfo property counts (40 B) and one interface-table header pointer (4 B). No byte value
is copied from the game image; pointer fields are bound as in the first route (7 bindings).

| Part | Provenance kind | Bytes | Classes / enums |
| --- | --- | ---: | --- |
| 1. game classes without own fields, real unit names | `declared` ([declarations/](declarations)) | 170 | 24 classes in 13 units (TX*Collection, TOSW* collections/components) |
| 2. official Delphi units outside the first route's layers | `official-interface`, `upstream` | 97 + 12 | ZLib, ComObj, StdActns, WSDLIntf, Classes.TIntConst, TntStdActns |
| 3. natural game declarations of accepted layers | `accepted-layer` | 258 | 14 classes (TOSWDC_* family, EOSWContext, TXFrmTools, ...) |
| 4. enumeration TypeInfo of accepted declarations | `upstream` | 261 | TSynpasVersion, TEdgeBorder, TEdgeStyle, TAlignment, TBiDiMode, THelpType |
| record / InitTable TypeInfo | | 0 | read and gated, none passes (see below) |

## Description and producer

The description is the declaration itself. Every accepted Delphi layer of the manifest is a candidate witness group
(one per source directory, compiled with the layer's own DCC32 and library); [discover.py](discover.py) generates a
witness library per group that references the classes (`Refs[i] := Unit.TClass`) and enumerations
(`Infos[i] := TypeInfo(Unit.TEnum)`) whose names occur in the native metadata. A unit is a declaration only with one
of four provenances, re-checked at every compile by `witness.check_provenance`:

- `upstream`: its exact SHA-256 is pinned by an `upstream.json` of an accepted layer or by the Delphi 7 / 7.1
  reference manifest (official ISO and update files);
- `official-interface`: its interface section (LF-normalized) equals the official unit's (ZLib without the `.obj`
  links, ComObj with other line endings);
- `accepted-layer`: a game unit (no library unit name) whose SHA-256 the layer's manifest bundle file pins; each
  class read from it must be a natural declaration (`natural()`: no `Pad*`/`Opaque*`/`Unknown*`/`Reserved*`/
  `Native*`/offset-named members) and must not carry a library or GLScene class name;
- `declared`: a unit of [declarations/](declarations), pinned by [declarations.json](declarations.json), which also
  records the native evidence per class (VMT, parent, equal InstanceSize, RTTI or IDR unit name). Each is
  `TName = class(TParent);` in a unit named as the native unit; a class without an evidenced unit is never declared.

GLScene units (pinned GLScene archives, every unit of a `*glscene*` layer) are never declarations: the game links the
renamed OSW fork. [witness.py](witness.py) is a versioned copy of the first route's module (per-group compiler,
provenance kinds, tkRecord InitTables, EnumUnitName); [verify.py](verify.py) and [physical.py](physical.py) reuse the
accepted field producer of [editor-type-declarations-20261126](../editor-type-declarations-20261126/README.md) with
chunk prefix `class_metadata_witness_30b/`.

## Selection rule

Per class, as in the first route: unique native class with the same complete parent-name chain; native unit (RTTI,
else IDR method prefix), when known, equals the witness module; InstanceSize, class name, every non-pointer TypeInfo
and InitTable byte equal the native record in every group that compiles the class; every ancestor up to System passes
the same gate. Changes: a witness laid out in another unit than the native one is not a witness (template mirrors
in `GB*` units); a library (upstream/official) declaration in another unit still excludes the class, as before.
Enumerations need the witness module to equal the native EnumUnitName. A field is taken only when all its bytes are
unowned and lie in one opaque read; when several units declare the same class alike, the preferred provenance
(upstream, official-interface, declared, accepted-layer, then unit name) supplies it.

Counts of the run (scratch base = HEAD 0766d2c44, inventory `.local/rules/D2/inv-synth`): 579 classes witnessed,
2 mismatch, 130 only in other-named units, 1 with an unwitnessed ancestor, 446 accepted (most already owned by the
first route). Three layers do not compile as witnesses (template bodies 81 and 89, GLScene texture matrix).

## Run

```powershell
python decomp/experiments/class-metadata-witness-2-20261130/discover.py --inventory INVENTORY_DIR --check
python decomp/experiments/class-metadata-witness-2-20261130/verify.py            # installed view
python decomp/experiments/class-metadata-witness-2-20261130/verify.py --install  # once, before installation
```

`discover.py --check` recompiles about 700 candidate layers (about 2 minutes with `--workers 6`). Set
`C3_CLASS_WITNESS_STORAGE` to a short existing directory (Delphi 7 path limits). `--rows-from` and `--only` are
measurement aids and never write the selection.

## Editing

Adding `private FEditWitness: Integer;` to `TXFontCollection` in [declarations/XFont.pas](declarations/XFont.pas)
is refused until declarations.json records the new SHA-256; with it, exactly one field of 133 changes
(`XFont.TXFontCollection.instance_size`, 0x18 -> 0x1C). An interface edit of the ZLib copy and an edit of an accepted
game unit without its layer pin are refused. Full EXE, runtime and source-edit stages are pending; methods,
PropInfo records, DMT and other class bytes keep their current owners.

## Remaining class metadata (census of 9,022 B left by the first route)

721 of the 798 bytes lie in that census (the other 77 B are enumeration names and EnumUnitName bytes it did not
label); 8,301 B remain:

| Remaining | Bytes | What it needs |
| --- | ---: | --- |
| game classes without any accepted declaration (X*, OSW*, InitTables, published-field tables) | 6,949 | real class declarations of the game units (layout recovery) |
| of these: classes without own fields whose native unit is not evidenced | 413 | an owner rule for unit names (255 B TOSW*TIE, TXHash*, EOSWShader, EZipFileCRCError, ...; 158 B GLScene-named exceptions) |
| classes declared only in template units with another unit name (mirrors) | 1,234 | the declaration in a unit with the native name; only 104 B of them match apart from the unit name |
| declarations whose layout differs from the native record | 49 | corrected declarations (TZipFile, TXTracerFXPoint, TVirtualReader/Writer) |
| witnessed, not taken | 69 | System Boolean 33 B (two-step System build), TX64_Token 15 B (ancestor in another unit), subrange TLeftRight 13 B, TObjectList 4 B, GLScene-named TPFXLifeColors 4 B |

The natural-declaration gate itself costs little: without it the same run selects 21 B more (TXCastleWallCell,
declared with `Opaque04: array[0..27] of Byte`). InitTables (736 B) need complete field declarations; their pointer
cells to anonymous dynamic-array TypeInfo would additionally need a binding rule.
