// addr:     005b4620
// name:     FUN_005b4620
// signature: (none)
// body_size: 106
// callers:   FUN_005b468c, FUN_005b46a0, FUN_005b46ac, FUN_005b46e0, FUN_005b4760, FUN_005b4774, FUN_005b4788, FUN_005b479c, FUN_005b47b0, FUN_005b47f4, FUN_005b4838, FUN_005b484c, FUN_005b4860, FUN_005b4948, FUN_005b61b8, FUN_005bae28, FUN_007324dc, FUN_00732850, FUN_007328e4, FUN_00732978, FUN_00732a2c, FUN_00732bdc, FUN_00732d8c, FUN_00732ef8, FUN_00733124, FUN_00733230, FUN_007333ac, FUN_00733590, FUN_007337dc, FUN_00733828, FUN_00733b68, FUN_00733bb4, FUN_00733c28, FUN_00733ca0, FUN_00733d50, FUN_00733e7c, FUN_00733fb0, FUN_007340e4, RecordCustomWriteBuffer
// callees:   FUN_005b3dd4, FUN_005b3e48, FUN_005b4334
// ----------------------------------------------------------------------


undefined4 FUN_005b4620(int param_1,int param_2,int param_3)

{
  int *piVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  
  cVar2 = FUN_005b3e48(param_1);
  if (cVar2 == '\0') {
    uVar3 = 0;
  }
  else {
    iVar4 = FUN_005b3dd4(param_1);
    if (iVar4 < *(int *)(param_1 + 0xc) + param_3) {
      FUN_005b4334(param_1,*(int *)(param_1 + 0xc) + param_3);
    }
    iVar4 = param_3 + -1;
    if (-1 < iVar4) {
      do {
        *(undefined1 *)(*(int *)(param_1 + 8) + *(int *)(param_1 + 0xc) + iVar4) =
             *(undefined1 *)(param_2 + iVar4);
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
    *(int *)(param_1 + 0xc) = *(int *)(param_1 + 0xc) + param_3;
    piVar1 = *(int **)(param_1 + 8);
    *piVar1 = *(int *)(param_1 + 0xc) + -0xe;
    uVar3 = CONCAT31((int3)((uint)piVar1 >> 8),1);
  }
  return uVar3;
}

