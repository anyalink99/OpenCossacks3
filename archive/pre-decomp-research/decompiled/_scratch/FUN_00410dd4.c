// addr:     00410dd4
// name:     FUN_00410dd4
// signature: (none)
// body_size: 58
// callers:   FUN_00410fd4, FUN_00419260, FUN_00419350, FUN_004193a4, FUN_00419494, FUN_004194e8, FUN_00419800, FUN_0041ee40, FUN_00432f50, FUN_00432fa4, FUN_00444618, FUN_0044bbfc, FUN_00450ea8, FUN_0046931c, FUN_00477624, FUN_00479224, FUN_0047b500, FUN_0047e1e8, FUN_0047e510, FUN_0047e7bc, FUN_0047e9e4, FUN_0047f058, FUN_00494210, FUN_00494258, FUN_00495a4c, FUN_00497778, FUN_004977d8, FUN_004a0d74, FUN_004a0f60, FUN_004aef44, FUN_004b0304, FUN_004bfb54, FUN_004bfbc0, FUN_004bfc2c, FUN_004bfc98, FUN_004bfd04, FUN_004bfd70, FUN_004bfddc, FUN_004bfe48, FUN_004bfeb4, FUN_004bff20, FUN_004bff8c, FUN_004bfff8, FUN_004c0070, FUN_004c0110, FUN_004c01a8, FUN_004c04c8, FUN_004c05e0, FUN_004c0c9c, FUN_004c1c80, FUN_004c1d38, FUN_004d10c8, FUN_004d3018, FUN_005406d8, FUN_00544b68, FUN_00547a94, FUN_00555258, FUN_0055588c, FUN_005594b8, FUN_00570c78, FUN_00570f50, FUN_0057853c, FUN_00578c78, FUN_0057b014, FUN_0057b3bc, FUN_005ad954, FUN_005adc54, FUN_005af014, FUN_005afd84, FUN_005b19b4, FUN_005b1ab0, FUN_005e8ddc, FUN_007ffb50, FUN_0088e7e0, FUN_0089c3f8, FUN_0089d870, FUN_0089da50, FUN_0089e390, FUN_008a0d30, FUN_008a67b4, FUN_008a7a68, FUN_008a7b4c, FUN_008a8dec, FUN_008ab6d8, FUN_008afbf0, FUN_008b32d0, FUN_008b8a6c, FUN_008c0728, FUN_008d4c70, FUN_008dea40, FUN_008e4c4c, FUN_008e4d40, FUN_008e59f8, FUN_008e5ac4
// callees:   _System_FinalizeRecord, _System_LStrAsg, _TObject_AfterConstructionFrame
// ----------------------------------------------------------------------


undefined * FUN_00410dd4(undefined *param_1,char param_2,char *param_3)

{
  char *extraout_ECX;
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    param_3 = extraout_ECX;
    cVar1 = extraout_DL;
  }
  _System_LStrAsg((char **)(param_1 + 4),param_3);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}

