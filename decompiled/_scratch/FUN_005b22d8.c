// addr:     005b22d8
// name:     FUN_005b22d8
// signature: (none)
// body_size: 56
// callers:   (none)
// callees:   FUN_0040493c, FUN_00412b18, FUN_0042df68, _TObject_AfterConstruction
// ----------------------------------------------------------------------


void FUN_005b22d8(void)

{
  int *piVar1;
  uint extraout_EDX;
  
  piVar1 = (int *)_TObject_AfterConstruction();
  *(undefined1 *)((int)piVar1 + 0xf) = 0;
  FUN_0042df68(piVar1,extraout_EDX & 0xfffffffc);
  (**(code **)(*piVar1 + 0x18))();
  FUN_00412b18(piVar1 + 0x11);
  if ('\0' < (char)extraout_EDX) {
    FUN_0040493c(piVar1);
  }
  return;
}

