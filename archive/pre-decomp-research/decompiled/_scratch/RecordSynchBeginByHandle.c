// addr:     00685874
// name:     RecordSynchBeginByHandle
// signature: DWS-native: procedure RecordSynchBeginByHandle(handle: Integer)
// body_size: 135
// callers:   (none)
// callees:   FUN_00733828, FUN_007c32ec, GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle, ValidatePlayerHandle
// ----------------------------------------------------------------------


/* DWS-native: procedure RecordSynchBeginByHandle(handle: Integer) */

void __stdcall RecordSynchBeginByHandle(int handle)

{
  undefined *puVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,handle);
  if (puVar1 == (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    iVar3 = ValidateGameObjectHandle(puVar1,handle);
    if (iVar3 == 0) {
      puVar1 = GetDMScriptRoot();
      iVar3 = ValidatePlayerHandle(puVar1,handle);
      if (iVar3 != 0) {
        puVar1 = GetDMScriptRoot();
        FUN_00733828(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),*(undefined4 *)(iVar3 + 0x24));
      }
    }
    else {
      uVar4 = FUN_007c32ec(iVar3);
      puVar1 = GetDMScriptRoot();
      FUN_00733828(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar4);
    }
  }
  else {
    puVar2 = GetDMScriptRoot();
    FUN_00733828(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x6c),*(undefined4 *)(puVar1 + 0x18));
  }
  return;
}

