// addr:     00492300
// name:     FUN_00492300
// signature: (none)
// body_size: 36
// callers:   FUN_0045aec4, FUN_0045b038, FUN_0045b944, FUN_0045ba40, FUN_0047c804, FUN_00492300, FUN_00492324, FUN_0057a278, FUN_008b85b8
// callees:   FUN_00492300
// ----------------------------------------------------------------------


void FUN_00492300(int *param_1)

{
  if (param_1[0x60] == 0) {
    if (param_1[0xc] != 0) {
      FUN_00492300();
    }
    (**(code **)(*param_1 + 0x94))();
  }
  return;
}

