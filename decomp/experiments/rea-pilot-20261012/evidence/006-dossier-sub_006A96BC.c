
undefined4 FUN_006a96bc(uint param_1,undefined4 param_2,undefined4 param_3,int param_4)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined1 local_5;
  
  local_5 = 0;
  local_10 = 0;
  local_14 = param_1 & 0xff;
  local_c = 0;
  if (local_14 != 0) {
    uVar4 = 1;
    do {
      local_c = 0;
      local_18 = *(int *)(param_4 + -8);
      if (-1 < local_18 + -1) {
        iVar2 = 0;
        do {
          iVar1 = *(int *)(param_4 + -0xc);
          if (-1 < iVar1 + -1) {
            iVar3 = 0;
            do {
              if (uVar4 == *(byte *)(*(int *)(*(int *)(param_4 + -0x10) + iVar2 * 4) + iVar3)) {
                local_c = local_c + 1;
              }
              iVar3 = iVar3 + 1;
              iVar1 = iVar1 + -1;
            } while (iVar1 != 0);
          }
          iVar2 = iVar2 + 1;
          local_18 = local_18 + -1;
        } while (local_18 != 0);
      }
      if ((int)local_10 <= (int)local_c) {
        local_10 = local_c;
        local_5 = (undefined1)uVar4;
        local_c = uVar4;
      }
      uVar4 = uVar4 + 1;
      local_14 = local_14 - 1;
    } while (local_14 != 0);
  }
  return CONCAT31((int3)(local_c >> 8),local_5);
}

