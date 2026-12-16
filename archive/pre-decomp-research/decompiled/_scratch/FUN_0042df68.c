// addr:     0042df68
// name:     FUN_0042df68
// signature: (none)
// body_size: 102
// callers:   FUN_005b22d8
// callees:   CloseHandle, FUN_00404564, FUN_0040493c, FUN_0042dc44, FUN_0042e2ec, FUN_0042e314, FUN_0042e31c, _TObject_AfterConstruction, _TObject_Free
// ----------------------------------------------------------------------


void FUN_0042df68(void)

{
  int iVar1;
  uint extraout_EDX;
  
  iVar1 = _TObject_AfterConstruction();
  if ((*(int *)(iVar1 + 8) != 0) && (*(char *)(iVar1 + 0x10) == '\0')) {
    FUN_0042e314(iVar1);
    if (*(char *)(iVar1 + 0xc) != '\0') {
      FUN_0042e2ec(iVar1);
    }
    FUN_0042e31c(iVar1);
  }
  if (*(HANDLE *)(iVar1 + 4) != (HANDLE)0x0) {
    CloseHandle(*(HANDLE *)(iVar1 + 4));
  }
  FUN_00404564(iVar1,extraout_EDX & 0xfffffffc);
  _TObject_Free(*(undefined **)(iVar1 + 0x38));
  FUN_0042dc44();
  if ('\0' < (char)extraout_EDX) {
    FUN_0040493c(iVar1);
  }
  return;
}

