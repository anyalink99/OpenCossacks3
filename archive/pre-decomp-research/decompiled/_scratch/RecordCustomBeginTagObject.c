// addr:     00685c6c
// name:     RecordCustomBeginTagObject
// signature: DWS-native: function RecordCustomBeginTagObject(const taghnd: Integer; const state: String): Boolean
// body_size: 198
// callers:   (none)
// callees:   FUN_007060d8, FUN_00706180, FUN_00733590, FUN_007c32ec, FUN_00863c3c, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function RecordCustomBeginTagObject(const taghnd: Integer; const state: String):
   Boolean */

bool __stdcall RecordCustomBeginTagObject(int taghnd,char *state)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 in_ECX;
  undefined1 local_5;
  
  local_5 = (undefined1)((uint)in_ECX >> 0x18);
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,taghnd);
  if (iVar2 == 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = ValidateGameObjectHandle(puVar1,taghnd);
    if (iVar2 == 0) {
      puVar1 = GetDMScriptRoot();
      iVar2 = FUN_00706180(puVar1,taghnd);
      if (iVar2 == 0) {
        local_5 = 0;
      }
      else {
        uVar4 = *(undefined4 *)(iVar2 + 0x24);
        uVar3 = FUN_00863c3c(uVar4,state);
        puVar1 = GetDMScriptRoot();
        FUN_00733590(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar4,uVar3);
      }
    }
    else {
      uVar4 = FUN_007c32ec(iVar2);
      uVar4 = FUN_00863c3c(uVar4,state);
      uVar3 = FUN_007c32ec(iVar2);
      puVar1 = GetDMScriptRoot();
      FUN_00733590(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar3,uVar4);
    }
  }
  else {
    uVar4 = *(undefined4 *)(iVar2 + 0x18);
    uVar3 = FUN_00863c3c(uVar4,state);
    puVar1 = GetDMScriptRoot();
    local_5 = FUN_00733590(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar4,uVar3);
  }
  return (bool)local_5;
}

