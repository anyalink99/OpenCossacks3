// addr:     007dad44
// name:     FUN_007dad44
// signature: (none)
// body_size: 387
// callers:   TopologyCreate
// callees:   FUN_004048ec, FUN_00406270, FUN_00406d50, FUN_004aa4e4, FUN_007d9c20, FUN_007db364, FUN_0089dd0c, _System_IsClass
// ----------------------------------------------------------------------


void FUN_007dad44(int param_1,char param_2,undefined4 param_3,int param_4,int param_5)

{
  bool bVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  undefined *extraout_ECX;
  undefined *obj;
  int iVar5;
  int *in_FS_OFFSET;
  undefined1 *puStackY_3c;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined1 local_28 [12];
  undefined1 local_1c [4];
  int local_10;
  
  iVar4 = 4;
  do {
    iVar4 = iVar4 + -1;
  } while (iVar4 != 0);
  LOCK();
  obj = (undefined *)0x0;
  UNLOCK();
  if (param_2 != '\0') {
    puStack_2c = (undefined1 *)0x7dad65;
    param_1 = FUN_004048ec();
    obj = extraout_ECX;
  }
  puStack_30 = &LAB_007daec7;
  puStack_34 = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&puStack_34;
  *(undefined4 *)(param_1 + 0xc) = 0xf;
  *(undefined4 *)(param_1 + 0x10) = 0xf;
  *(undefined4 *)(param_1 + 0x14) = 0;
  *(undefined4 *)(param_1 + 0x18) = 0x5a;
  *(undefined4 *)(param_1 + 0x1c) = 0x46;
  *(undefined4 *)(param_1 + 0x28) = 7;
  *(undefined4 *)(param_1 + 0x2c) = 0;
  *(undefined4 *)(param_1 + 0x30) = 0;
  *(undefined4 *)(param_1 + 0x34) = 0xffffffff;
  puStack_2c = &stack0xfffffffc;
  FUN_007db364(param_1,param_5,param_4);
  if (-1 < param_5 + -1) {
    local_10 = param_5;
    iVar4 = 0;
    do {
      if (-1 < param_4 + -1) {
        iVar2 = 0;
        iVar5 = param_4;
        do {
          *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x44) + iVar4 * 4) + iVar2 * 4) = 0xffffffff;
          *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x48) + iVar4 * 4) + iVar2 * 4) = 0xffffffff;
          *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x50) + iVar4 * 4) + iVar2 * 8) = 0xffffffff;
          *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x50) + iVar4 * 4) + 4 + iVar2 * 8) =
               0xffffffff;
          iVar2 = iVar2 + 1;
          iVar5 = iVar5 + -1;
        } while (iVar5 != 0);
      }
      iVar4 = iVar4 + 1;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  puStackY_3c = (undefined1 *)0x7dae2d;
  FUN_00406d50(param_1 + 0x4c,&DAT_007d9ed8,1,0);
  uVar3 = FUN_0089dd0c(&PTR_FUN_0089d228,1);
  *(undefined4 *)(param_1 + 0x38) = uVar3;
  uVar3 = FUN_0089dd0c(&PTR_FUN_0089d228,1);
  *(undefined4 *)(param_1 + 0x3c) = uVar3;
  iVar4 = FUN_004aa4e4(&PTR_FUN_004a8da8,1);
  *(int *)(param_1 + 0x40) = iVar4;
  *(undefined1 *)(iVar4 + 0x19) = 0;
  bVar1 = _System_IsClass(obj,&DAT_007d7108);
  if (bVar1) {
    *(undefined **)(param_1 + 0x14) = obj;
    FUN_007d9c20(obj,*(undefined4 *)(param_1 + 0x18),6,local_1c);
    puStackY_3c = local_28;
    FUN_007d9c20(*(undefined4 *)(param_1 + 0x14),*(undefined4 *)(param_1 + 0x1c),6);
    *(undefined4 *)(param_1 + 0x20) = 0;
    *(undefined4 *)(param_1 + 0x24) = 1;
  }
  *in_FS_OFFSET = (int)puStackY_3c;
  puStack_34 = &LAB_007daece;
  FUN_00406270(local_28,&DAT_007d7078,2);
  return;
}

