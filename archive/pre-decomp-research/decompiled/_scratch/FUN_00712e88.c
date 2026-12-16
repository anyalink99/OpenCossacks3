// addr:     00712e88
// name:     FUN_00712e88
// signature: (none)
// body_size: 256
// callers:   FUN_007128a4, UserProfileSaveCustom, UserProfileSaveCustomExt, UserProfileSaveMap, UserProfileSaveMapExt, UserProfileSaveReplay
// callees:   FUN_004236a8, FUN_004328b8, FUN_00437600, FUN_004386f4, FUN_004d15b8, FUN_004d24d8, FUN_0057c968, GetGUIRoot, _TObject_Free
// ----------------------------------------------------------------------


void FUN_00712e88(undefined *param_1,char param_2)

{
  undefined *puVar1;
  int *piVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined1 *puVar5;
  undefined4 uStack_44;
  undefined1 *puStack_40;
  undefined1 *puStack_3c;
  undefined4 uStack_38;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  undefined1 local_20 [16];
  undefined *local_10;
  undefined1 local_a;
  char local_9;
  undefined *local_8;
  
  puStack_30 = &stack0xfffffffc;
  puStack_3c = &stack0xfffffffc;
  puStack_34 = &LAB_00712f99;
  uStack_38 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_38;
  puStack_40 = &LAB_00712f88;
  uStack_44 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_44;
  local_10 = (undefined *)0x0;
  local_9 = param_2;
  local_8 = param_1;
  puVar1 = GetGUIRoot(param_1);
  local_a = puVar1[100];
  if (local_9 != '\0') {
    piVar2 = (int *)GetGUIRoot(local_8);
    (**(code **)(*piVar2 + 0x38))(piVar2,0);
  }
  uVar3 = FUN_0057c968(*(undefined4 *)(local_8 + 0x54));
  FUN_004d24d8(uVar3,0);
  FUN_0057c968(*(undefined4 *)(local_8 + 0x54));
  local_10 = (undefined *)FUN_004d15b8();
  piVar2 = *(int **)(local_8 + 0x194);
  (**(code **)(*piVar2 + 0x40))(piVar2,0x100);
  (**(code **)(*piVar2 + 0x34))(piVar2,0xc0);
  FUN_004386f4(piVar2,6);
  uVar3 = (**(code **)(*piVar2 + 0x20))();
  puVar5 = local_20;
  uVar4 = (**(code **)(*piVar2 + 0x2c))();
  FUN_004236a8(0,0,uVar4,puVar5,uVar3);
  puVar5 = local_20;
  uVar3 = FUN_00437600(piVar2);
  FUN_004328b8(uVar3,puVar5,local_10);
  *in_FS_OFFSET = uStack_44;
  puStack_3c = &LAB_00712f8f;
  if (local_9 != '\0') {
    puStack_40 = (undefined1 *)0x712f77;
    piVar2 = (int *)GetGUIRoot(local_8);
    puStack_40 = (undefined1 *)0x712f7f;
    (**(code **)(*piVar2 + 0x38))(piVar2,local_a);
  }
  puStack_40 = (undefined1 *)0x712f87;
  _TObject_Free(local_10);
  return;
}

