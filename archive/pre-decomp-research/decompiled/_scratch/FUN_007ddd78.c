// addr:     007ddd78
// name:     FUN_007ddd78
// signature: (none)
// body_size: 81
// callers:   FUN_007dcbc0
// callees:   FUN_00406b7c, FUN_00406d50, FUN_007ddbf0
// ----------------------------------------------------------------------


void FUN_007ddd78(int param_1)

{
  int iVar1;
  int iVar2;
  
  iVar1 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
  if (-1 < iVar1) {
    iVar1 = iVar1 + 1;
    iVar2 = 0;
    do {
      FUN_00406d50(*(int *)(*(int *)(param_1 + 0x4c) + iVar2 * 4) + 0x54,&DAT_007d9d58,1,0);
      iVar2 = iVar2 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  FUN_007ddbf0(param_1,0,0,*(int *)(param_1 + 8) + -1,*(int *)(param_1 + 4) + -1);
  return;
}

