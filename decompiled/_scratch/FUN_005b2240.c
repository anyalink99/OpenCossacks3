// addr:     005b2240
// name:     FUN_005b2240
// signature: (none)
// body_size: 123
// callers:   FUN_005b2d80
// callees:   FUN_004048ec, FUN_0042de98, FUN_0043c67c, _System_FinalizeRecord
// ----------------------------------------------------------------------


undefined * FUN_005b2240(undefined *param_1,char param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 uStack_28;
  
  cVar2 = '\0';
  if (param_2 != '\0') {
    puStack_2c = (undefined1 *)0x5b2255;
    param_1 = (undefined *)FUN_004048ec();
    param_3 = extraout_ECX;
    cVar2 = extraout_DL;
  }
  param_1[0x49] = (char)param_3;
  puStack_2c = (undefined1 *)0x5b226f;
  uVar1 = FUN_0043c67c(&LAB_0043c530,1);
  *(undefined4 *)(param_1 + 0x44) = uVar1;
  puStack_30 = &LAB_005b2299;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  puStack_2c = &stack0xfffffffc;
  FUN_0042de98(param_1,0,param_3);
  *in_FS_OFFSET = uStack_34;
  if (cVar2 != '\0') {
    puStack_2c = (undefined1 *)0x5b22c1;
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_28;
  }
  return param_1;
}

