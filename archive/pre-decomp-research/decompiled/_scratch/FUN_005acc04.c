// addr:     005acc04
// name:     FUN_005acc04
// signature: (none)
// body_size: 65
// callers:   FUN_005ac8bc
// callees:   FUN_004048ec, FUN_0042de98, _System_FinalizeRecord
// ----------------------------------------------------------------------


undefined * FUN_005acc04(undefined *param_1,char param_2,undefined4 param_3,undefined4 param_4)

{
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)FUN_004048ec();
    cVar1 = extraout_DL;
  }
  *(undefined4 *)(param_1 + 0x40) = param_4;
  FUN_0042de98(param_1,0);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}

