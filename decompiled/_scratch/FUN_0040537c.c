// addr:     0040537c
// name:     FUN_0040537c
// signature: (none)
// body_size: 54
// callers:   (none)
// callees:   FUN_00402eac, FUN_004044a4
// ----------------------------------------------------------------------


void FUN_0040537c(void)

{
  undefined4 uVar1;
  code *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 *in_stack_00000004;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x405384;
  FUN_004044a4();
  puStack_c = &LAB_00404eb8;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  uVar1 = in_stack_00000004[1];
  pcVar2 = (code *)*in_stack_00000004;
  puStack_8 = &stack0xfffffffc;
  FUN_00402eac();
  (*pcVar2)(uVar1);
  *in_FS_OFFSET = uStack_10;
  return;
}

