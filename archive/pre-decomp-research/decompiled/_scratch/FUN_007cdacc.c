// addr:     007cdacc
// name:     FUN_007cdacc
// signature: (none)
// body_size: 41
// callers:   GetGameObjectCollisionRadiusByHandle, GetGameObjectMyCollisionRadius
// callees:   FUN_004ca7dc, FUN_0081f8a4
// ----------------------------------------------------------------------


void FUN_007cdacc(int param_1,undefined4 param_2,undefined4 param_3)

{
  if (*(char *)(param_1 + 0xa0) == '\0') {
    FUN_004ca7dc();
  }
  else {
    FUN_0081f8a4(*(undefined4 *)(param_1 + 0x98),param_2,param_3,param_3);
  }
  return;
}

