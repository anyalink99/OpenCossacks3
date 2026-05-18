// addr:     005b4334
// name:     FUN_005b4334
// signature: (none)
// body_size: 50
// callers:   FUN_005b4368, FUN_005b4458, FUN_005b4594, FUN_005b48d8, _Stream_WriteBytes
// callees:   FUN_00406d50, FUN_005b3dd4
// ----------------------------------------------------------------------


void FUN_005b4334(int param_1,int param_2)

{
  int iVar1;
  
  iVar1 = FUN_005b3dd4(param_1);
  if (iVar1 < param_2) {
    FUN_00406d50(param_1 + 8,&DAT_005b3c20,1,param_2 * 2 + 0xe);
  }
  return;
}

