// addr:     007d7598
// name:     FUN_007d7598
// signature: (none)
// body_size: 15
// callers:   PathDataThreadTerminate
// callees:   FUN_0084e1d0
// ----------------------------------------------------------------------


void FUN_007d7598(int param_1)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    FUN_0084e1d0(*(int *)(param_1 + 0x58));
  }
  return;
}

