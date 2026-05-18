// addr:     007d75e0
// name:     FUN_007d75e0
// signature: (none)
// body_size: 11
// callers:   PathDataThreadStaticPriority
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_007d75e0(int param_1,undefined1 param_2)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    *(undefined1 *)(*(int *)(param_1 + 0x58) + 0x5d) = param_2;
  }
  return;
}

