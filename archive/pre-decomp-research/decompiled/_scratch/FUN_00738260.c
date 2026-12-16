// addr:     00738260
// name:     FUN_00738260
// signature: (none)
// body_size: 255
// callers:   FUN_00737548, UserProfileRefreshReplaysList, UserProfileSaveReplay
// callees:   FUN_00405780, FUN_00406154, FUN_00406224, FUN_004c3198, FUN_004c31c4, FUN_004c31cc, FUN_00737498, _System_LStrArrayClr
// ----------------------------------------------------------------------


void FUN_00738260(int param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  char *pcVar4;
  char *pcVar5;
  undefined4 uVar6;
  char *pcVar7;
  undefined4 uStack_174;
  undefined1 *puStack_170;
  undefined1 *puStack_16c;
  char *local_164;
  undefined4 local_160;
  undefined1 local_15c [8];
  uint local_154;
  undefined4 local_150;
  
  local_160 = 0;
  local_164 = (char *)0x0;
  puStack_16c = (undefined1 *)0x73828b;
  FUN_00406154(local_15c,&DAT_0040aef8);
  puStack_170 = &LAB_0073835f;
  uStack_174 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_174;
  puStack_16c = &stack0xfffffffc;
  (**(code **)(**(int **)(param_1 + 0x10) + 0x44))();
  FUN_00737498(param_1,&local_164);
  uVar6 = *(undefined4 *)(param_1 + 4);
  pcVar5 = "\\replays\\";
  pcVar4 = "*.rep";
  pcVar7 = local_164;
  FUN_00405780(&local_160,4);
  uVar1 = local_160;
  uVar2 = FUN_00406224(local_15c,&DAT_0040aef8);
  iVar3 = FUN_004c3198(uVar1,0x3f,uVar2,pcVar4,pcVar5,uVar6,pcVar7);
  if (iVar3 == 0) {
    do {
      if ((local_154 & 0x10) != 0x10) {
        (**(code **)(**(int **)(param_1 + 0x10) + 0x38))(*(int **)(param_1 + 0x10),local_150);
      }
      iVar3 = FUN_004c31c4(local_15c);
    } while (iVar3 == 0);
    FUN_004c31cc(local_15c);
  }
  *in_FS_OFFSET = pcVar4;
  _System_LStrArrayClr(&local_164,2);
  FUN_00406224(local_15c,&DAT_0040aef8);
  return;
}

