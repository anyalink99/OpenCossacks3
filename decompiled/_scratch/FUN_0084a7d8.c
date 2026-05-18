// addr:     0084a7d8
// name:     FUN_0084a7d8
// signature: (none)
// body_size: 280
// callers:   FUN_007a13a0, FUN_007b5434, FUN_007b55d0, FUN_007b59f8, FUN_007b5ce0, FUN_007b7d4c, FUN_007cfafc, FUN_007d9694, FUN_007d97c8, FUN_007d9960, FUN_007de030, FUN_007df160, FUN_007df9d0, FUN_007dfe14, FUN_007e0d8c, FUN_0084a5a4, FUN_0084a930, FUN_0084b69c, FUN_0084c514, FUN_0084c5a4, FUN_0084c63c
// callees:   (none)
// ----------------------------------------------------------------------


undefined4 FUN_0084a7d8(int param_1,int param_2,int param_3)

{
  int iVar1;
  int iVar2;
  
  if (param_2 < 0) {
    return 0;
  }
  if (*(int *)(*(int *)(param_1 + 4) + 4) <= param_2) {
    return 0;
  }
  if (param_3 < 0) {
    return 0;
  }
  if (param_3 < *(int *)(*(int *)(param_1 + 4) + 8)) {
    iVar2 = *(int *)(*(int *)(*(int *)(*(int *)(param_1 + 4) + 0xc) + param_3 * 4) + param_2 * 4);
    iVar1 = *(int *)(iVar2 + 0x1c);
    if (iVar1 != 1) {
      switch(*(undefined1 *)(param_1 + 0x28)) {
      case 2:
        if (iVar1 <= *(int *)(param_1 + 0x14)) {
          return 0;
        }
        break;
      case 3:
        if (iVar1 < *(int *)(param_1 + 0x14)) {
          return 0;
        }
        break;
      case 4:
        if (iVar1 != *(int *)(param_1 + 0x14)) {
          return 0;
        }
        break;
      case 5:
        if (*(int *)(param_1 + 0x14) < iVar1) {
          return 0;
        }
        break;
      case 6:
        if (*(int *)(param_1 + 0x14) <= iVar1) {
          return 0;
        }
        break;
      case 7:
        if (iVar1 == *(int *)(param_1 + 0x14)) {
          return 0;
        }
      }
      iVar1 = *(int *)(iVar2 + 8);
      iVar2 = *(int *)(iVar2 + 0xc) + -1;
      if (-1 < iVar2) {
        do {
          if (param_1 != *(int *)(iVar1 + iVar2 * 4)) {
            switch(*(undefined1 *)(param_1 + 0x28)) {
            case 2:
              if (*(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14) <= *(int *)(param_1 + 0x14)) {
                return 0;
              }
              break;
            case 3:
              if (*(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14) < *(int *)(param_1 + 0x14)) {
                return 0;
              }
              break;
            case 4:
              if (*(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14) != *(int *)(param_1 + 0x14)) {
                return 0;
              }
              break;
            case 5:
              if (*(int *)(param_1 + 0x14) < *(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14)) {
                return 0;
              }
              break;
            case 6:
              if (*(int *)(param_1 + 0x14) <= *(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14)) {
                return 0;
              }
              break;
            case 7:
              if (*(int *)(*(int *)(iVar1 + iVar2 * 4) + 0x14) == *(int *)(param_1 + 0x14)) {
                return 0;
              }
            }
          }
          iVar2 = iVar2 + -1;
        } while (iVar2 != -1);
      }
    }
    return 1;
  }
  return 0;
}

