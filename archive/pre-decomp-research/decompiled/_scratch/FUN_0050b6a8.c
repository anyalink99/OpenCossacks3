// addr:     0050b6a8
// name:     FUN_0050b6a8
// signature: (none)
// body_size: 43
// callers:   FUN_0050ae4c, FUN_0050b090
// callees:   FUN_0050b644
// ----------------------------------------------------------------------


void FUN_0050b6a8(int param_1)

{
  float10 in_ST0;
  
  FUN_0050b644(param_1);
  *(double *)(param_1 + 0x50) =
       (double)((in_ST0 - (float10)*(double *)(param_1 + 0x58)) *
               (float10)*(double *)(param_1 + 0x38));
  return;
}

