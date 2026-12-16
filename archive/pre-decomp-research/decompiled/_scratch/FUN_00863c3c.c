// addr:     00863c3c
// name:     FUN_00863c3c
// signature: (none)
// body_size: 203
// callers:   DoGroupProcLogic0, FUN_00617ffc, FUN_00618ca8, FUN_0073a744, FUN_0073a778, FUN_0073a7ac, FUN_0073a7e0, FUN_007708b8, FUN_007b2058, FUN_007ca418, FUN_007ce3fc, FUN_007ce47c, FUN_007d20a8, FUN_007d20d0, FUN_0083faec, FUN_0083fb2c, FUN_0083fb6c, FUN_0083fba4, FUN_008638e0, FUN_00863a38, FUN_0086f190, FUN_0086f1c8, FUN_0086f200, FUN_0086f238, GObjDoProcFrndsStLog2, GameObjectDoProcessFriendsStateLogic1, GameObjectFriendCollidedObjectsExecStateByHandle, GameObjectMyFriendCollidedObjectsExecState, GroupExecuteStateForCirclesByHandle, RecordCustomBegin, RecordCustomBeginGUI, RecordCustomBeginMap, RecordCustomBeginStateMachine, RecordCustomBeginTagObject, RecordSynchState, SetGameObjectExecuteStateCollidedGameObjectsByHandle, SetGameObjectMyExecuteStateCollidedGameObjects, SetGroupGameObjectsDelayExecuteStateByHandle, SetGroupGameObjectsExecuteStateByCollideTagByHandle, SetGroupGameObjectsExecuteStateByHandle, StateMachineGetStateIndByName
// callees:   FUN_00863aa0, FUN_00863b54, FUN_008cec54, _System_LStrClr, _System_LStrEqu
// ----------------------------------------------------------------------


void FUN_00863c3c(int param_1,char *param_2)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int *in_FS_OFFSET;
  char **ppcStack_38;
  int iStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_1c;
  undefined1 local_18;
  char *local_14;
  undefined1 local_10;
  char *local_c;
  char *local_8;
  
  puStack_2c = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_30 = &LAB_00863d07;
  iStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_34;
  local_8 = param_2;
  iVar2 = FUN_00863aa0(param_1,*(undefined4 *)(param_1 + 0x24));
  if (iVar2 != 0) {
    ppcStack_38 = (char **)0x863c7c;
    bVar1 = _System_LStrEqu(*(char **)(iVar2 + 8),local_8);
    if (bVar1) goto LAB_00863cf1;
  }
  *(undefined4 *)(param_1 + 0x24) = 0xffffffff;
  ppcStack_38 = (char **)0x863c8e;
  iVar2 = FUN_00863b54(param_1);
  if (-1 < iVar2 + -1) {
    iVar4 = 0;
    do {
      iVar3 = FUN_00863aa0(param_1,iVar4);
      ppcStack_38 = (char **)0x863cac;
      bVar1 = _System_LStrEqu(*(char **)(iVar3 + 8),local_8);
      if (bVar1) {
        *(int *)(param_1 + 0x24) = iVar4;
        break;
      }
      iVar4 = iVar4 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  if ((*(int *)(param_1 + 0x24) == -1) && (local_8 != (char *)0x0)) {
    ppcStack_38 = &local_c;
    local_1c = *(undefined4 *)(param_1 + 0x20);
    local_18 = 0xb;
    local_14 = local_8;
    local_10 = 0xb;
    FUN_008cec54("error (%s): TXStateMachine.IndexOfState(%s)",&local_1c,1);
  }
LAB_00863cf1:
  *in_FS_OFFSET = (int)ppcStack_38;
  puStack_30 = &LAB_00863d0e;
  iStack_34 = 0x863d06;
  _System_LStrClr(&local_c);
  return;
}

