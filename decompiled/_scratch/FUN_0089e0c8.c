// addr:     0089e0c8
// name:     FUN_0089e0c8
// signature: (none)
// body_size: 38
// callers:   FUN_00731e9c, FUN_00774038, FUN_0078ef74, FUN_00828694, FUN_00882c50, FUN_0089dd4c, FUN_0089ddbc, FUN_0089de2c, FUN_0089df80, FUN_0089e0f0, _Collection_Add
// callees:   FUN_00402ecc
// ----------------------------------------------------------------------


void FUN_0089e0c8(int param_1,int param_2)

{
  if (param_2 != *(int *)(param_1 + 0x10)) {
    if (param_2 < *(int *)(param_1 + 0xc)) {
      *(int *)(param_1 + 0xc) = param_2;
    }
    FUN_00402ecc(param_1 + 8,param_2 << 2);
    *(int *)(param_1 + 0x10) = param_2;
  }
  return;
}

