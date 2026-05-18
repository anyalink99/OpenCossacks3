// addr:     005b3e48
// name:     FUN_005b3e48
// signature: (none)
// body_size: 36
// callers:   FUN_005b4084, FUN_005b41b8, FUN_005b426c, FUN_005b4368, FUN_005b4458, FUN_005b4594, _Stream_WriteBytes
// callees:   FUN_005b3e30
// ----------------------------------------------------------------------


undefined4 FUN_005b3e48(int param_1)

{
  int iVar1;
  int iVar2;
  
  iVar1 = *(int *)(param_1 + 0xc);
  if (0xd < iVar1) {
    iVar2 = FUN_005b3e30(param_1);
    if (iVar1 == iVar2 + 0xe) {
      return CONCAT31((int3)((uint)(iVar2 + 0xe) >> 8),1);
    }
  }
  return 0;
}

