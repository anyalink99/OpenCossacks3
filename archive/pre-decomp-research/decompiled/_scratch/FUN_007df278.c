// addr:     007df278
// name:     FUN_007df278
// signature: (none)
// body_size: 385
// callers:   FUN_007dfe14
// callees:   FUN_004a6d10, FUN_004a6d18
// ----------------------------------------------------------------------


int FUN_007df278(int *param_1,int *param_2,int *param_3,int param_4)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int local_1c;
  int local_10;
  
  if (*param_3 < 0) {
    local_10 = *(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + *param_1 * 4) + 4 +
                       *param_2 * 8);
    *param_3 = *(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + *param_1 * 4) +
                       *param_2 * 8);
  }
  else if (*(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + *param_1 * 4) +
                   *param_2 * 8) == *param_3) {
    local_10 = *(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + *param_1 * 4) + 4 +
                       *param_2 * 8);
  }
  else {
    local_10 = -1;
  }
  if (local_10 < 0) {
    iVar1 = FUN_004a6d18(*param_1 + -1,0);
    iVar2 = FUN_004a6d10(*param_1 + 1,*(int *)(*(int *)(param_4 + -0xc) + 4) + -1);
    iVar3 = FUN_004a6d18(*param_2 + -1,0);
    iVar4 = FUN_004a6d10(*param_2 + 1,*(int *)(*(int *)(param_4 + -0xc) + 8) + -1);
    if (iVar1 <= iVar2) {
      local_1c = (iVar2 - iVar1) + 1;
      do {
        if (iVar3 <= iVar4) {
          iVar5 = (iVar4 - iVar3) + 1;
          iVar2 = iVar3;
          do {
            if ((((iVar1 != *param_1) || (iVar2 != *param_2)) &&
                (-1 < *(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + iVar1 * 4) + 4 +
                              iVar2 * 8))) &&
               ((*param_3 < 0 ||
                (*(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + iVar1 * 4) +
                         iVar2 * 8) == *param_3)))) {
              iVar3 = *(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + iVar1 * 4) + 4 +
                              iVar2 * 8);
              *param_3 = *(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + iVar1 * 4) +
                                 iVar2 * 8);
              *param_1 = iVar1;
              *param_2 = iVar2;
              return iVar3;
            }
            iVar2 = iVar2 + 1;
            iVar5 = iVar5 + -1;
          } while (iVar5 != 0);
        }
        iVar1 = iVar1 + 1;
        local_1c = local_1c + -1;
      } while (local_1c != 0);
    }
  }
  return local_10;
}

