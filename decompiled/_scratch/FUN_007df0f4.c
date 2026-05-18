// addr:     007df0f4
// name:     FUN_007df0f4
// signature: (none)
// body_size: 108
// callers:   FUN_007df3fc, FUN_007dfe14
// callees:   FUN_00406b7c, FUN_00406d50
// ----------------------------------------------------------------------


void FUN_007df0f4(void)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;
  int in_stack_0000000c;
  
  piVar1 = *(int **)(in_stack_0000000c + -4);
  piVar3 = (int *)(in_stack_0000000c + -8);
  iVar2 = FUN_00406b7c(*piVar1);
  *piVar3 = iVar2 + 1;
  FUN_00406d50(piVar1,&DAT_007d9d04,1,*piVar3 + 1);
  *(undefined4 *)(*piVar1 + *piVar3 * 0x10) = in_stack_00000008;
  *(undefined4 *)(*piVar1 + 4 + *piVar3 * 0x10) = in_stack_00000004;
  *(undefined4 *)(*piVar1 + 8 + *piVar3 * 0x10) = 0xffffffff;
  *(undefined1 *)(*piVar1 + 0xc + *piVar3 * 0x10) = 1;
  return;
}

