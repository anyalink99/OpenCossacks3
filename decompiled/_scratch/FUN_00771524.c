// addr:     00771524
// name:     FUN_00771524
// signature: (none)
// body_size: 71
// callers:   FUN_0076b808
// callees:   FUN_004048ec, FUN_0042de98, FUN_0042e0d4, _System_FinalizeRecord
// ----------------------------------------------------------------------


undefined * FUN_00771524(undefined *param_1,char param_2,undefined4 param_3)

{
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)FUN_004048ec();
    param_3 = extraout_ECX;
    cVar1 = extraout_DL;
  }
  *(undefined4 *)(param_1 + 0x40) = param_3;
  param_1[0xf] = 0;
  FUN_0042de98(param_1,0,0);
  FUN_0042e0d4(param_1,4);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_18;
  }
  return param_1;
}

