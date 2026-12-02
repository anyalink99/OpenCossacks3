# Initialized DATA globals, batch 7: System unit objects from a fresh compile of the System source layer

Batch 7 of the initialized-globals families. It is [batch 5](../initialized-globals-5-20261202/README.md)
(named DATA objects of their real declaring unit, values from a fresh DCC32 compile of the installed layer that
reads them, the compiled-data-values-20261130 route) applied to the one installed reader layer that batch 5's
plan could not compile: the editable System unit `pascal-system-source` (profile `d7-system-unit-source-v1`,
modules delphi-system-*-20261121/22). Its discover/data/physical/verify modules are batch 5's with the batch
name and chunk prefix `initialized_globals_7_01/` substituted; plan.py differs in exactly three places:

1. `layers(manifest)`: the installed `recovered_pascal` layers with profile `d7-system-unit-source-v1` (their
   settings are equal, so they form one layer key, as in compiled-typeinfo-tails' `layers`).
2. `compile_layer(settings, scratch)`: the layer's own accepted producer
   `decomp/toolchain/c3/d7_system_compile.py` (`compile_pascal`: System.pas, SysInit.pas, getmem.inc and
   D7SystemProbe.dpr with the shipped RTL makefile flags and `-GD`) in a fresh workspace; the pinned sources are
   copied, every compiler/support/library input is hash-checked in place by the producer. It returns the
   D7SystemProbe.dll image and its detailed MAP, the same pair batch 5 uses.
3. `resolve_address`: no `object` / `class` binding. A relocated cell binds only through the layer's own pinned
   patches/entries (`patch`/`entry`) or into the object itself (`rel`); nothing records an owner of another
   family's cell (wave 11 rule). (None of the selected objects holds a pointer.)

The pairing is unchanged: a pinned non-relative link-proof patch of an installed System body whose compiled
target is the start of a public of the compiled `.data` segment names the object; its extent runs to the next
public; `dep_<VA>` publics never name an object (System has none). Every field is a maximal run of unowned bytes
of that object whose compiled bytes equal the native bytes.

## What this batch owns

See INTEGRATION.md for the numbers on the proof base. The objects are System's implementation typed constants

```pascal
  errCaption: array[0..5] of Char = 'Error'#0;                          // read by WriteErrorMessage
  runErrMsg: array[0..29] of Char = 'Runtime error     at 00000000'#0;  // read by MakeErrorMessage, WriteErrorMessage
```

each with the two bytes of DATA fill (`8B C0`) up to the next public, exactly as the compiled D7SystemProbe.dll
lays them out (DATA+0x54 and +0x5C there, 0x8F207C and 0x8F2084 natively; the reads are the pinned patches of
WriteErrorMessage 0x4051D8 and MakeErrorMessage 0x40514C).

## Not covered

* System DATA cells that no installed System body reads (0x8F201C, 0x8F2028, 0x8F2030, 0x8F20C8): their only
  readers are template layers through `dep_<VA>` stand-ins, or none.
* Source-edit and runtime stages are pending; the full-EXE checkpoint is pending.
