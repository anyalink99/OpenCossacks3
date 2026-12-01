# Anonymous dynamic-array TypeInfo, third version: records of rows a source revision kept (keep-one rule)

Owner decision 2026-12-01 ("keep-one rule for duplicate anonymous `.NN` types"). Versioned copy of
[anonymous-dynarray-typeinfo-20261130](../anonymous-dynarray-typeinfo-20261130/README.md) (installed): same record
layout ([declare.py](declare.py), unchanged), same producer and replay (editor-type-declarations), chunk prefix
`anonymous_dynarray_typeinfo_31a/`.

## Why the first version leaves these records

The XDScriptSteamAPP source revision compiles all 145 callback adapters in their real unit (its DPR keeps all of
them), but `tools/recovery_source_revision.py` requires a revised layer to keep at least one row. Two adapters
therefore stay rows of their old layers: OnCallback143 (game-template-bodies-SteamEventRecords-20261124, 0x703654)
and OnCallback144 (game-template-bodies-SteamEvents-20261124, 0x703770). Their records `.146` (0x703628) and `.147`
(0x703744) are read only by those kept rows. The old layers name other units, so their own compile gives other
names (`.18`, `.127`); the first version, which reads a record through its reader's own layer compile, cannot
witness them.

## Witness ([witness.py](witness.py) `describe_kept`)

For each such record:

1. the kept row's layer is compiled freshly with the accepted carrier compile and must be its round's compile
   (compiled_sha256 at compiled_va);
2. the revision layer is compiled freshly and must be its round's compile (every one of its rows);
3. the kept row's MAP symbol (`XDScriptSteamAPP.OnCallback143/144`) is unique in the revision compile's detailed
   MAP, and the routine there has the kept row's compiled bytes with every link-proof patch masked;
4. the record that the kept row reads (its link-proof patches on the native self cell) is read at the same patch
   offsets in the revision routine; that compiled record must equal the native one as in the first version
   (`.NN`, elSize, varType, DynUnitName, element types nil or bound by unique name, code fill to the routine, head
   fill after the preceding revision row).

The duplicate (the routine compiled in both layers) is kept once as code (the accepted kept row) and once as the
source of its record (the revision compile). Nothing is copied from the native image.

[discover.py](discover.py) selects records whose only readers are rows of non-revision layers in a unit of the
revision, all bytes unowned. Run: `python discover.py INVENTORY_DIR [--check]`, `python verify.py [--install]`.
Full EXE, runtime and source-edit stages are pending.
