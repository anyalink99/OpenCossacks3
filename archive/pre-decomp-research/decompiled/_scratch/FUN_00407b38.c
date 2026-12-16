// addr:     00407b38
// name:     FUN_00407b38
// signature: (none)
// body_size: 102
// callers:   (none)
// callees:   FUN_00403c80, FUN_00405670, GetLocaleInfoA, _System_LStrClr
// ----------------------------------------------------------------------


void FUN_00407b38(LCID param_1)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_14;
  CHAR local_f [7];
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_14 = (char *)0x0;
  puStack_20 = &LAB_00407b9e;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  GetLocaleInfoA(param_1,0x1004,local_f,7);
  FUN_00405670(&local_14,local_f,7);
  FUN_00403c80(local_14,&local_8);
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_00407ba5;
  puStack_20 = (undefined1 *)0x407b9d;
  _System_LStrClr(&local_14);
  return;
}

