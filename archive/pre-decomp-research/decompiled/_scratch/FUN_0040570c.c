// addr:     0040570c
// name:     FUN_0040570c
// signature: (none)
// body_size: 48
// callers:   CreateSnapShot, CreateSnapShotExt, FUN_004201e8, FUN_0042ced0, FUN_0042d934, FUN_0043f050, FUN_0043f3ac, FUN_00440254, FUN_0046910c, FUN_0046ae2c, FUN_0046b1f4, FUN_00480aa8, FUN_00483054, FUN_004a0d74, FUN_004c0c9c, FUN_004c32fc, FUN_004c3460, FUN_004c3618, FUN_004c3a4c, FUN_004e993c, FUN_004f0c3c, FUN_004f2750, FUN_004f722c, FUN_005137fc, FUN_0051fa14, FUN_005204fc, FUN_00555258, FUN_00557918, FUN_0055ab14, FUN_0055b1a8, FUN_0056457c, FUN_00568cd4, FUN_0057e5e8, FUN_005a4684, FUN_005a5788, FUN_005a672c, FUN_005dddb0, FUN_005e25bc, FUN_005e2654, FUN_005e4e38, FUN_005e52a8, FUN_005e6c7c, FUN_005e7400, FUN_0067e420, FUN_00703b14, FUN_00705024, FUN_00707220, FUN_007075f4, FUN_00709000, FUN_00709c28, FUN_0070b058, FUN_0070c4b4, FUN_0070db4c, FUN_00726488, FUN_00737844, FUN_00737ccc, FUN_00737e48, FUN_0073807c, FUN_0073a814, FUN_0074a3d0, FUN_0074d5c4, FUN_0074d634, FUN_0074d828, FUN_0074da28, FUN_0074dcc4, FUN_0074ddfc, FUN_0074e384, FUN_00750c70, FUN_00753160, FUN_00753890, FUN_00753914, FUN_00753c18, FUN_00753cbc, FUN_00753d60, FUN_00753e04, FUN_00753f2c, FUN_00753fec, FUN_0075c24c, FUN_0078a27c, FUN_0078e4c0, FUN_007e4b18, FUN_0080be9c, FUN_00834800, FUN_00846868, FUN_00848180, FUN_00848200, FUN_00861f94, FUN_00892c68, FUN_008960f4, FUN_0089630c, FUN_00897b0c, FUN_00898844, FUN_008994d0, FUN_00899740, FUN_0089ab14, FUN_0089acb0, FUN_0089c3f8, FUN_0089c724, FUN_008a226c, FUN_008acfd0, FUN_008b0f7c, FUN_008b1304, FUN_008b16c0, FUN_008b1a0c, FUN_008b3478, FUN_008b4248, FUN_008b9ca4, FUN_008bad44, FUN_008c4138, FUN_008caa5c, FUN_008cc794, FUN_008ce5ec, FUN_008ce938, FUN_008cfcac, FUN_008d4a20, FUN_008d4f64, FUN_008e8580, FUN_008e998c, FUN_008ed914, StandPatternAdv, StandPatternWithAngleAdv
// callees:   FUN_004056c8, _System_LStrAsg
// ----------------------------------------------------------------------


void FUN_0040570c(char **param_1,char *param_2,char *param_3)

{
  int *piVar1;
  char *pcVar2;
  
  if (param_2 == (char *)0x0) {
    _System_LStrAsg(param_1,param_3);
    return;
  }
  if (param_3 == (char *)0x0) {
    if (param_2 != (char *)0x0) {
      if (*(uint *)(param_2 + -8) < 0x80000000) {
        LOCK();
        *(int *)(param_2 + -8) = *(int *)(param_2 + -8) + 1;
        UNLOCK();
      }
      else {
        pcVar2 = (char *)FUN_004054c4(*(undefined4 *)(param_2 + -4));
        FUN_00403104(param_2,pcVar2,*(undefined4 *)(param_2 + -4));
        param_2 = pcVar2;
      }
    }
    LOCK();
    pcVar2 = *param_1;
    *param_1 = param_2;
    UNLOCK();
    if ((pcVar2 != (char *)0x0) && (0 < *(int *)(pcVar2 + -8))) {
      LOCK();
      piVar1 = (int *)(pcVar2 + -8);
      *piVar1 = *piVar1 + -1;
      UNLOCK();
      if (*piVar1 == 0) {
        FUN_00402eac(pcVar2 + -8);
      }
    }
    return;
  }
  if (param_2 == *param_1) {
    FUN_004056c8(param_1,param_3);
    return;
  }
  if (param_3 != *param_1) {
    _System_LStrAsg(param_1,param_2);
    FUN_004056c8(param_1,param_3);
    return;
  }
  pcVar2 = (char *)FUN_004054c4(*(int *)(param_2 + -4) + *(int *)(param_3 + -4));
  FUN_00403104(param_2,pcVar2,*(undefined4 *)(param_2 + -4));
  FUN_00403104(param_3,pcVar2 + *(int *)(param_2 + -4),*(undefined4 *)(param_3 + -4));
  if (pcVar2 != (char *)0x0) {
    *(int *)(pcVar2 + -8) = *(int *)(pcVar2 + -8) + -1;
  }
  _System_LStrAsg(param_1,pcVar2);
  return;
}

