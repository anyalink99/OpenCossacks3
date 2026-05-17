// addr:     006ac2b4
// name:     GetGlobalMapGeneratorRandomKey
// signature: DWS-native: procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)
// body_size: 44
// callers:   (none)
// callees:   FUN_00705944, FUN_008484d0
// ----------------------------------------------------------------------


/* DWS-native: procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1:
   Integer) */

void GetGlobalMapGeneratorRandomKey(void)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;
  
  iVar1 = FUN_00705944();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x1b0);
  FUN_008484d0(in_stack_00000004,in_stack_00000008,extraout_ECX,*(undefined4 *)(iVar1 + 0x108),
               *(undefined4 *)(iVar1 + 0x10c));
  return;
}

