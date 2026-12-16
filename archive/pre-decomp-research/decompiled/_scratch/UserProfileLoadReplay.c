// addr:     006c7ba8
// name:     UserProfileLoadReplay
// signature: DWS-native: procedure UserProfileLoadReplay(const aname: String)
// body_size: 104
// callers:   (none)
// callees:   FUN_00738834, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: procedure UserProfileLoadReplay(const aname: String) */

void __stdcall UserProfileLoadReplay(char *aname)

{
  TGameSubManager *pTVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006c7c10;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pDVar2 = GetDMScriptRoot();
  pTVar1 = pDVar2->submanager;
  pDVar2 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_8);
  _System_LStrAsg(&pTVar1->load_filename,local_8);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->load_needed_flag = 1;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c7c17;
  puStack_10 = (undefined1 *)0x6c7c0f;
  _System_LStrClr(&local_8);
  return;
}

