// addr:     006489a8
// name:     GameObjectMyAddPath
// signature: DWS-native: procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float)
// body_size: 451
// callers:   (none)
// callees:   FUN_004a2188, FUN_0078e2d4, FUN_007d1e20, FUN_007d5a2c, FUN_007d9374, FUN_0084dbf4, FUN_0085ddf0, FUN_0085f618, FUN_00890d28, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject
// ----------------------------------------------------------------------


/* DWS-native: procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float) */

void __stdcall GameObjectMyAddPath(float endx,float endy,float endz)

{
  bool bVar1;
  char cVar2;
  undefined *puVar3;
  undefined4 uVar4;
  undefined *puVar5;
  int iVar6;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar4 = FUN_0078e2d4(*(undefined4 *)(puVar3 + 0xa8));
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    *(undefined4 *)(*(int *)(*(int *)(puVar3 + 0xd0) + 0xc) + 4) = uVar4;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar4 = FUN_0078e2d4(*(undefined4 *)(puVar3 + 0xa8));
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    FUN_0084dbf4(*(undefined4 *)(*(int *)(*(int *)(puVar3 + 0xd0) + 0xc) + 8),uVar4);
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    *(undefined **)(*(int *)(*(int *)(*(int *)(puVar5 + 0xd0) + 0xc) + 8) + 0x10) = puVar3;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    iVar6 = FUN_007d1e20(*(undefined4 *)(puVar3 + 0xcc));
    if (iVar6 < 1) {
      puVar3 = GetDMScriptRoot();
      puVar3 = GetCurrentExecutionTarget(puVar3);
      FUN_00890d28(*(undefined4 *)(puVar3 + 0x44),&local_18);
    }
    else {
      puVar3 = GetDMScriptRoot();
      puVar3 = GetCurrentExecutionTarget(puVar3);
      iVar6 = FUN_007d5a2c(*(undefined4 *)(puVar3 + 0xcc),iVar6 + -1);
      local_18 = *(undefined4 *)(iVar6 + 4);
      local_10 = *(undefined4 *)(iVar6 + 0xc);
    }
    local_14 = 0;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    FUN_007d9374(*(undefined4 *)(*(int *)(puVar3 + 0xd0) + 4),&local_18,&local_c);
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    iVar6 = *(int *)(*(int *)(puVar3 + 0xd0) + 0xc);
    *(undefined4 *)(iVar6 + 0x10) = local_c;
    *(undefined4 *)(iVar6 + 0x14) = local_8;
    FUN_004a2188(&local_18);
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    FUN_007d9374(*(undefined4 *)(*(int *)(puVar3 + 0xd0) + 4),&local_18,&local_c);
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    iVar6 = *(int *)(*(int *)(puVar3 + 0xd0) + 0xc);
    *(undefined4 *)(iVar6 + 0x18) = local_c;
    *(undefined4 *)(iVar6 + 0x1c) = local_8;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    cVar2 = FUN_0085ddf0(*(undefined4 *)(*(int *)(puVar3 + 0xd0) + 0xc));
    if (cVar2 != '\0') {
      puVar3 = GetDMScriptRoot();
      puVar3 = GetCurrentExecutionTarget(puVar3);
      FUN_0085f618(*(undefined4 *)(*(int *)(puVar3 + 0xd0) + 0xc));
    }
  }
  return;
}

