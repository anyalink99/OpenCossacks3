// addr:     007d75a8
// name:     FUN_007d75a8
// signature: (none)
// body_size: 14
// callers:   PathDataThreadSuspended
// callees:   (none)
// ----------------------------------------------------------------------


undefined1 FUN_007d75a8(int param_1)

{
  if (*(int *)(param_1 + 0x58) != 0) {
    return *(undefined1 *)(*(int *)(param_1 + 0x58) + 0xe);
  }
  return 1;
}

