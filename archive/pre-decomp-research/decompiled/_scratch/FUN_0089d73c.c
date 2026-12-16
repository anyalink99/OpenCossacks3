// addr:     0089d73c
// name:     FUN_0089d73c
// signature: (none)
// body_size: 53
// callers:   FUN_004a943c, FUN_004f7318, FUN_004f7b1c, FUN_004f8b4c, FUN_0050631c, FUN_00888df4, _Collection_Create
// callees:   _System_FinalizeRecord, _System_FinallyHandler, _TObject_AfterConstructionFrame
// ----------------------------------------------------------------------


undefined * FUN_0089d73c(undefined *param_1,char param_2)

{
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    cVar1 = extraout_DL;
  }
  _System_FinallyHandler(param_1,0);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_18;
  }
  return param_1;
}

