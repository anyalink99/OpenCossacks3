// addr:     00403104
// name:     FUN_00403104
// signature: (none)
// body_size: 64
// callers:   FUN_00402ab0, FUN_00403780, FUN_004038d0, FUN_004038dc, FUN_004054f0, FUN_0040569c, FUN_004056c8, FUN_0040572e, FUN_00405780, FUN_004058cc, FUN_00405960, FUN_004059a8, FUN_00405a4c, FUN_00405d08, FUN_00405d90, FUN_00405df0, FUN_00405e58, FUN_00405f70, FUN_00406000, FUN_004060ec, FUN_00406488, FUN_00406ba4, FUN_00406d7c, FUN_00408f38, FUN_0040930c, FUN_004098ec, FUN_0040c240, FUN_0040c38c, FUN_0040c4a0, FUN_0040d6bc, FUN_0040f06c, FUN_004131f8, FUN_00413280, FUN_00424bf0, FUN_00424dcc, FUN_0042550c, FUN_004269fc, FUN_0042773c, FUN_00428350, FUN_004285cc, FUN_00428660, FUN_0042f464, FUN_00430b98, FUN_0043358c, FUN_0043373c, FUN_0043594c, FUN_0043675c, FUN_00440118, FUN_00446204, FUN_00468ad0, FUN_00497750, FUN_004a96e8, FUN_004a9728, FUN_004a9770, FUN_004a9d4c, FUN_004a9db8, FUN_004aa620, FUN_004acd54, FUN_004ade84, FUN_004c2bb8, FUN_004d2f58, FUN_004f2c34, FUN_004f2e68, FUN_00529194, FUN_00559588, FUN_0059c17c, FUN_005b48d8, FUN_005e91f4, FUN_0070d4d4, FUN_0075ca34, FUN_008302b0, FUN_00879a0c, FUN_00879a7c, FUN_00879bb8, FUN_00879be8, FUN_0089ddf4, FUN_0089de54, FUN_0089de84, FUN_0089df80, FUN_0089dfd8, FUN_008a5800, FUN_008a5854, FUN_008a5c5c, FUN_008a612c, FUN_008a61c4, FUN_008a9218, FUN_008a9244, FUN_008a9310, FUN_008ab6d8, FUN_008ac2f0, FUN_008b16c0, FUN_008b1a0c, FUN_008d3eb4, FUN_008e5060, MoveMem, StateMachineSetArgDataByInd, StateSetArgDataByInd, _System_LStrAsg
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_00403104(undefined4 *param_1,undefined4 *param_2,uint param_3)

{
  int iVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  
  iVar1 = (int)param_3 >> 2;
  if (param_1 < param_2) {
    param_1 = (undefined4 *)((param_3 - 4) + (int)param_1);
    param_2 = (undefined4 *)((param_3 - 4) + (int)param_2);
    if (-1 < iVar1) {
      for (; iVar1 != 0; iVar1 = iVar1 + -1) {
        *param_2 = *param_1;
        param_1 = param_1 + -1;
        param_2 = param_2 + -1;
      }
      puVar2 = (undefined1 *)((int)param_1 + 3);
      puVar3 = (undefined1 *)((int)param_2 + 3);
      for (param_3 = param_3 & 3; param_3 != 0; param_3 = param_3 - 1) {
        *puVar3 = *puVar2;
        puVar2 = puVar2 + -1;
        puVar3 = puVar3 + -1;
      }
    }
  }
  else if ((param_2 != param_1) && (-1 < iVar1)) {
    for (; iVar1 != 0; iVar1 = iVar1 + -1) {
      *param_2 = *param_1;
      param_1 = param_1 + 1;
      param_2 = param_2 + 1;
    }
    for (param_3 = param_3 & 3; param_3 != 0; param_3 = param_3 - 1) {
      *(undefined1 *)param_2 = *(undefined1 *)param_1;
      param_1 = (undefined4 *)((int)param_1 + 1);
      param_2 = (undefined4 *)((int)param_2 + 1);
    }
    return;
  }
  return;
}

