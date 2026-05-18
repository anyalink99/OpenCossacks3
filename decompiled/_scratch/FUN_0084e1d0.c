// addr:     0084e1d0
// name:     FUN_0084e1d0
// signature: (none)
// body_size: 38
// callers:   FUN_007d74d4, _PathThread_Terminate
// callees:   FUN_0042e2ec, FUN_0042e314, FUN_0042e31c
// ----------------------------------------------------------------------


void FUN_0084e1d0(int param_1)

{
  if (*(char *)(param_1 + 0xd) == '\0') {
    FUN_0042e314(param_1);
    if (*(char *)(param_1 + 0xe) != '\0') {
      FUN_0042e2ec(param_1);
    }
    FUN_0042e31c(param_1);
  }
  return;
}

