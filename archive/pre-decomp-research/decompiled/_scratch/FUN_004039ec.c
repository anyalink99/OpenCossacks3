// addr:     004039ec
// name:     FUN_004039ec
// signature: (none)
// body_size: 31
// callers:   FUN_00403780, FUN_00405ab0, FUN_00406ba4, FUN_00406d7c, FUN_00407e64, FUN_00407ec4, FUN_00408f40, FUN_0040a340, FUN_0040a478, FUN_0040bc58, FUN_004138dc, FUN_00424f74, FUN_0042550c, FUN_00431a74, FUN_004334bc, FUN_00433dac, FUN_00433fd0, FUN_00435fd0, FUN_004370d4, FUN_0043794c, FUN_00437b44, FUN_00437d74, FUN_004382e0, FUN_00438350, FUN_004386f4, FUN_00438908, FUN_00438ed4, FUN_0043f0a0, FUN_0044a314, FUN_0044a444, FUN_00455588, FUN_0045b468, FUN_0045b654, FUN_0045dea0, FUN_00483054, FUN_0048f1b0, FUN_00494aa0, FUN_00497738, FUN_004a95b4, FUN_004a962c, FUN_004cad30, FUN_004ce23c, FUN_004cffdc, FUN_004d02b4, FUN_004d2f40, FUN_004d337c, FUN_005380a0, FUN_005422c0, FUN_005482d8, FUN_00548324, FUN_005497e8, FUN_00549ec0, FUN_0054a518, FUN_0054ab3c, FUN_0054ae00, FUN_0054f230, FUN_0054f314, FUN_00559588, FUN_00559738, FUN_00559830, FUN_0057a890, FUN_005ab6b0, FUN_005ab73c, FUN_005afe28, FUN_005e8f58, FUN_005ebfd4, FUN_005ec0b0, FUN_005ec4a4, FUN_005ef60c, FUN_005ef648, FUN_00606788, FUN_00607124, FUN_006d2eec, FUN_00704778, FUN_007075f4, FUN_0070da80, FUN_007130a0, FUN_00714940, FUN_007d9fc4, FUN_007da868, FUN_007db120, FUN_00816f70, FUN_00866bb4, FUN_00879a0c, FUN_008911ac, FUN_0089ddbc, FUN_0089e0f0, FUN_008a0848, FUN_008a0a88, FUN_008ac350, FUN_008b99c0, FUN_008bd108, FUN_008e21f8, FillMem
// callees:   (none)
// ----------------------------------------------------------------------


void FUN_004039ec(undefined4 *param_1,uint param_2,undefined1 param_3)

{
  int iVar1;
  
  iVar1 = (int)param_2 >> 2;
  if (-1 < iVar1) {
    for (; iVar1 != 0; iVar1 = iVar1 + -1) {
      *param_1 = CONCAT22(CONCAT11(param_3,param_3),CONCAT11(param_3,param_3));
      param_1 = param_1 + 1;
    }
    for (param_2 = param_2 & 3; param_2 != 0; param_2 = param_2 - 1) {
      *(undefined1 *)param_1 = param_3;
      param_1 = (undefined4 *)((int)param_1 + 1);
    }
  }
  return;
}

