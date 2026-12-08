# Class metadata from compiled class witnesses, sixty-seventh route (workshop item record, Int64 argument form)

Versioned follow-up of ANON17's [class-metadata-witness-66-20261208](../class-metadata-witness-66-20261208/README.md):
the same witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_67a/`,
measurement variables `CW67_*`. The route contains the declarations of routes 61-66 and must be installed after them.
Skeleton and declarations: ANON17 lab scripts (C:/Temp/w14-ANON17-lab) `w67/mkw67.py`, `w67/lib67.py`,
`w67/mkdecl67a.py`, `w67/pins67.py`.

## Rule extension (COORDINATOR 2026-12-08, Q-ANON17-W66-1)

**Int64 argument (typed-parameter form).** A code item of kind `int64 argument` evidences an 8-aligned Int64 field
when straight-line code copies its two dwords (+0 low, +4 high; through registers and ebp/esp stack temporaries) into
exactly the two argument pushes (`push high`, `push low`) of one direct call whose native address binds to exactly one
accepted routine declaration with exactly one by-value Int64 parameter. The overload binding is
`routine_params67` (a copy of CORE16's route-40 `routine_params40`, overloads by address, over `routine_params67a` =
CORE14's route-38 `routine_params38`). The base register must hold Self by `self_base67`: route 34's `self_base` whose
epilogue also admits the frame restore `mov esp, ebp` (logged rule extension Q-ANON17-W67-1; any other write of the
Self register is still refused). Tests `67: ...`: the accepted case (TOSWModDat.FPublishedfileid into
`SysUtils.IntToStr(Int64)` 0x40C928) and five refusals by patched native code: halves into different calls, swapped
push order, a call bound to `IntToStr(Integer)` 0x40C758, an Integer field over the two dwords, and an epilogue restore
that writes the Self register.

## Declarations

* **OSWMod.TOSWModDat** ($60, parent TObject; unit from the TypeInfo records of its unnamed IDR segment, Q-META12-1;
  new declaration unit): the workshop item record. Field names are F + the keys that its save routine 0x8944C0 writes
  (identifier case not evidenced): FPublishedfileid / FOwnersteamid (Int64, int64 argument form), FCreatorappid,
  FConsumerappid, FTimecreated, FTimeupdated, FVisibility, FFilesize, FPreviewfilesize, FFiletype (Integer key
  writer), FBanned, FAcceptedforuse (Boolean key writer), FContentfolder, FPreviewfile, FTitle, FDescription,
  FMetadata, FFilename, FUrl (InitTable Strings), FTags (TStringList: the constructor creates it, the save routine
  writes its CommaText). FVersion (+4, String) is descriptive: the constructor assigns 'Version 1.0'; it is not saved.
