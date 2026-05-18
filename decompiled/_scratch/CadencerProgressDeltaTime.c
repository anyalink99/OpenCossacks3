// addr:     006b3b18
// name:     CadencerProgressDeltaTime
// signature: DWS-native: procedure CadencerProgressDeltaTime
// body_size: 62
// callers:   (none)
// callees:   FUN_0050ae4c, GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: procedure CadencerProgressDeltaTime */

void __stdcall CadencerProgressDeltaTime(void)

{
  undefined *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3b51;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    FUN_0050ae4c(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x70));
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}

