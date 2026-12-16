// addr:     006c7c1c
// name:     UserProfileSaveReplay
// signature: DWS-native: procedure UserProfileSaveReplay(const aname: String; const sorignmap: String)
// body_size: 202
// callers:   (none)
// callees:   FUN_0040d0a4, FUN_004c322c, FUN_00712e88, FUN_007145d4, FUN_00738260, FUN_00738834, GetDMScriptRoot, _System_LStrArrayClr
// ----------------------------------------------------------------------


/* DWS-native: procedure UserProfileSaveReplay(const aname: String; const sorignmap: String) */

void __stdcall UserProfileSaveReplay(char *aname,char *sorignmap)

{
  char *pcVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_006c7cf0;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c7ccb;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  pDVar2 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  pDVar2 = GetDMScriptRoot();
  FUN_00712e88(pDVar2->submanager,1);
  pDVar2 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_10);
  pcVar1 = local_10;
  pDVar2 = GetDMScriptRoot();
  FUN_007145d4(pDVar2->submanager,pcVar1,sorignmap);
  pDVar2 = GetDMScriptRoot();
  FUN_00738260(*(undefined4 *)&pDVar2->submanager->field_0x190);
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7cf7;
  puStack_24 = (undefined1 *)0x6c7cef;
  _System_LStrArrayClr(&local_10,3);
  return;
}

