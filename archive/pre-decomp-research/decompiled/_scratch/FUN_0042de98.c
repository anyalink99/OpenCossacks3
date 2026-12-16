// addr:     0042de98
// name:     FUN_0042de98
// signature: (none)
// body_size: 170
// callers:   FUN_005acc04, FUN_005acc64, FUN_005b2240, FUN_005bb228, FUN_007058d0, FUN_00771524, FUN_007910c0
// callees:   FUN_004048ec, FUN_00404d54, FUN_004053b4, FUN_00410598, FUN_00410ecc, FUN_0042dc38, GetLastError, _System_FinallyHandler, _System_LStrClr
// ----------------------------------------------------------------------


void FUN_0042de98(int param_1,char param_2,undefined1 param_3)

{
  int iVar1;
  DWORD DVar2;
  undefined1 extraout_CL;
  undefined1 extraout_DL;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_38;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  char *local_14;
  char *local_10;
  undefined1 local_c;
  undefined1 local_5;
  
  local_14 = (char *)0x0;
  local_5 = 0;
  if (param_2 != '\0') {
    puStack_30 = (undefined1 *)0x42deb1;
    param_1 = FUN_004048ec();
    local_5 = extraout_DL;
    param_3 = extraout_CL;
  }
  puStack_34 = &LAB_0042df42;
  uStack_38 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_38;
  puStack_30 = &stack0xfffffffc;
  _System_FinallyHandler(param_1,0);
  FUN_0042dc38();
  *(undefined1 *)(param_1 + 0xe) = param_3;
  *(undefined1 *)(param_1 + 0xc) = param_3;
  iVar1 = FUN_004053b4(0,0,FUN_0042ddf0,param_1 + 8,4,param_1);
  *(int *)(param_1 + 4) = iVar1;
  if (iVar1 == 0) {
    DVar2 = GetLastError();
    FUN_00410598(DVar2,&local_14);
    local_10 = local_14;
    local_c = 0xb;
    FUN_00410ecc(&DAT_0042322c,1,PTR_PTR_008fcb7c,0,&local_10);
    FUN_00404d54();
  }
  *in_FS_OFFSET = uStack_38;
  puStack_30 = &LAB_0042df49;
  puStack_34 = (undefined1 *)0x42df41;
  _System_LStrClr(&local_14);
  return;
}

