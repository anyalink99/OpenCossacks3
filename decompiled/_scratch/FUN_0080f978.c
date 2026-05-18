// addr:     0080f978
// name:     FUN_0080f978
// signature: (none)
// body_size: 308
// callers:   FUN_0073c330, RandomHeightTerrain
// callees:   FUN_0077a658, FUN_0080d62c, FUN_0082eb00, FUN_0082ed00, FUN_0082ed4c, FUN_008300d4
// ----------------------------------------------------------------------


void FUN_0080f978(int param_1,int param_2,int param_3,undefined4 param_4,byte param_5,
                 undefined1 param_6)

{
  int iVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  undefined1 local_2d [12];
  undefined1 local_21;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  if ((*(int *)(param_1 + 200) != 0) && (*(int *)(param_1 + 0xcc) != 0)) {
    local_10 = param_3;
    local_c = param_2;
    local_8 = param_1;
    FUN_008300d4(*(int *)(param_1 + 200),param_2,param_3,param_4,param_5,param_6);
    iVar4 = local_c - (param_5 + 1);
    iVar3 = param_5 + 1 + local_c;
    if (iVar4 <= iVar3) {
      local_20 = (iVar3 - iVar4) + 1;
      local_14 = iVar4;
      do {
        iVar3 = local_10 - (param_5 + 1);
        iVar4 = param_5 + 1 + local_10;
        if (iVar3 <= iVar4) {
          iVar4 = (iVar4 - iVar3) + 1;
          do {
            iVar1 = *(int *)(local_8 + 200);
            cVar2 = FUN_0082eb00(iVar1,local_14,iVar3);
            if (cVar2 != '\0') {
              local_18 = (int)*(uint *)(iVar1 + 4) >> 1;
              if (local_18 < 0) {
                local_18 = local_18 + (uint)((*(uint *)(iVar1 + 4) & 1) != 0);
              }
              local_18 = local_18 + local_14;
              local_1c = (int)*(uint *)(iVar1 + 8) >> 1;
              if (local_1c < 0) {
                local_1c = local_1c + (uint)((*(uint *)(iVar1 + 8) & 1) != 0);
              }
              local_1c = local_1c - iVar3;
              FUN_0082ed00(iVar1,local_18,local_1c,local_2d);
              local_21 = 1;
              FUN_0082ed4c(iVar1,local_18,local_1c,local_2d);
              FUN_0080d62c(local_8,local_18,local_1c);
            }
            iVar3 = iVar3 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
        local_14 = local_14 + 1;
        local_20 = local_20 + -1;
      } while (local_20 != 0);
    }
    (**(code **)(**(int **)(local_8 + 0xcc) + 0xa0))();
    FUN_0077a658(*(undefined4 *)(local_8 + 0xe8),local_c,local_10,param_4,param_5,param_6);
  }
  return;
}

