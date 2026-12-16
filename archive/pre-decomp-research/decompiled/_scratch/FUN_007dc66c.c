// addr:     007dc66c
// name:     FUN_007dc66c
// signature: (none)
// body_size: 163
// callers:   FUN_007dcbc0, FUN_007de2c0
// callees:   FUN_007dafb8
// ----------------------------------------------------------------------


void FUN_007dc66c(int param_1,int param_2,int param_3,int param_4,int param_5)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  if (param_2 <= param_5) {
    local_10 = (param_5 - param_2) + 1;
    local_c = param_2;
    do {
      if (param_3 <= param_4) {
        local_14 = (param_4 - param_3) + 1;
        iVar3 = param_3;
        do {
          iVar1 = FUN_007dafb8(param_1,local_c,iVar3);
          if (-1 < iVar1) {
            iVar2 = FUN_007dafb8(param_1,local_c,iVar3);
            iVar1 = *(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4);
            if (local_c < *(int *)(iVar1 + 0x38)) {
              *(int *)(iVar1 + 0x38) = local_c;
            }
            iVar1 = *(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4);
            if (*(int *)(iVar1 + 0x3c) < local_c) {
              *(int *)(iVar1 + 0x3c) = local_c;
            }
            iVar1 = *(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4);
            if (iVar3 < *(int *)(iVar1 + 0x40)) {
              *(int *)(iVar1 + 0x40) = iVar3;
            }
            iVar1 = *(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4);
            if (*(int *)(iVar1 + 0x44) < iVar3) {
              *(int *)(iVar1 + 0x44) = iVar3;
            }
          }
          iVar3 = iVar3 + 1;
          local_14 = local_14 + -1;
        } while (local_14 != 0);
      }
      local_c = local_c + 1;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  return;
}

