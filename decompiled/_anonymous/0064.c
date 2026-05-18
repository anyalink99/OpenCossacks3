// =============================================================== //
// Anonymous bucket: 0x0064xxxx  (2 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_0064baf4             @ 0064baf4  body=89, c=1/3
//   FUN_0064bb60             @ 0064bb60  body=178, c=2/8
//
// =============================================================== //

// --- FUN_0064baf4  @0064baf4  body=89  c=1/3 ---
//   callees: FUN_00405a04, FUN_0040bd3c, _System_LStrArrayClr
//   callers: FUN_0064bb60


void FUN_0064baf4(void)

{
  undefined4 uVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_0064bb4d;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_0040bd3c(in_stack_00000004,&local_8);
  uVar1 = local_8;
  FUN_0040bd3c(in_stack_00000008,&local_c);
  FUN_00405a04(local_c,uVar1);
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_0064bb54;
  puStack_18 = (undefined1 *)0x64bb4c;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_0064bb60  @0064bb60  body=178  c=2/8 ---
//   callees: FUN_00412404, FUN_0064baf4, FUN_0064bb60, FUN_007c74c8, FUN_007c74e8, FUN_007ccc18, FUN_007cce00, _System_LStrArrayClr
//   callers: FUN_0064bb60, ReloadGameObjectLodActorByHandle


void FUN_0064bb60(int param_1,undefined4 param_2,undefined4 param_3,int param_4)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int *in_FS_OFFSET;
  undefined4 *in_stack_ffffffcc;
  undefined4 uVar5;
  int iStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_20 = &LAB_0064bc12;
  iStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_24;
  puVar1 = &stack0xfffffffc;
  if (param_1 != 0) {
    FUN_007c74c8(param_1,&local_8,param_3,*(undefined4 *)(param_4 + 0xc));
    uVar5 = local_8;
    cVar2 = FUN_0064baf4();
    puVar1 = puStack_1c;
    if (cVar2 != '\0') {
      uVar3 = 3;
      in_stack_ffffffcc = &local_c;
      FUN_007c74c8(param_1,&local_10);
      FUN_00412404(local_10,*(undefined4 *)(param_4 + 0xc),*(undefined4 *)(param_4 + 0x10),
                   in_stack_ffffffcc,uVar3,uVar5);
      FUN_007c74e8(param_1,local_c);
      iVar4 = FUN_007ccc18(param_1);
      iVar4 = iVar4 + -1;
      puVar1 = puStack_1c;
      if (-1 < iVar4) {
        do {
          FUN_007cce00(param_1,iVar4);
          FUN_0064bb60();
          iVar4 = iVar4 + -1;
          puVar1 = puStack_1c;
        } while (iVar4 != -1);
      }
    }
  }
  puStack_1c = puVar1;
  *in_FS_OFFSET = (int)in_stack_ffffffcc;
  _System_LStrArrayClr(&local_10,3);
  return;
}


