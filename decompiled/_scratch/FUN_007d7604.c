// addr:     007d7604
// name:     FUN_007d7604
// signature: (none)
// body_size: 11
// callers:   PathDataThreadSleepLength
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_007d7604(int param_1,undefined4 param_2)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    *(undefined4 *)(*(int *)(param_1 + 0x58) + 0x60) = param_2;
  }
  return;
}

