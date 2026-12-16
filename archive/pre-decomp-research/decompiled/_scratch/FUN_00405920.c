// addr:     00405920
// name:     FUN_00405920
// signature: (none)
// body_size: 63
// callers:   FUN_0040c138, FUN_0040c1d8, FUN_0040c20c, FUN_0040d0a4, FUN_0040d0d8, FUN_0040d12c, FUN_0040d1c0, FUN_0040d1f8, FUN_0040f1c4, FUN_0040f330, FUN_0040fd64, FUN_0040ff6c, FUN_0041091c, FUN_00412404, FUN_00426b24, FUN_00427568, FUN_0042a23c, FUN_0043f620, FUN_0046aa04, FUN_0046ae2c, FUN_0046b1f4, FUN_00483e8c, FUN_00483fec, FUN_00488bd8, FUN_00488c1c, FUN_004ad0e8, FUN_004ba8a0, FUN_004f8024, FUN_00517458, FUN_0053bba4, FUN_0053bd6c, FUN_0053c774, FUN_0053cbac, FUN_0053d210, FUN_00544be8, FUN_00545148, FUN_0054fbec, FUN_00550448, FUN_00551358, FUN_00555398, FUN_00558abc, FUN_00558ae0, FUN_0055ab14, FUN_0055b1a8, FUN_005b0b30, FUN_005b0c18, FUN_005ddc04, FUN_005e4e38, FUN_005e52a8, FUN_005e68b0, FUN_005e6c7c, FUN_005e7400, FUN_005f4c34, FUN_00706b88, FUN_00714270, FUN_00714940, FUN_00737ccc, FUN_00737d78, FUN_00737e48, FUN_00737ef4, FUN_00737fb8, FUN_0073807c, FUN_00738764, FUN_00738834, FUN_00738908, FUN_0074a658, FUN_00847fd0, FUN_0086565c, FUN_00865cd8, FUN_00869d10, FUN_008950d0, FUN_00895430, FUN_008959f8, FUN_00895b5c, FUN_008960f4, FUN_0089630c, FUN_008978c0, FUN_00898844, FUN_00898c28, FUN_00899f88, FUN_0089a868, FUN_0089ab14, FUN_0089acb0, FUN_008a18b8, FUN_008ab420, FUN_008ac3b0, FUN_008af048, FUN_008b0f7c, FUN_008b1304, FUN_008b9ca4, FUN_008ba028, FUN_008bb080, FUN_008c4924, FUN_008c5900, FUN_008c5d3c, FUN_008c99a4, FUN_008cc3a8, FUN_008d3ac0, FUN_008dca58, FUN_008dd960, SubStr
// callees:   FUN_004054f0, _System_LStrClr
// ----------------------------------------------------------------------


void FUN_00405920(int param_1,int param_2,int param_3,char **param_4)

{
  int iVar1;
  int iVar2;
  
  if ((param_1 != 0) && (iVar1 = *(int *)(param_1 + -4), iVar1 != 0)) {
    iVar2 = param_2 + -1;
    if (param_2 < 1) {
      iVar2 = 0;
    }
    else if (iVar1 <= iVar2) goto LAB_00405952;
    if (-1 < param_3) {
      if (iVar1 - iVar2 < param_3) {
        param_3 = iVar1 - iVar2;
      }
      FUN_004054f0(param_4,iVar2 + param_1,param_3);
      return;
    }
  }
LAB_00405952:
  _System_LStrClr(param_4);
  return;
}

