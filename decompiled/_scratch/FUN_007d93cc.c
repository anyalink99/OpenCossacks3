// addr:     007d93cc
// name:     FUN_007d93cc
// signature: (none)
// body_size: 107
// callers:   AutoScanAIRegionEvadePortal, FUN_00776850, FUN_007dc8e0, FUN_007df3fc, FUN_007dfe14, FUN_0084a5a4
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_007d93cc(int param_1,int param_2,int param_3,float *param_4)

{
  int iVar1;
  
  iVar1 = *(int *)(param_1 + 4);
  if (iVar1 < 0) {
    iVar1 = iVar1 + 3;
  }
  *param_4 = ((float)param_3 * 0.5 - (float)(iVar1 >> 2)) + 0.25;
  param_4[1] = 0.0;
  iVar1 = *(int *)(param_1 + 8);
  if (iVar1 < 0) {
    iVar1 = iVar1 + 3;
  }
  param_4[2] = ((float)param_2 * 0.5 - (float)(iVar1 >> 2)) + 0.25;
  return;
}

