// addr:     006ac28c
// name:     SetMapGeneratorRandomKey
// signature: DWS-native: procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer)
// body_size: 40
// callers:   (none)
// callees:   FUN_00705944, FUN_008484ac
// ----------------------------------------------------------------------


/* DWS-native: procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer) */

void SetMapGeneratorRandomKey(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;
  
  uVar1 = FUN_008484ac(in_stack_00000004,in_stack_00000008);
  iVar2 = FUN_00705944();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
  return;
}

