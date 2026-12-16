// addr:     005bb228
// name:     FUN_005bb228
// signature: (none)
// body_size: 105
// callers:   FUN_005b4fdc
// callees:   FUN_004048ec, FUN_0042de98, FUN_0042e0d4, FUN_0042e2ec, FUN_0089dd0c, _System_FinalizeRecord
// ----------------------------------------------------------------------


undefined * FUN_005bb228(undefined *param_1,char param_2)

{
  int iVar1;
  char extraout_DL;
  char cVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  
  cVar2 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)FUN_004048ec();
    cVar2 = extraout_DL;
  }
  FUN_0042de98(param_1,0,1);
  iVar1 = FUN_0089dd0c(&PTR_FUN_0089d228,1);
  *(int *)(param_1 + 0x40) = iVar1;
  *(undefined1 *)(iVar1 + 0x18) = 0;
  FUN_0042e0d4(param_1,1);
  param_1[0xf] = 0;
  *(undefined4 *)(param_1 + 0x48) = 10;
  FUN_0042e2ec(param_1);
  if (cVar2 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}

