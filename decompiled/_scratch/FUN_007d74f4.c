// addr:     007d74f4
// name:     FUN_007d74f4
// signature: (none)
// body_size: 21
// callers:   FUN_0071228c, FUN_007130a0, FUN_00714270, FUN_007145d4, PathDataThreadSuspend
// callees:   FUN_0042e280
// ----------------------------------------------------------------------


void FUN_007d74f4(int param_1)

{
  int iVar1;
  
  iVar1 = *(int *)(param_1 + 0x58);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0xe) == '\0')) {
    FUN_0042e280(iVar1);
  }
  return;
}

