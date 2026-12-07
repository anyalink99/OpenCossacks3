# Class metadata from compiled class witnesses, fortieth route (sound managers, XML-named data classes)

Versioned follow-up of [class-metadata-witness-32-20261206](../class-metadata-witness-32-20261206/README.md): the same
witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_40a/`, measurement
variables `CW40_*`. Skeleton: `.local/wave13/META15W/tools/mkw40.py`; declarations: `mkdecl40a.py`, `mkdecl40b.py`,
`mkdecl40c.py`; `mk40.sh` rebuilds the directory; helpers `.local/wave13/META15W/tools/m15lib.py`,
`.local/wave13/META19/tools/m19lib28.py`, `.local/wave13/META13/tools/m13lib.py`.

Every gate, rule and test of the thirty-second route is kept unchanged. Every field is evidenced by installed code
(own methods, unit routines, PACKAGE segment routines, V4 descendant methods); names come from the GLScene
counterparts, from the XML attribute literals that the load / save routines pair with the field, or are descriptive
(identifier not evidenced; the declarations.json evidence says so). Constructor-only fields are named FTag, as the
installed routes do (TXDecalInfo +$08, TXCell +$1C). Twelve declared classes:

* batch a (sound): **OSWSMFMOD.TOSWFMODSample** (PACKAGE segment of OSWSMFMOD), **OSWSMFMOD.TOSWSMFMOD** (PACKAGEINFO
  unit OSWSMFMOD; FActivated, FEAXCapable as in GLScene's TGLSMFMOD), **OSWSMOpenAL.TOSWOpenALSample**,
  **OSWSMOpenAL.TOSWSMOpenAL** (flags evidenced by DoActivate: AL_EXT_vorbis, the Ogg DLL loaders, EAX 2.0, the
  streaming threshold 5 MB). New units OSWSMFMOD and OSWSMOpenAL.
* batch b (XML attribute names): **XTrigger.TXTrigger** (TXTriggerEvents.FOwner amended to TXTrigger),
  **XShaderLOD.TXShaderLOD** (new unit), **TXTracerFXLifePreset**, **TXRiverDecalSubset**, **TXTransitionDecalInfo**.
* batch c: **TXCastleBlock**, **TXStaticColorTables** (META14 missing-evidence list), **XQueryMachine.TXQuery**
  (TXResults.FOwner amended to TXQuery).

## Selection

48 bytes: the twelve InstanceSize cells (0x56D76C, 0x56D7D4, 0x570ADC, 0x570B48, 0x54638C, 0x5845A8, 0x5E076C,
0x7284F0, 0x805C48, 0x805EF8, 0x85F938, 0x88166C), measured on C:/Temp/w14-META14-inv/inv-w32 (guarded inventory v7).
Shared claim m15w40 (76e76778-748e-4b56-9884-7a75169d3c19).

## Not taken

The CORE14 core classes (witness 33..39). TXLensFlareData (three constructor-only fields; only one can be FTag),
TXExecutedEvent (constructor-only arguments, roles not traced), TX64_Linker and the TX64 group (need the 57-byte
TX64_Command element record), TXShaderPoolItem and TOSWInstancePoolCollection (no unit evidence), behaviour classes
(event method-pointer types not evidenced), OSWMod classes (Int64 dword pairs), TDSPasToken (no PACKAGE class in its
segment). TXResult follows in the forty-first route.
