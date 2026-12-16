// addr:     0064b04c
// name:     GameObjectMyExecuteState
// signature: DWS-native: procedure GameObjectMyExecuteState(const state: String)
// body_size: 84
// callers:   (none)
// callees:   FUN_00405498, FUN_007ca310, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: procedure GameObjectMyExecuteState(const state: String) */

void __stdcall GameObjectMyExecuteState(char *state)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0064b0a0;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_00405498(&local_8,state);
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007ca310(puVar2,local_8);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0064b0a7;
  puStack_10 = (undefined1 *)0x64b09f;
  _System_LStrClr(&local_8);
  return;
}

