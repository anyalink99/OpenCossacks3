// addr:     007dc710
// name:     FUN_007dc710
// signature: (none)
// body_size: 362
// callers:   FUN_007dcbc0, FUN_007de2c0
// callees:   FUN_00406b7c, FUN_004a96c4, FUN_004aa56c, FUN_004aa618
// ----------------------------------------------------------------------


void FUN_007dc710(int param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 local_24;
  undefined4 uStack_20;
  undefined4 uStack_18;
  undefined4 local_14;
  undefined4 uStack_10;
  
  iVar3 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
  iVar5 = iVar3 + 1;
  if (-1 < iVar3) {
    local_24 = 0;
    local_14 = iVar5;
    do {
      iVar4 = *(int *)(*(int *)(param_1 + 0x4c) + local_24 * 4);
      *(undefined4 *)(iVar4 + 0x4c) = 0xffffffff;
      *(undefined1 *)(iVar4 + 0x2f) = 0;
      local_24 = local_24 + 1;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  (**(code **)(**(int **)(param_1 + 0x40) + 0x40))(*(int **)(param_1 + 0x40),iVar5);
  uStack_18 = 0;
  if (-1 < iVar3) {
    local_24 = 0;
    local_14 = iVar5;
    do {
      iVar3 = *(int *)(*(int *)(param_1 + 0x4c) + local_24 * 4);
      if ((0 < *(int *)(iVar3 + 8)) && (*(int *)(iVar3 + 0x4c) < 0)) {
        *(int *)(iVar3 + 0x4c) = uStack_18;
        *(undefined1 *)(iVar3 + 0x2f) = 1;
        FUN_004a96c4(*(undefined4 *)(param_1 + 0x40));
        FUN_004aa56c(*(undefined4 *)(param_1 + 0x40),local_24);
        iVar3 = 0;
        uStack_20 = 0;
        do {
          iVar5 = *(int *)(*(int *)(param_1 + 0x40) + 8);
          if (uStack_20 <= iVar3) {
            uStack_10 = (iVar3 - uStack_20) + 1;
            do {
              iVar3 = FUN_004aa618(*(undefined4 *)(param_1 + 0x40),uStack_20);
              iVar4 = FUN_00406b7c(*(undefined4 *)
                                    (*(int *)(*(int *)(param_1 + 0x4c) + iVar3 * 4) + 0x54));
              if (-1 < iVar4) {
                do {
                  iVar1 = *(int *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + iVar3 * 4) + 0x54) +
                                  iVar4 * 0x1c);
                  iVar2 = *(int *)(*(int *)(param_1 + 0x4c) + iVar1 * 4);
                  if (*(char *)(iVar2 + 0x2f) == '\0') {
                    *(int *)(iVar2 + 0x4c) = uStack_18;
                    *(undefined1 *)(iVar2 + 0x2f) = 1;
                    FUN_004aa56c(*(undefined4 *)(param_1 + 0x40),iVar1);
                  }
                  iVar4 = iVar4 + -1;
                } while (iVar4 != -1);
              }
              uStack_20 = uStack_20 + 1;
              uStack_10 = uStack_10 + -1;
            } while (uStack_10 != 0);
          }
          iVar3 = *(int *)(*(int *)(param_1 + 0x40) + 8) + -1;
          uStack_20 = iVar5;
        } while (iVar5 <= iVar3);
        uStack_18 = uStack_18 + 1;
      }
      local_24 = local_24 + 1;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  FUN_004a96c4(*(undefined4 *)(param_1 + 0x40));
  (**(code **)(**(int **)(param_1 + 0x40) + 0x40))(*(int **)(param_1 + 0x40),0);
  return;
}

