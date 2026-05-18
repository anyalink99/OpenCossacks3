// addr:     007145d4
// name:     FUN_007145d4
// signature: (none)
// body_size: 124
// callers:   UserProfileSaveReplay
// callees:   FUN_004c32fc, FUN_00714660, FUN_00717b14, FUN_00717b2c, _PathThread_Resume, _PathThread_Suspend, _TObject_Free
// ----------------------------------------------------------------------


void FUN_007145d4(int param_1,undefined4 param_2,undefined4 param_3)

{
  undefined *obj;
  undefined2 extraout_var;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = (undefined1 *)0x7145eb;
  FUN_00717b14(param_1);
  puStack_18 = (undefined1 *)0x7145f9;
  _PathThread_Suspend(*(undefined4 *)(*(int *)(param_1 + 0x5c) + 4));
  puStack_18 = (undefined1 *)0x714606;
  obj = (undefined *)FUN_004c32fc(param_2,CONCAT22(extraout_var,0xffff),0);
  puStack_1c = &LAB_00714650;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puStack_18 = &stack0xfffffffc;
  FUN_00714660(param_1,obj,param_3);
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00714657;
  puStack_1c = (undefined1 *)0x714639;
  _TObject_Free(obj);
  puStack_1c = (undefined1 *)0x714647;
  _PathThread_Resume(*(undefined4 *)(*(int *)(param_1 + 0x5c) + 4));
  puStack_1c = (undefined1 *)0x71464f;
  FUN_00717b2c(param_1);
  return;
}

