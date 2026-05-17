// addr:     006ac264
// name:     GetMapGeneratorRandomKey
// signature: DWS-native: procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)
// body_size: 38
// callers:   (none)
// callees:   FUN_00705944, FUN_008484d0
// ----------------------------------------------------------------------


/* DWS-native: procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer) */

void GetMapGeneratorRandomKey(void)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;
  
  iVar1 = FUN_00705944();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x1a8);
  FUN_008484d0(in_stack_00000004,in_stack_00000008,extraout_ECX,*(undefined4 *)(iVar1 + 0x18),
               *(undefined4 *)(iVar1 + 0x1c));
  return;
}

