// addr:     0076b808
// name:     FUN_0076b808
// signature: (none)
// body_size: 40
// callers:   FUN_0076b884
// callees:   FUN_00771524
// ----------------------------------------------------------------------


undefined4 FUN_0076b808(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 0x3a8) == 0) {
    uVar1 = FUN_00771524(&PTR_FUN_0076b6f0,1,param_1);
    *(undefined4 *)(param_1 + 0x3a8) = uVar1;
  }
  return *(undefined4 *)(param_1 + 0x3a8);
}

