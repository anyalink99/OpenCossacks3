// addr:     005b2d80
// name:     FUN_005b2d80
// signature: (none)
// body_size: 96
// callers:   (none)
// callees:   FUN_004048ec, FUN_005b2240, _System_FinalizeRecord, _System_FinallyHandler
// ----------------------------------------------------------------------


undefined * FUN_005b2d80(undefined *param_1,char param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  
  cVar2 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)FUN_004048ec();
    param_3 = extraout_ECX;
    cVar2 = extraout_DL;
  }
  FUN_005b2240(param_1,0,1);
  *(undefined4 *)(param_1 + 0x6c) = 1000;
  uVar1 = _System_FinallyHandler(&PTR_LAB_00422d48,1);
  *(undefined4 *)(param_1 + 0x70) = uVar1;
  *(undefined4 *)(param_1 + 0x74) = param_3;
  *(undefined4 *)(param_1 + 0x78) = param_4;
  if (cVar2 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_20;
  }
  return param_1;
}

