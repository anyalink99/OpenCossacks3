// addr:     005192f8
// name:     FUN_005192f8
// signature: (none)
// body_size: 77
// callers:   GetDMScriptRoot
// callees:   FUN_004048ec, FUN_0051ff3c, _System_FinalizeRecord
// ----------------------------------------------------------------------


undefined * FUN_005192f8(undefined *param_1,char param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)FUN_004048ec();
    cVar1 = extraout_DL;
    param_3 = extraout_ECX;
  }
  FUN_0051ff3c(param_1,0,param_3,0,0,0,0,param_4,0x182);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}

