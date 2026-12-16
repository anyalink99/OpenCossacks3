// addr:     007c4ea4
// name:     FUN_007c4ea4
// signature: (none)
// body_size: 71
// callers:   GameObjectDoFastFrmAnimProgressChildrenByHandle
// callees:   FUN_004c9d70, FUN_004c9d90, FUN_00568ff8
// ----------------------------------------------------------------------


void FUN_007c4ea4(int param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  FUN_00568ff8(*(undefined4 *)(param_1 + 0xa4),param_2);
  iVar1 = FUN_004c9d90(param_1);
  iVar1 = iVar1 + -1;
  if (0 < iVar1) {
    iVar3 = 1;
    do {
      iVar2 = FUN_004c9d70(param_1,iVar3);
      FUN_00568ff8(*(undefined4 *)(iVar2 + 0xa4),param_2);
      iVar3 = iVar3 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return;
}

