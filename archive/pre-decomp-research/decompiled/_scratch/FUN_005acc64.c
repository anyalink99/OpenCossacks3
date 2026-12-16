// addr:     005acc64
// name:     FUN_005acc64
// signature: (none)
// body_size: 117
// callers:   (none)
// callees:   FUN_004048ec, FUN_0042de98, FUN_0042e0d4, FUN_0042e2ec, FUN_0043c63c, FUN_005acd14, _System_FinalizeRecord
// ----------------------------------------------------------------------


undefined * FUN_005acc64(undefined *param_1,char param_2,char param_3,undefined4 param_4)

{
  undefined4 uVar1;
  char extraout_CL;
  char extraout_DL;
  char cVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  
  cVar2 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)FUN_004048ec();
    cVar2 = extraout_DL;
    param_3 = extraout_CL;
  }
  param_1[0xf] = 1;
  uVar1 = FUN_0043c63c(&PTR_LAB_0043c4cc,1);
  *(undefined4 *)(param_1 + 0x4c) = uVar1;
  FUN_0042de98(param_1,0,1);
  FUN_0042e0d4(param_1,4);
  FUN_005acd14(param_1,param_4);
  if (param_3 == '\0') {
    FUN_0042e2ec(param_1);
  }
  if (cVar2 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_20;
  }
  return param_1;
}

