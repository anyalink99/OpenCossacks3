
void FUN_00568820(int param_1)

{
  int iVar1;
  
  if (*(int *)(param_1 + 300) == -1) {
    *(undefined4 *)(param_1 + 0xbc) = 0xffffffff;
    if (param_1 == *(int *)(*(int *)(param_1 + 0xa0) + 0x98)) {
      *(undefined4 *)(*(int *)(param_1 + 0xa0) + 0x124) = 0xffffffff;
    }
  }
  else {
    *(undefined4 *)(param_1 + 0xbc) = 0xffffffff;
    if (*(char *)(param_1 + 0xd0) == '\0') {
      *(undefined4 *)(param_1 + 0xb4) = *(undefined4 *)(param_1 + 0x134);
    }
    else {
      *(undefined4 *)(param_1 + 0xb4) = *(undefined4 *)(param_1 + 300);
    }
    *(undefined4 *)(param_1 + 0xac) = *(undefined4 *)(param_1 + 0x130);
    *(undefined4 *)(param_1 + 0xb0) = *(undefined4 *)(param_1 + 0x134);
    *(undefined4 *)(param_1 + 300) = 0xffffffff;
    iVar1 = *(int *)(param_1 + 0xa0);
    if (param_1 == *(int *)(iVar1 + 0x98)) {
      *(undefined4 *)(iVar1 + 0x124) = *(undefined4 *)(param_1 + 0xbc);
      *(undefined4 *)(iVar1 + 0xe4) = *(undefined4 *)(param_1 + 0xac);
      *(undefined4 *)(iVar1 + 0xe8) = *(undefined4 *)(param_1 + 0xb0);
      *(undefined4 *)(iVar1 + 0xf0) = *(undefined4 *)(param_1 + 0xb4);
      return;
    }
  }
  return;
}

