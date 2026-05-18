// addr:     007d761c
// name:     FUN_007d761c
// signature: (none)
// body_size: 18
// callers:   FUN_00717b7c, PathDataThreadCount
// callees:   FUN_0084e098
// ----------------------------------------------------------------------


undefined4 FUN_007d761c(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 0x58) != 0) {
    uVar1 = FUN_0084e098(*(int *)(param_1 + 0x58));
    return uVar1;
  }
  return 0;
}

