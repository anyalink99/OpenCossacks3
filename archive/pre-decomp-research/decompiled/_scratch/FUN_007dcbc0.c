// addr:     007dcbc0
// name:     FUN_007dcbc0
// signature: (none)
// body_size: 419
// callers:   FUN_00714940, FUN_007160b8, TopologyBuild
// callees:   FUN_00406b7c, FUN_00406d50, FUN_007daff8, FUN_007db07c, FUN_007dc66c, FUN_007dc710, FUN_007dcdf0, FUN_007dd27c, FUN_007dd574, FUN_007ddd78, FUN_007dde58
// ----------------------------------------------------------------------


void FUN_007dcbc0(int param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int local_24;
  
  iVar4 = *(int *)(*(int *)(param_1 + 0x14) + 0x54);
  uVar1 = *(undefined4 *)(iVar4 + 0x14);
  *(undefined4 *)(iVar4 + 0x14) = *(undefined4 *)(param_1 + 0x18);
  FUN_00406d50(param_1 + 0x4c,&DAT_007d9ed8,1,0);
  local_24 = *(int *)(param_1 + 4);
  if (-1 < local_24 + -1) {
    iVar4 = 0;
    do {
      iVar2 = *(int *)(param_1 + 8);
      if (-1 < iVar2 + -1) {
        iVar3 = 0;
        do {
          FUN_007daff8(param_1,iVar4,iVar3,0xffffffff);
          FUN_007db07c(param_1,iVar4,iVar3,0xffffffff);
          *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x50) + iVar4 * 4) + iVar3 * 8) = 0xffffffff;
          *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x50) + iVar4 * 4) + 4 + iVar3 * 8) =
               0xffffffff;
          iVar3 = iVar3 + 1;
          iVar2 = iVar2 + -1;
        } while (iVar2 != 0);
      }
      iVar4 = iVar4 + 1;
      local_24 = local_24 + -1;
    } while (local_24 != 0);
  }
  *(undefined4 *)(param_1 + 0x34) = 0xffffffff;
  FUN_007dcdf0(param_1,0,0,*(int *)(param_1 + 8) + -1,*(int *)(param_1 + 4) + -1);
  FUN_007dd27c(param_1,0,0,*(int *)(param_1 + 8) + -1,*(int *)(param_1 + 4) + -1);
  FUN_007dd574(param_1);
  FUN_007ddd78(param_1);
  FUN_007dde58(param_1,1);
  local_24 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
  if (-1 < local_24) {
    local_24 = local_24 + 1;
    iVar4 = 0;
    do {
      iVar2 = *(int *)(*(int *)(param_1 + 0x4c) + iVar4 * 4);
      *(undefined4 *)(iVar2 + 0x38) = 0x7fffffff;
      *(undefined4 *)(iVar2 + 0x3c) = 0x80000001;
      *(undefined4 *)(iVar2 + 0x40) = 0x7fffffff;
      *(undefined4 *)(iVar2 + 0x44) = 0x80000001;
      iVar4 = iVar4 + 1;
      local_24 = local_24 + -1;
    } while (local_24 != 0);
  }
  FUN_007dc66c(param_1,0,0,*(int *)(param_1 + 8) + -1,*(int *)(param_1 + 4) + -1);
  FUN_007dc710(param_1);
  *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x14) + 0x54) + 0x14) = uVar1;
  return;
}

