// addr:     0078fa3c
// name:     FUN_0078fa3c
// signature: (none)
// body_size: 40
// callers:   FUN_0078fab8
// callees:   FUN_007910c0
// ----------------------------------------------------------------------


undefined4 FUN_0078fa3c(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 0xa8) == 0) {
    uVar1 = FUN_007910c0(&PTR_FUN_00789b38,1,param_1);
    *(undefined4 *)(param_1 + 0xa8) = uVar1;
  }
  return *(undefined4 *)(param_1 + 0xa8);
}

