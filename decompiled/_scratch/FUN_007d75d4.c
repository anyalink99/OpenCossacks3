// addr:     007d75d4
// name:     FUN_007d75d4
// signature: (none)
// body_size: 11
// callers:   PathDataThreadDynamicPriority
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_007d75d4(int param_1,undefined1 param_2)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    *(undefined1 *)(*(int *)(param_1 + 0x58) + 0x5c) = param_2;
  }
  return;
}

