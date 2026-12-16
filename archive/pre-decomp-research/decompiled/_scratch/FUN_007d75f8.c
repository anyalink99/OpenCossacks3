// addr:     007d75f8
// name:     FUN_007d75f8
// signature: (none)
// body_size: 11
// callers:   PathDataThreadMaxPriority
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_007d75f8(int param_1,undefined1 param_2)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    *(undefined1 *)(*(int *)(param_1 + 0x58) + 0x5f) = param_2;
  }
  return;
}

