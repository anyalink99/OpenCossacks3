// addr:     007d75c8
// name:     FUN_007d75c8
// signature: (none)
// body_size: 11
// callers:   PathDataThreadDeltaPriority
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_007d75c8(int param_1,undefined4 param_2)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    *(undefined4 *)(*(int *)(param_1 + 0x58) + 0x58) = param_2;
  }
  return;
}

