// addr:     006b3bc8
// name:     CadencerProgress
// signature: DWS-native: procedure CadencerProgress
// body_size: 62
// callers:   (none)
// callees:   FUN_0050b090, GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: procedure CadencerProgress */

void __stdcall CadencerProgress(void)

{
  undefined *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3c01;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    FUN_0050b090(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x70));
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}

