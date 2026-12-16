// addr:     007d75b8
// name:     FUN_007d75b8
// signature: (none)
// body_size: 15
// callers:   FUN_00717b7c, FastClearPlayers, PathDataThreadSafeClean
// callees:   FUN_0084e1f8
// ----------------------------------------------------------------------


void FUN_007d75b8(int param_1)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    FUN_0084e1f8(*(int *)(param_1 + 0x58));
  }
  return;
}

