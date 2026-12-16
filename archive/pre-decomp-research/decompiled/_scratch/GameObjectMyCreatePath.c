// addr:     00648834
// name:     GameObjectMyCreatePath
// signature: DWS-native: procedure GameObjectMyCreatePath(startx: Float; starty: Float; startz: Float; endx: Float; endy: Float; endz: Float)
// body_size: 370
// callers:   (none)
// callees:   FUN_004a2188, FUN_0078e2d4, FUN_007d9374, FUN_0084dbf4, FUN_0085ddf0, FUN_0085f618, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject
// ----------------------------------------------------------------------


/* DWS-native: procedure GameObjectMyCreatePath(startx: Float; starty: Float; startz: Float; endx:
   Float; endy: Float; endz: Float) */

void __stdcall
GameObjectMyCreatePath(float startx,float starty,float startz,float endx,float endy,float endz)

{
  int iVar1;
  bool bVar2;
  char cVar3;
  undefined *puVar4;
  undefined4 uVar5;
  undefined *puVar6;
  undefined1 local_18 [12];
  undefined4 local_c;
  undefined4 local_8;
  
  puVar4 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar4);
  if (bVar2) {
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    uVar5 = FUN_0078e2d4(*(undefined4 *)(puVar4 + 0xa8));
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0xd0) + 0xc) + 4) = uVar5;
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    uVar5 = FUN_0078e2d4(*(undefined4 *)(puVar4 + 0xa8));
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    FUN_0084dbf4(*(undefined4 *)(*(int *)(*(int *)(puVar4 + 0xd0) + 0xc) + 8),uVar5);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    puVar6 = GetDMScriptRoot();
    puVar6 = GetCurrentExecutionTarget(puVar6);
    *(undefined **)(*(int *)(*(int *)(*(int *)(puVar6 + 0xd0) + 0xc) + 8) + 0x10) = puVar4;
    FUN_004a2188(local_18);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    FUN_007d9374(*(undefined4 *)(*(int *)(puVar4 + 0xd0) + 4),local_18,&local_c);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    iVar1 = *(int *)(*(int *)(puVar4 + 0xd0) + 0xc);
    *(undefined4 *)(iVar1 + 0x10) = local_c;
    *(undefined4 *)(iVar1 + 0x14) = local_8;
    FUN_004a2188(local_18);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    FUN_007d9374(*(undefined4 *)(*(int *)(puVar4 + 0xd0) + 4),local_18,&local_c);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    iVar1 = *(int *)(*(int *)(puVar4 + 0xd0) + 0xc);
    *(undefined4 *)(iVar1 + 0x18) = local_c;
    *(undefined4 *)(iVar1 + 0x1c) = local_8;
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    cVar3 = FUN_0085ddf0(*(undefined4 *)(*(int *)(puVar4 + 0xd0) + 0xc));
    if (cVar3 != '\0') {
      puVar4 = GetDMScriptRoot();
      puVar4 = GetCurrentExecutionTarget(puVar4);
      FUN_0085f618(*(undefined4 *)(*(int *)(puVar4 + 0xd0) + 0xc));
    }
  }
  return;
}

