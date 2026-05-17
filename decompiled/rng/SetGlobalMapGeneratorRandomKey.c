// addr:     006ac2e0
// name:     SetGlobalMapGeneratorRandomKey
// signature: DWS-native: procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer)
// body_size: 46
// callers:   (none)
// callees:   FUN_00705944, FUN_008484ac
// ----------------------------------------------------------------------


/* DWS-native: procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer) */

void SetGlobalMapGeneratorRandomKey(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;
  
  uVar1 = FUN_008484ac(in_stack_00000004,in_stack_00000008);
  iVar2 = FUN_00705944();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1b0);
  *(undefined4 *)(iVar2 + 0x108) = uVar1;
  *(undefined4 *)(iVar2 + 0x10c) = extraout_EDX;
  return;
}

