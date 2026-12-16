// addr:     0042ddf0
// name:     FUN_0042ddf0
// signature: (none)
// body_size: 129
// callers:   (none)
// callees:   FUN_004053f8, FUN_0042dc2c, _TObject_Free
// ----------------------------------------------------------------------


void FUN_0042ddf0(int *param_1)

{
  char cVar1;
  int iVar2;
  undefined1 *puVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_0042de86;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puVar3 = &stack0xfffffffc;
  if (*(char *)((int)param_1 + 0xd) == '\0') {
    puStack_28 = &LAB_0042de31;
    uStack_2c = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_2c;
    puStack_24 = &stack0xfffffffc;
    (**(code **)(*param_1 + 4))();
    *in_FS_OFFSET = uStack_2c;
    puVar3 = puStack_18;
  }
  puStack_18 = puVar3;
  puVar3 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_0042de8d;
  cVar1 = *(char *)((int)param_1 + 0xf);
  iVar2 = param_1[5];
  puStack_1c = (undefined1 *)0x42de66;
  (**(code **)*param_1)(param_1,(undefined4 *)*param_1,puVar3);
  *(undefined1 *)(param_1 + 4) = 1;
  puStack_1c = (undefined1 *)0x42de72;
  FUN_0042dc2c();
  if (cVar1 != '\0') {
    puStack_1c = (undefined1 *)0x42de7e;
    _TObject_Free((undefined *)param_1);
  }
  puStack_1c = (undefined1 *)0x42de85;
  FUN_004053f8(iVar2);
  return;
}

