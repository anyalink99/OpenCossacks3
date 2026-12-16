// addr:     004c4254
// name:     FUN_004c4254
// signature: (none)
// body_size: 157
// callers:   BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, BaseObjectEffectCreate, BaseObjectEffectCreateWithKey, BehaviourCreate, BehaviourCreateWithKey, EffectCreate, EffectCreateWithKey, FUN_004c48a4, FUN_007c5fe8, GetBaseObjectBehaviourByClassName, GetBaseObjectEffectByClassName, GetBehaviourByClassName, GetBehaviourUniqueItem, GetBehavioursCanAdd, GetEffectByClassName, GetEffectsCanAdd
// callees:   FUN_004044c4, FUN_00405664, FUN_00424d50, _System_LStrClr, _System_LStrEqu
// ----------------------------------------------------------------------


void FUN_004c4254(char *param_1)

{
  bool bVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_124;
  undefined1 *puStack_120;
  undefined1 *puStack_11c;
  undefined1 local_10c [256];
  char *local_c;
  undefined4 local_8;
  
  puStack_11c = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_120 = &LAB_004c42f1;
  uStack_124 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_124;
  local_8 = 0;
  if ((DAT_00902e70 != 0) && (iVar4 = *(int *)(DAT_00902e70 + 8), -1 < iVar4 + -1)) {
    iVar3 = 0;
    do {
      uVar2 = FUN_00424d50(DAT_00902e70,iVar3);
      FUN_004044c4(uVar2,local_10c);
      FUN_00405664(&local_c,local_10c);
      bVar1 = _System_LStrEqu(local_c,param_1);
      if (bVar1) {
        local_8 = FUN_00424d50(DAT_00902e70,iVar3);
        break;
      }
      iVar3 = iVar3 + 1;
      iVar4 = iVar4 + -1;
    } while (iVar4 != 0);
  }
  *in_FS_OFFSET = uStack_124;
  puStack_11c = &LAB_004c42f8;
  puStack_120 = (undefined1 *)0x4c42f0;
  _System_LStrClr(&local_c);
  return;
}

