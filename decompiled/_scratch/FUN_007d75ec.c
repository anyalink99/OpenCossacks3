// addr:     007d75ec
// name:     FUN_007d75ec
// signature: (none)
// body_size: 11
// callers:   PathDataThreadMinPriority
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_007d75ec(int param_1,undefined1 param_2)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    *(undefined1 *)(*(int *)(param_1 + 0x58) + 0x5e) = param_2;
  }
  return;
}

