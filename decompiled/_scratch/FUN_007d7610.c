// addr:     007d7610
// name:     FUN_007d7610
// signature: (none)
// body_size: 11
// callers:   PathDataThreadSleepStep
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_007d7610(int param_1,undefined4 param_2)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    *(undefined4 *)(*(int *)(param_1 + 0x58) + 100) = param_2;
  }
  return;
}

