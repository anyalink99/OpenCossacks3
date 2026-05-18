// addr:     00424dac
// name:     FUN_00424dac
// signature: (none)
// body_size: 31
// callers:   FUN_00423abc, FUN_00423efc, FUN_00424668, FUN_00424eec, FUN_00424fe4, FUN_004253c0, FUN_00425a7c, FUN_00428c3c, FUN_00428c74, FUN_00429a88, FUN_0042a928, FUN_0042e490, FUN_0042e9f4, FUN_0043a6a0, FUN_004522c4, FUN_00452ab8, FUN_0045a8dc, FUN_0045b31c, FUN_0045b3d8, FUN_0045c41c, FUN_0045c770, FUN_0046fb38, FUN_0046fe24, FUN_00483764, FUN_004897b8, FUN_00489988, FUN_0048bda4, FUN_0048bef0, FUN_0048f77c, FUN_00490130, FUN_00491fcc, FUN_004924c0, FUN_0049274c, FUN_004c0110, FUN_004c01a8, FUN_004c02cc, FUN_004c0710, FUN_004c1c80, FUN_004c1d38, FUN_004c41ec, FUN_004c4228, FUN_004c458c, FUN_004c4780, FUN_004e9830, FUN_004eb810, FUN_0050a724, FUN_0050a7a0, FUN_0050abac, FUN_0050abec, FUN_0050b090, FUN_005406d8, FUN_0057701c, FUN_00599ac0, FUN_005ac478, FUN_005ac534, FUN_007254ac, FUN_007e5c58, FUN_007e5cb0, FUN_007f8da8, FUN_007ffcf0, FUN_0080317c, FUN_00850934, FUN_00867f3c, FUN_00879c54, FUN_0087e608, FUN_008857bc, FUN_00889268, FUN_0089072c, FUN_0089e228, FUN_008a1728, FUN_008bcf40, GetTrackNodesConnectedByHandle, _Behaviour_GetIndex
// callees:   (none)
// ----------------------------------------------------------------------


int FUN_00424dac(int param_1,int param_2)

{
  int iVar1;
  
  for (iVar1 = 0;
      (iVar1 < *(int *)(param_1 + 8) && (param_2 != *(int *)(*(int *)(param_1 + 4) + iVar1 * 4)));
      iVar1 = iVar1 + 1) {
  }
  if (iVar1 == *(int *)(param_1 + 8)) {
    iVar1 = -1;
  }
  return iVar1;
}

