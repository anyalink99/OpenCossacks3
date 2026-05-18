// =============================================================== //
// Bucket: group/_misc
// Functions: 186
// =============================================================== //
//
// Table of contents:
//   ApplyGroupStretchBrush                                       @ 006951b4  body=29, c=0/3
//   CreateGroupByPlHandle                                        @ 00660cd8  body=57, c=0/5
//   DoGroupProcLogic0                                            @ 0066592c  body=279, c=0/9
//   GetGroupActionsCount                                         @ 006652e0  body=33, c=0/3
//   GetGroupAdditingModeByHandle                                 @ 006647e0  body=34, c=0/2
//   GetGroupAlignmentToFlagmanByHandle                           @ 006656c4  body=34, c=0/2
//   GetGroupArmyIndexByHandle                                    @ 00664a18  body=35, c=0/2
//   GetGroupBVRayCastIntersectedByHandle                         @ 00665a54  body=34, c=0/2
//   GetGroupBaseReflectedByHandle                                @ 00662984  body=34, c=0/2
//   GetGroupBetweenCoordsHandle                                  @ 00664098  body=89, c=0/5
//   GetGroupBoolValueByHandle                                    @ 00662ab4  body=39, c=0/3
//   GetGroupBoolValueIndByHandle                                 @ 00662bfc  body=41, c=0/3
//   GetGroupCCDirToPosByHandle                                   @ 00664900  body=34, c=0/2
//   GetGroupCenterDirectionByHandle                              @ 00664990  body=70, c=0/2
//   GetGroupCheckLineToGroup                                     @ 00664bac  body=61, c=0/3
//   GetGroupCircularBuildedByHandle                              @ 00662960  body=34, c=0/2
//   GetGroupCircularByHandle                                     @ 0066293c  body=34, c=0/2
//   GetGroupCollectingIndexByHandle                              @ 00665708  body=37, c=0/2
//   GetGroupCollectingPointsMinAngleByHandle                     @ 006624ac  body=38, c=0/2
//   GetGroupCollisionPriorityByHandle                            @ 0066261c  body=37, c=0/2
//   GetGroupComeToGroupByHandle                                  @ 00664850  body=85, c=0/3
//   GetGroupComeToGroupNoTestByHandle                            @ 006648a8  body=85, c=0/3
//   GetGroupControlModeIntByHandle                               @ 00665900  body=43, c=0/3
//   GetGroupCountGameObjectsByHandle                             @ 00660da4  body=33, c=0/3
//   GetGroupCountNearestObjectsByHandle                          @ 00662160  body=33, c=0/3
//   GetGroupCountOfEnemyGroupByHandle                            @ 00663c30  body=33, c=0/3
//   GetGroupCountOfFriendGroupByHandle                           @ 00663d34  body=33, c=0/3
//   GetGroupCurrentGRHandle                                      @ 006610ec  body=33, c=0/4
//   GetGroupCurrentGroupName                                     @ 006610b4  body=55, c=0/5
//   GetGroupCurrentPlayerName                                    @ 00661078  body=60, c=0/6
//   GetGroupCurrentStateByHandle                                 @ 00660c30  body=52, c=0/4
//   GetGroupDefragBalanceModes                                   @ 006646a8  body=66, c=0/2
//   GetGroupDefragHoleModes                                      @ 00664664  body=66, c=0/2
//   GetGroupDelayExecuteStateNameByHandle                        @ 00665a78  body=67, c=0/4
//   GetGroupDirectPathToGroup                                    @ 00663e5c  body=58, c=0/3
//   GetGroupDirectVisibleGroupByHandle                           @ 00664b6c  body=64, c=0/3
//   GetGroupEnabledByHandle                                      @ 00660bf0  body=31, c=0/2
//   GetGroupEndPointsCount                                       @ 00665620  body=125, c=0/6
//   GetGroupEnemyCountInQuarterByHandle                          @ 006643ac  body=39, c=0/3
//   GetGroupEnemyGRHandleInAreaByHandle                          @ 00663860  body=211, c=0/9
//   GetGroupEnemyGroupDataDistByHandle                           @ 00663c84  body=48, c=0/3
//   GetGroupEnemyGroupDataHandleByHandle                         @ 00663c54  body=47, c=0/4
//   GetGroupEnemyGroupDataHisRQByHandle                          @ 00663ce4  body=45, c=0/3
//   GetGroupEnemyGroupDataMyRQByHandle                           @ 00663cb4  body=45, c=0/3
//   GetGroupEvadeFromGroupByHandle                               @ 0066477c  body=100, c=0/3
//   GetGroupExistEnemyInDistByHandle                             @ 00664498  body=36, c=0/3
//   GetGroupExistEnemyInQuarterByHandle                          @ 006644e4  body=39, c=0/3
//   GetGroupExistFriendInDistByHandle                            @ 00664474  body=36, c=0/3
//   GetGroupExistFriendInQuarterByHandle                         @ 006644bc  body=39, c=0/3
//   GetGroupFastDistanceToGroupByHandle                          @ 00663e98  body=72, c=0/3
//   GetGroupFinalReflectedByHandle                               @ 006629a8  body=34, c=0/2
//   GetGroupFlagmanHandleByHandle                                @ 00664c20  body=34, c=0/2
//   GetGroupFloatValueByHandle                                   @ 00662104  body=51, c=0/3
//   GetGroupFloatValueIndByHandle                                @ 00662ba8  body=44, c=0/3
//   GetGroupGOHandleByGOIndexByHandle                            @ 00660dc8  body=42, c=0/3
//   GetGroupGridChangedByHandle                                  @ 006641f4  body=36, c=0/3
//   GetGroupIDByHandle                                           @ 00665c00  body=31, c=0/2
//   GetGroupInFrontOfGroupByHandle                               @ 00664348  body=58, c=0/3
//   GetGroupIndexByHandle                                        @ 0066383c  body=33, c=0/3
//   GetGroupIntValueByHandle                                     @ 00662068  body=39, c=0/3
//   GetGroupIntValueIndByHandle                                  @ 00662b58  body=39, c=0/3
//   GetGroupIntersectionKoefByHandle                             @ 00664d0c  body=45, c=0/2
//   GetGroupIsTrackMode                                          @ 00665164  body=44, c=0/3
//   GetGroupKeyNameIndByHandle                                   @ 00662c50  body=42, c=0/3
//   GetGroupMakeCollectingPointsByHandle                         @ 00662464  body=34, c=0/2
//   GetGroupMaxHoleHorizontal                                    @ 006646ec  body=36, c=0/3
//   GetGroupMaxHoleVertical                                      @ 00664710  body=36, c=0/3
//   GetGroupMaxUnbalanceHorizontal                               @ 00664734  body=36, c=0/3
//   GetGroupMaxUnbalanceVertical                                 @ 00664758  body=36, c=0/3
//   GetGroupMinDistHandleToEnemyGroupByHandle                    @ 00664148  body=44, c=0/4
//   GetGroupMinDistHandleToFriendGroupByHandle                   @ 006641c8  body=44, c=0/4
//   GetGroupMinDistIndexToEnemyGroupByHandle                     @ 006640f4  body=34, c=0/2
//   GetGroupMinDistIndexToFriendGroupByHandle                    @ 00664174  body=34, c=0/2
//   GetGroupMinDistToEnemyGroupByHandle                          @ 00664118  body=45, c=0/3
//   GetGroupMinDistToFriendGroupByHandle                         @ 00664198  body=45, c=0/3
//   GetGroupMovementGameObjectsCountByHandle                     @ 00664948  body=34, c=0/2
//   GetGroupNameByHandle                                         @ 00663724  body=52, c=0/4
//   GetGroupNameByIndex                                          @ 00660e88  body=94, c=0/6
//   GetGroupNoRebuildCmdsByHandle                                @ 00665c6c  body=34, c=0/2
//   GetGroupPlayerHandleByHandle                                 @ 00662a8c  body=39, c=0/3
//   GetGroupPositionChangedByHandle                              @ 0066496c  body=34, c=0/2
//   GetGroupPriorityByHandle                                     @ 006628f8  body=31, c=0/2
//   GetGroupRelativeQuarterExtByHandle                           @ 00662a14  body=68, c=0/3
//   GetGroupRelativeQuarterPointExtByHandle                      @ 00662a58  body=51, c=0/3
//   GetGroupRetreatVector                                        @ 00665260  body=94, c=0/3
//   GetGroupSTArrowAngleByHandle                                 @ 00662864  body=45, c=0/2
//   GetGroupSTOHandleByHandle                                    @ 00662768  body=66, c=0/4
//   GetGroupSTOTypeByHandle                                      @ 0066280c  body=87, c=0/3
//   GetGroupSmoothPointsEndByHandle                              @ 00662540  body=34, c=0/2
//   GetGroupSmoothPointsStartByHandle                            @ 006624f8  body=34, c=0/2
//   GetGroupStateCollectingCounterByHandle                       @ 006628b4  body=35, c=0/2
//   GetGroupStateMachineHandle                                   @ 006c5304  body=31, c=0/2
//   GetGroupStateTargetPositionXByHandle                         @ 00661110  body=38, c=0/2
//   GetGroupStateTargetPositionYByHandle                         @ 00661138  body=38, c=0/2
//   GetGroupStateTargetPositionZByHandle                         @ 00661160  body=38, c=0/2
//   GetGroupStretchBrushMatName                                  @ 00664af4  body=117, c=0/5
//   GetGroupStretchBrushTrackMode                                @ 00664fe4  body=34, c=0/2
//   GetGroupStretchFactorByHandle                                @ 006625d0  body=38, c=0/2
//   GetGroupStringTagByHandle                                    @ 00663758  body=55, c=0/4
//   GetGroupTagByHandle                                          @ 006629cc  body=35, c=0/2
//   GetGroupTagControlByHandle                                   @ 006649f8  body=31, c=0/2
//   GetGroupTestPriorityOptionByHandle                           @ 006626bc  body=68, c=0/4
//   GetGroupTrackTargetProp                                      @ 00665190  body=207, c=0/8
//   GetGroupUncollidedPositionByHandle                           @ 00662700  body=104, c=0/4
//   GetGroupUnitsMinMaxDistanceByHandle                          @ 00665730  body=111, c=0/2
//   GetGroupUseArrowAngleByHandle                                @ 00662588  body=34, c=0/2
//   GetGroupValueByHandle                                        @ 006611b0  body=55, c=0/4
//   GetGroupValueIndByHandle                                     @ 00662b2c  body=42, c=0/3
//   GetGroupVarsCountByHandle                                    @ 00662e00  body=36, c=0/3
//   GetGroupVisibleByHandle                                      @ 00663e38  body=34, c=0/2
//   GroupActionsClear                                            @ 00665324  body=29, c=0/3
//   GroupAddGameObjectByHandle                                   @ 00660d14  body=54, c=0/4
//   GroupAddTrackPosition                                        @ 00665008  body=29, c=0/3
//   GroupApplyByHandle                                           @ 00661608  body=29, c=0/3
//   GroupApplyExtByHandle                                        @ 00661ec4  body=29, c=0/3
//   GroupCalcCentralDirectionByHandle                            @ 006658c0  body=29, c=0/3
//   GroupCalcCentralPositionAndDirection                         @ 006658e0  body=29, c=0/3
//   GroupCalcCentralPositionByHandle                             @ 00661c0c  body=29, c=0/3
//   GroupCalcEnemyGroupDataByHandle                              @ 00663c10  body=32, c=0/3
//   GroupCalcFriendGroupDataByHandle                             @ 00663d14  body=32, c=0/3
//   GroupCancelDelayExecuteStateByHandle                         @ 00665b58  body=29, c=0/3
//   GroupClearGameObjectsByHandle                                @ 00660d84  body=29, c=0/3
//   GroupClearNearestObjectsByHandle                             @ 00662184  body=29, c=0/3
//   GroupClearTrackPosition                                      @ 00665028  body=29, c=0/3
//   GroupDelayExecuteStateByHandle                               @ 00665abc  body=138, c=0/6
//   GroupDeleteTrackByIndex                                      @ 00665144  body=32, c=0/3
//   GroupExecuteStateByHandle                                    @ 0066124c  body=82, c=0/5
//   GroupExecuteStateForCirclesByHandle                          @ 00664d60  body=304, c=0/13
//   GroupFastCalcCentralPositionByHandle                         @ 00661ff8  body=29, c=0/3
//   GroupHeightReflectByHandle                                   @ 00665be0  body=32, c=0/3
//   GroupInvertTurnPositionToGroupByHandle                       @ 00663b0c  body=133, c=0/6
//   GroupRebuildCmds                                             @ 006652c0  body=29, c=0/3
//   GroupRemoveGameObjectByHandle                                @ 00660d4c  body=54, c=0/4
//   GroupResetLastTimeFastCalcCentralPosition                    @ 006658a0  body=29, c=0/3
//   GroupSwitchToByHandle                                        @ 00660c64  body=35, c=0/3
//   GroupTurnPositionToGroupByHandle                             @ 00663b94  body=122, c=0/5
//   GroupTurnToGroupByHandle                                     @ 00661d0c  body=50, c=0/3
//   GroupWidthReflectByHandle                                    @ 00665bc0  body=32, c=0/3
//   IsGroupByHandle                                              @ 0060de08  body=25, c=0/2
//   SetGroupAdditingModeByHandle                                 @ 00664804  body=33, c=0/2
//   SetGroupAlignmentToFlagmanByHandle                           @ 006656a0  body=33, c=0/2
//   SetGroupBoolValueByHandle                                    @ 00662adc  body=38, c=0/3
//   SetGroupBoolValueIndByHandle                                 @ 00662c28  body=38, c=0/3
//   SetGroupCCDirToPosByHandle                                   @ 00664924  body=33, c=0/2
//   SetGroupCancelCollectingByHandle                             @ 00664a3c  body=29, c=0/3
//   SetGroupCircularByHandle                                     @ 00662918  body=33, c=0/2
//   SetGroupCollectingIndexByHandle                              @ 006656e8  body=32, c=0/3
//   SetGroupCollectingPointsMinAngleByHandle                     @ 00662488  body=33, c=0/2
//   SetGroupCollidedStateNameByHandle                            @ 00662ca4  body=111, c=0/7
//   SetGroupCollisionDetectionByHandle                           @ 00663a14  body=78, c=0/5
//   SetGroupCollisionPriorityByHandle                            @ 006625f8  body=36, c=0/2
//   SetGroupCollisionStateNamesByHandle                          @ 00662da4  body=89, c=0/6
//   SetGroupEnabledByHandle                                      @ 00660c10  body=30, c=0/2
//   SetGroupFlagmanHandleByHandle                                @ 00664bec  body=50, c=0/4
//   SetGroupFloatValueByHandle                                   @ 00662138  body=38, c=0/3
//   SetGroupFloatValueIndByHandle                                @ 00662bd4  body=38, c=0/3
//   SetGroupHDefragBalanceMode                                   @ 006645cc  body=69, c=0/2
//   SetGroupHDefragHoleMode                                      @ 00664534  body=69, c=0/2
//   SetGroupIntValueByHandle                                     @ 00662090  body=38, c=0/3
//   SetGroupIntValueIndByHandle                                  @ 00662b80  body=38, c=0/3
//   SetGroupIntersectionKoefByHandle                             @ 00664d3c  body=33, c=0/2
//   SetGroupKeyNameIndByHandle                                   @ 00662c7c  body=38, c=0/3
//   SetGroupMakeCollectingPointsByHandle                         @ 00662440  body=33, c=0/2
//   SetGroupNameByHandle                                         @ 00663814  body=39, c=0/3
//   SetGroupNoRebuildCmdsByHandle                                @ 00665c48  body=33, c=0/2
//   SetGroupOnStateCollectingPointReachedByHandle                @ 00664a5c  body=42, c=0/3
//   SetGroupPriorityByHandle                                     @ 006628d8  body=30, c=0/2
//   SetGroupSTArrowAngleByHandle                                 @ 00662894  body=32, c=0/3
//   SetGroupSTOHandleByHandle                                    @ 006627ac  body=96, c=0/4
//   SetGroupSmoothPointsEndByHandle                              @ 0066251c  body=33, c=0/2
//   SetGroupSmoothPointsStartByHandle                            @ 006624d4  body=33, c=0/2
//   SetGroupStateTargetPositionByHandle                          @ 006620b8  body=73, c=0/3
//   SetGroupStretchBrushMatName                                  @ 00664a88  body=107, c=0/4
//   SetGroupStretchFactorByHandle                                @ 006625ac  body=33, c=0/2
//   SetGroupStringTagByHandle                                    @ 00663790  body=42, c=0/3
//   SetGroupTagByHandle                                          @ 006629f0  body=33, c=0/2
//   SetGroupTagControlByHandle                                   @ 006649d8  body=30, c=0/2
//   SetGroupTestPriorityOptionByHandle                           @ 00662644  body=105, c=0/5
//   SetGroupUncollidedStateNameByHandle                          @ 00662d24  body=111, c=0/7
//   SetGroupUseArrowAngleByHandle                                @ 00662564  body=33, c=0/2
//   SetGroupVDefragBalanceMode                                   @ 00664618  body=69, c=0/2
//   SetGroupVDefragHoleMode                                      @ 00664580  body=69, c=0/2
//   SetGroupValueByHandle                                        @ 00661188  body=38, c=0/3
//   SetGroupValueIndByHandle                                     @ 00662b04  body=38, c=0/3
//   SetGroupVarsCountByHandle                                    @ 00662e24  body=35, c=0/3
//   SetGroupVisibleByHandle                                      @ 00663e18  body=32, c=0/3
//
// =============================================================== //

// --- ApplyGroupStretchBrush  @006951b4  body=29  c=0/3 ---
//   callees: FUN_007b50b8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure ApplyGroupStretchBrush(grhandle: Integer) */

void __stdcall ApplyGroupStretchBrush(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b50b8();
  }
  return;
}


// --- CreateGroupByPlHandle  @00660cd8  body=57  c=0/5 ---
//   callees: FUN_0078ee04, GetDMScriptRoot, ValidatePlayerHandle, _GroupStruct_GetHandle, _System_LStrAsg


/* DWS-native: function CreateGroupByPlHandle(const playerhandle: Integer; const groupname: String):
   Integer */

int __stdcall CreateGroupByPlHandle(int playerhandle,char *groupname)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  iVar2 = 0;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,playerhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    iVar2 = FUN_0078ee04();
    _System_LStrAsg((char **)(iVar2 + 0xc),groupname);
    iVar2 = _GroupStruct_GetHandle(iVar2);
  }
  return iVar2;
}


// --- DoGroupProcLogic0  @0066592c  body=279  c=0/9 ---
//   callees: FUN_007b1d58, FUN_007ca4f8, FUN_00863e74, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _StateMachine_GetStateByName, _System_LStrClr, ... +1 more


/* DWS-native: procedure DoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: String)
    */

void __stdcall DoGroupProcLogic0(int grhandle,int grattackhandle,char *state)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_30;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  char *local_1c;
  int local_18;
  undefined4 local_14;
  int local_10;
  undefined *local_c;
  undefined *local_8;
  
  puStack_28 = &stack0xfffffffc;
  local_1c = (char *)0x0;
  puStack_2c = &LAB_00665a43;
  uStack_30 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_30;
  pDVar2 = GetDMScriptRoot();
  local_8 = ResolveTaggedHandle((undefined *)pDVar2,grhandle);
  pDVar2 = GetDMScriptRoot();
  local_c = ResolveTaggedHandle((undefined *)pDVar2,grattackhandle);
  if ((local_8 != (undefined *)0x0) && (local_c != (undefined *)0x0)) {
    local_18 = _Group_GetCount(local_c);
    local_14 = 0xffffffff;
    iVar3 = _Group_GetCount(local_8);
    if (-1 < iVar3 + -1) {
      iVar5 = 0;
      do {
        local_10 = FUN_007b1d58(local_8,iVar5);
        iVar4 = FUN_007b1d58(local_c,iVar5 % local_18);
        if (iVar4 != 0) {
          *(int *)PTR_DAT_008fcb10 = iVar4;
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(local_10 + 200) + 0x28) + 0x10),local_14,
                       &local_1c);
          bVar1 = _System_LStrEqu(local_1c,state);
          if (bVar1) {
            FUN_007ca4f8(local_10,local_14);
          }
          else {
            local_14 = _StateMachine_GetStateByName
                                 (*(undefined4 *)(*(int *)(*(int *)(local_10 + 200) + 0x28) + 0x10),
                                  state);
            FUN_007ca4f8(local_10,local_14);
          }
        }
        iVar5 = iVar5 + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  *in_FS_OFFSET = uStack_30;
  puStack_28 = &LAB_00665a4a;
  puStack_2c = (undefined1 *)0x665a42;
  _System_LStrClr(&local_1c);
  return;
}


// --- GetGroupActionsCount  @006652e0  body=33  c=0/3 ---
//   callees: FUN_007b5190, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupActionsCount(grhandle: Integer):Integer */

int __stdcall GetGroupActionsCount(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b5190();
  }
  return iVar2;
}


// --- GetGroupAdditingModeByHandle  @006647e0  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupAdditingModeByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupAdditingModeByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0x144];
  }
  return (bool)unaff_BL;
}


// --- GetGroupAlignmentToFlagmanByHandle  @006656c4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupAlignmentToFlagmanByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0x184];
  }
  return (bool)uVar1;
}


// --- GetGroupArmyIndexByHandle  @00664a18  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupArmyIndexByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupArmyIndexByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0x154);
  }
  return iVar2;
}


// --- GetGroupBVRayCastIntersectedByHandle  @00665a54  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupBVRayCastIntersectedByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0x19c);
  }
  return iVar2;
}


// --- GetGroupBaseReflectedByHandle  @00662984  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupBaseReflectedByHandle(grhandle: integer): Boolean */

bool __stdcall GetGroupBaseReflectedByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0xa5];
  }
  return (bool)uVar1;
}


// --- GetGroupBetweenCoordsHandle  @00664098  body=89  c=0/5 ---
//   callees: FUN_007b372c, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle, _Vector_Init3Reversed


/* DWS-native: function GetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz:
   Float): Integer */

int __stdcall
GetGroupBetweenCoordsHandle(int grhandle,float startx,float startz,float endx,float endz)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    _Vector_Init3Reversed(local_10);
    _Vector_Init3Reversed(local_1c);
    FUN_007b372c(puVar1,local_1c,local_10);
    iVar2 = _GroupStruct_GetHandle();
  }
  return iVar2;
}


// --- GetGroupBoolValueByHandle  @00662ab4  body=39  c=0/3 ---
//   callees: FUN_0086414c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupBoolValueByHandle(grhandle: Integer; const key: String): Boolean */

bool __stdcall GetGroupBoolValueByHandle(int grhandle,char *key)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086414c(*(undefined4 *)(puVar2 + 0x18),key);
  }
  return (bool)uVar1;
}


// --- GetGroupBoolValueIndByHandle  @00662bfc  body=41  c=0/3 ---
//   callees: FUN_008643a8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean */

bool __stdcall GetGroupBoolValueIndByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = FUN_008643a8(*(undefined4 *)(puVar1 + 0x18),index);
  }
  return (bool)unaff_BL;
}


// --- GetGroupCCDirToPosByHandle  @00664900  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCCDirToPosByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupCCDirToPosByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 1;
  }
  else {
    uVar1 = puVar2[0x145];
  }
  return (bool)uVar1;
}


// --- GetGroupCenterDirectionByHandle  @00664990  body=70  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GetGroupCenterDirectionByHandle(grhandle: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall GetGroupCenterDirectionByHandle(int grhandle,float *x,float *y,float *z)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *x = 1.0;
    *y = 0.0;
    *z = 0.0;
  }
  else {
    *x = *(float *)(puVar1 + 0x54);
    *y = *(float *)(puVar1 + 0x58);
    *z = *(float *)(puVar1 + 0x5c);
  }
  return;
}


// --- GetGroupCheckLineToGroup  @00664bac  body=61  c=0/3 ---
//   callees: FUN_007b658c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority:
   integer): Boolean */

bool __stdcall GetGroupCheckLineToGroup(int grhandle1,int grhandle2,int priority)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined *puVar4;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar2,grhandle1);
  pDVar2 = GetDMScriptRoot();
  puVar4 = ResolveTaggedHandle((undefined *)pDVar2,grhandle2);
  if ((puVar3 == (undefined *)0x0) || (puVar4 == (undefined *)0x0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b658c(puVar3,puVar4,priority);
  }
  return (bool)uVar1;
}


// --- GetGroupCircularBuildedByHandle  @00662960  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCircularBuildedByHandle(grhandle: integer): Boolean */

bool __stdcall GetGroupCircularBuildedByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0xa4];
  }
  return (bool)uVar1;
}


// --- GetGroupCircularByHandle  @0066293c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCircularByHandle(grhandle: integer): Boolean */

bool __stdcall GetGroupCircularByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0xa3];
  }
  return (bool)uVar1;
}


// --- GetGroupCollectingIndexByHandle  @00665708  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCollectingIndexByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCollectingIndexByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 1;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0xac);
  }
  return iVar2;
}


// --- GetGroupCollectingPointsMinAngleByHandle  @006624ac  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Float */

float __stdcall GetGroupCollectingPointsMinAngleByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0xc4);
  }
  return fVar2;
}


// --- GetGroupCollisionPriorityByHandle  @0066261c  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCollisionPriorityByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCollisionPriorityByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int unaff_EBX;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_EBX = *(int *)(*(int *)(puVar1 + 0x10c) + 0x14);
  }
  return unaff_EBX;
}


// --- GetGroupComeToGroupByHandle  @00664850  body=85  c=0/3 ---
//   callees: FUN_007b472c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer;
   maxcomedist: Float; var x: Float; var z: Float) */

void __stdcall
GetGroupComeToGroupByHandle(int grhandle,int togrhandle,float maxcomedist,float *x,float *z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  float local_10 [2];
  float local_8;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((puVar2 != (undefined *)0x0) && (puVar3 != (undefined *)0x0)) {
    FUN_007b472c(puVar2,puVar3,local_10,maxcomedist);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// --- GetGroupComeToGroupNoTestByHandle  @006648a8  body=85  c=0/3 ---
//   callees: FUN_007b46c8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer;
   maxcomedist: Float; var x: Float; var z: Float) */

void __stdcall
GetGroupComeToGroupNoTestByHandle(int grhandle,int togrhandle,float maxcomedist,float *x,float *z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  float local_10 [2];
  float local_8;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((puVar2 != (undefined *)0x0) && (puVar3 != (undefined *)0x0)) {
    FUN_007b46c8(puVar2,puVar3,local_10,maxcomedist);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// --- GetGroupControlModeIntByHandle  @00665900  body=43  c=0/3 ---
//   callees: FUN_007b049c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupControlModeIntByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupControlModeIntByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  uint uVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    uVar3 = 0;
  }
  else {
    iVar2 = FUN_007b049c(puVar1);
    uVar3 = (uint)*(byte *)(iVar2 + 0x1c);
  }
  return uVar3;
}


// --- GetGroupCountGameObjectsByHandle  @00660da4  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount


/* DWS-native: function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCountGameObjectsByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _Group_GetCount();
  }
  return iVar2;
}


// --- GetGroupCountNearestObjectsByHandle  @00662160  body=33  c=0/3 ---
//   callees: FUN_007bdf54, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCountNearestObjectsByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007bdf54();
  }
  return iVar2;
}


// --- GetGroupCountOfEnemyGroupByHandle  @00663c30  body=33  c=0/3 ---
//   callees: FUN_007b2288, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCountOfEnemyGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b2288();
  }
  return iVar2;
}


// --- GetGroupCountOfFriendGroupByHandle  @00663d34  body=33  c=0/3 ---
//   callees: FUN_007b2568, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCountOfFriendGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b2568();
  }
  return iVar2;
}


// --- GetGroupCurrentGRHandle  @006610ec  body=33  c=0/4 ---
//   callees: FUN_00705d6c, GetCurrentExecutionTarget, GetDMScriptRoot, _GroupStruct_GetHandle


/* DWS-native: function GetGroupCurrentGRHandle(): Integer */

int __stdcall GetGroupCurrentGRHandle(void)

{
  char cVar1;
  DMScriptRoot *root;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d6c();
  if (cVar1 != '\0') {
    root = GetDMScriptRoot();
    GetCurrentExecutionTarget((undefined *)root);
    iVar2 = _GroupStruct_GetHandle();
    return iVar2;
  }
  return 0;
}


// --- GetGroupCurrentGroupName  @006610b4  body=55  c=0/5 ---
//   callees: FUN_00705d6c, GetCurrentExecutionTarget, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGroupCurrentGroupName(): String */

char * __stdcall GetGroupCurrentGroupName(void)

{
  char cVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  char **in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d6c();
  if (cVar1 == '\0') {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    root = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget((undefined *)root);
    _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0xc));
  }
  return (char *)in_stack_00000004;
}


// --- GetGroupCurrentPlayerName  @00661078  body=60  c=0/6 ---
//   callees: FUN_00705d6c, FUN_007b049c, GetCurrentExecutionTarget, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGroupCurrentPlayerName(): String */

char * __stdcall GetGroupCurrentPlayerName(void)

{
  char cVar1;
  DMScriptRoot *root;
  int iVar2;
  char **in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d6c();
  if (cVar1 == '\0') {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    root = GetDMScriptRoot();
    GetCurrentExecutionTarget((undefined *)root);
    iVar2 = FUN_007b049c();
    _System_LStrAsg(in_stack_00000004,*(char **)(iVar2 + 0xc));
  }
  return (char *)in_stack_00000004;
}


// --- GetGroupCurrentStateByHandle  @00660c30  body=52  c=0/4 ---
//   callees: FUN_00863b2c, GetDMScriptRoot, ResolveTaggedHandle, _System_LStrClr


/* DWS-native: function GetGroupCurrentStateByHandle(grhandle: Integer): String */

char * __stdcall GetGroupCurrentStateByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,in_stack_00000008);
  if (puVar1 == (undefined *)0x0) {
    pcVar2 = _System_LStrClr((char **)grhandle);
  }
  else {
    pcVar2 = (char *)FUN_00863b2c(*(undefined4 *)(puVar1 + 0x18),grhandle);
  }
  return pcVar2;
}


// --- GetGroupDefragBalanceModes  @006646a8  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v:
   Boolean) */

void __stdcall GetGroupDefragBalanceModes(int grhandle,bool *h,bool *v)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *h = false;
    *v = false;
  }
  else {
    *h = (*(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) & 8) != 0;
    *v = (*(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) & 2) != 0;
  }
  return;
}


// --- GetGroupDefragHoleModes  @00664664  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean)
    */

void __stdcall GetGroupDefragHoleModes(int grhandle,bool *h,bool *v)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *h = false;
    *v = false;
  }
  else {
    *h = (*(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) & 4) != 0;
    *v = (*(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) & 1) != 0;
  }
  return;
}


// --- GetGroupDelayExecuteStateNameByHandle  @00665a78  body=67  c=0/4 ---
//   callees: FUN_00863e74, GetDMScriptRoot, ResolveTaggedHandle, _System_LStrClr


/* DWS-native: function GetGroupDelayExecuteStateNameByHandle(grhandle: Integer): String */

char * __stdcall GetGroupDelayExecuteStateNameByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,in_stack_00000008);
  if ((puVar1 == (undefined *)0x0) || (*(int *)(puVar1 + 0x1a8) < 0)) {
    pcVar2 = _System_LStrClr((char **)grhandle);
  }
  else {
    pcVar2 = (char *)FUN_00863e74(*(undefined4 *)(puVar1 + 0x18),*(undefined4 *)(puVar1 + 0x1a8),
                                  grhandle);
  }
  return pcVar2;
}


// --- GetGroupDirectPathToGroup  @00663e5c  body=58  c=0/3 ---
//   callees: FUN_007b44bc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean
    */

bool __stdcall GetGroupDirectPathToGroup(int grhandle,int togrhandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined *puVar4;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar2,grhandle);
  pDVar2 = GetDMScriptRoot();
  puVar4 = ResolveTaggedHandle((undefined *)pDVar2,togrhandle);
  if ((puVar3 == (undefined *)0x0) || (puVar4 == (undefined *)0x0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b44bc(puVar3,puVar4);
  }
  return (bool)uVar1;
}


// --- GetGroupDirectVisibleGroupByHandle  @00664b6c  body=64  c=0/3 ---
//   callees: FUN_007b63e4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer;
   offset: Float; priority: integer): Boolean */

bool __stdcall
GetGroupDirectVisibleGroupByHandle(int grhandle1,int grhandle2,float offset,int priority)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined *puVar4;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar2,grhandle1);
  pDVar2 = GetDMScriptRoot();
  puVar4 = ResolveTaggedHandle((undefined *)pDVar2,grhandle2);
  if ((puVar3 == (undefined *)0x0) || (puVar4 == (undefined *)0x0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b63e4(puVar3,puVar4,priority,offset);
  }
  return (bool)uVar1;
}


// --- GetGroupEnabledByHandle  @00660bf0  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupEnabledByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupEnabledByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0x30];
  }
  return (bool)uVar1;
}


// --- GetGroupEndPointsCount  @00665620  body=125  c=0/6 ---
//   callees: FUN_007b1d58, FUN_007d1824, FUN_007d1cf8, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount


/* DWS-native: function GetGroupEndPointsCount(grhandle: Integer): Integer */

int __stdcall GetGroupEndPointsCount(int grhandle)

{
  char cVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int local_c;
  int local_8;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    local_8 = 0;
  }
  else {
    local_8 = 0;
    iVar3 = _Group_GetCount(puVar2);
    if (-1 < iVar3 + -1) {
      local_c = 0;
      do {
        iVar4 = FUN_007b1d58(puVar2,local_c);
        cVar1 = FUN_007d1cf8(*(undefined4 *)(iVar4 + 0xcc));
        if ((cVar1 == '\0') && (cVar1 = FUN_007d1824(*(undefined4 *)(iVar4 + 0xcc)), cVar1 != '\0'))
        {
          local_8 = local_8 + 1;
        }
        local_c = local_c + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  return local_8;
}


// --- GetGroupEnemyCountInQuarterByHandle  @006643ac  body=39  c=0/3 ---
//   callees: FUN_007b274c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Float; rq:
   Integer): Integer */

int __stdcall GetGroupEnemyCountInQuarterByHandle(int grhandle,float dist,int rq)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b274c(puVar1,rq & 0xff,extraout_ECX,dist);
  }
  return iVar2;
}


// --- GetGroupEnemyGRHandleInAreaByHandle  @00663860  body=211  c=0/9 ---
//   callees: FUN_0078ebd8, FUN_007b049c, FUN_007bdf28, FUN_007bdf54, FUN_007bdf6c, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle, ... +1 more


/* DWS-native: function GetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float;
   width: Float; height: Float): Integer */

int __stdcall
GetGroupEnemyGRHandleInAreaByHandle(int grhandle,float x,float y,float width,float height)

{
  undefined4 uVar1;
  bool bVar2;
  char cVar3;
  DMScriptRoot *root;
  undefined *puVar4;
  int iVar5;
  undefined *obj;
  int iVar6;
  undefined4 uVar7;
  int iVar8;
  
  root = GetDMScriptRoot();
  puVar4 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar4 != (undefined *)0x0) {
    FUN_007bdf6c(puVar4);
    iVar5 = FUN_007bdf54(puVar4);
    if (-1 < iVar5 + -1) {
      iVar8 = 0;
      do {
        obj = (undefined *)FUN_007bdf28(puVar4,iVar8);
        bVar2 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac);
        if (((bVar2) && (iVar6 = FUN_007bdf28(puVar4,iVar8), *(int *)(iVar6 + 0xac) != 0)) &&
           (iVar6 = FUN_007bdf28(puVar4,iVar8), *(char *)(*(int *)(iVar6 + 0xac) + 0x30) != '\0')) {
          iVar6 = FUN_007bdf28(puVar4,iVar8);
          uVar1 = *(undefined4 *)(iVar6 + 0xa8);
          uVar7 = FUN_007b049c(puVar4);
          cVar3 = FUN_0078ebd8(uVar7,uVar1);
          if (cVar3 != '\0') {
            iVar5 = FUN_007bdf28(puVar4,iVar8);
            iVar5 = _GroupStruct_GetHandle(*(undefined4 *)(iVar5 + 0xac));
            return iVar5;
          }
        }
        iVar8 = iVar8 + 1;
        iVar5 = iVar5 + -1;
      } while (iVar5 != 0);
    }
  }
  return 0;
}


// --- GetGroupEnemyGroupDataDistByHandle  @00663c84  body=48  c=0/3 ---
//   callees: FUN_007b22c4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Float
    */

float __stdcall GetGroupEnemyGroupDataDistByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007b22c4(puVar1,index);
  }
  return fVar2;
}


// --- GetGroupEnemyGroupDataHandleByHandle  @00663c54  body=47  c=0/4 ---
//   callees: FUN_007b229c, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupEnemyGroupDataHandleByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    FUN_007b229c(puVar1,index);
    iVar2 = _GroupStruct_GetHandle();
  }
  return iVar2;
}


// --- GetGroupEnemyGroupDataHisRQByHandle  @00663ce4  body=45  c=0/3 ---
//   callees: FUN_007b2328, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupEnemyGroupDataHisRQByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_007b2328(puVar1,index);
    uVar2 = uVar2 & 0x7f;
  }
  return uVar2;
}


// --- GetGroupEnemyGroupDataMyRQByHandle  @00663cb4  body=45  c=0/3 ---
//   callees: FUN_007b22fc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupEnemyGroupDataMyRQByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_007b22fc(puVar1,index);
    uVar2 = uVar2 & 0x7f;
  }
  return uVar2;
}


// --- GetGroupEvadeFromGroupByHandle  @0066477c  body=100  c=0/3 ---
//   callees: FUN_007b4788, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer;
   maxevadedist: Float; var x: Float; var z: Float) */

void __stdcall
GetGroupEvadeFromGroupByHandle(int grhandle,int fromgrhandle,float maxevadedist,float *x,float *z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  float local_10 [2];
  float local_8;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,fromgrhandle);
  if ((puVar2 == (undefined *)0x0) || (puVar3 == (undefined *)0x0)) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b4788(puVar2,puVar3,local_10,maxevadedist);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// --- GetGroupExistEnemyInDistByHandle  @00664498  body=36  c=0/3 ---
//   callees: FUN_007b29c0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Float): Boolean */

bool __stdcall GetGroupExistEnemyInDistByHandle(int grhandle,float dist)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b29c0();
  }
  return (bool)uVar1;
}


// --- GetGroupExistEnemyInQuarterByHandle  @006644e4  body=39  c=0/3 ---
//   callees: FUN_007b2a5c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Float; rq:
   Integer): Boolean */

bool __stdcall GetGroupExistEnemyInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b2a5c(puVar2,rq & 0xff,extraout_ECX,dist);
  }
  return (bool)uVar1;
}


// --- GetGroupExistFriendInDistByHandle  @00664474  body=36  c=0/3 ---
//   callees: FUN_007b297c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Float): Boolean
    */

bool __stdcall GetGroupExistFriendInDistByHandle(int grhandle,float dist)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b297c();
  }
  return (bool)uVar1;
}


// --- GetGroupExistFriendInQuarterByHandle  @006644bc  body=39  c=0/3 ---
//   callees: FUN_007b2a04, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Float; rq:
   Integer): Boolean */

bool __stdcall GetGroupExistFriendInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b2a04(puVar2,rq & 0xff,extraout_ECX,dist);
  }
  return (bool)uVar1;
}


// --- GetGroupFastDistanceToGroupByHandle  @00663e98  body=72  c=0/3 ---
//   callees: FUN_007beb14, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer):
   Float */

float __stdcall GetGroupFastDistanceToGroupByHandle(int grhandle,int togrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((puVar2 != (undefined *)0x0) && (puVar3 != (undefined *)0x0)) {
    puVar3 = (undefined *)FUN_007beb14(puVar2,puVar3);
  }
  return (float)puVar3;
}


// --- GetGroupFinalReflectedByHandle  @006629a8  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupFinalReflectedByHandle(grhandle: integer): Boolean */

bool __stdcall GetGroupFinalReflectedByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0xa6];
  }
  return (bool)uVar1;
}


// --- GetGroupFlagmanHandleByHandle  @00664c20  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupFlagmanHandleByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0x164);
  }
  return iVar2;
}


// --- GetGroupFloatValueByHandle  @00662104  body=51  c=0/3 ---
//   callees: FUN_00863fdc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupFloatValueByHandle(grhandle: Integer; const key: String): Float */

float __stdcall GetGroupFloatValueByHandle(int grhandle,char *key)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_00863fdc(*(undefined4 *)(puVar1 + 0x18),key);
  }
  return fVar2;
}


// --- GetGroupFloatValueIndByHandle  @00662ba8  body=44  c=0/3 ---
//   callees: FUN_00864238, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Float */

float __stdcall GetGroupFloatValueIndByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = (float)FUN_00864238(*(undefined4 *)(puVar1 + 0x18),index);
  }
  return fVar2;
}


// --- GetGroupGOHandleByGOIndexByHandle  @00660dc8  body=42  c=0/3 ---
//   callees: FUN_007b1d58, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex:
   Integer): Integer */

int __stdcall GetGroupGOHandleByGOIndexByHandle(int grhandle,int gameobjectindex)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b1d58(puVar1,gameobjectindex);
  }
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  return iVar2;
}


// --- GetGroupGridChangedByHandle  @006641f4  body=36  c=0/3 ---
//   callees: FUN_007c256c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupGridChangedByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupGridChangedByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c256c(*(undefined4 *)(puVar2 + 0x14));
  }
  return (bool)uVar1;
}


// --- GetGroupIDByHandle  @00665c00  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupIDByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupIDByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(puVar1 + 8);
  }
  return iVar2;
}


// --- GetGroupInFrontOfGroupByHandle  @00664348  body=58  c=0/3 ---
//   callees: FUN_007b493c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer):
   Boolean */

bool __stdcall GetGroupInFrontOfGroupByHandle(int grhandle,int togrhandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined *puVar4;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar2,grhandle);
  pDVar2 = GetDMScriptRoot();
  puVar4 = ResolveTaggedHandle((undefined *)pDVar2,togrhandle);
  if ((puVar3 == (undefined *)0x0) || (puVar4 == (undefined *)0x0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b493c(puVar3,puVar4);
  }
  return (bool)uVar1;
}


// --- GetGroupIndexByHandle  @0066383c  body=33  c=0/3 ---
//   callees: FUN_00425a7c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupIndexByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupIndexByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00425a7c();
  }
  return iVar2;
}


// --- GetGroupIntValueByHandle  @00662068  body=39  c=0/3 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _StateMachine_GetVariableInt


/* DWS-native: function GetGroupIntValueByHandle(grhandle: Integer; const key: String): Integer */

int __stdcall GetGroupIntValueByHandle(int grhandle,char *key)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _StateMachine_GetVariableInt(*(undefined4 *)(puVar1 + 0x18),key);
  }
  return iVar2;
}


// --- GetGroupIntValueIndByHandle  @00662b58  body=39  c=0/3 ---
//   callees: FUN_008642f8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer */

int __stdcall GetGroupIntValueIndByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008642f8(*(undefined4 *)(puVar1 + 0x18),index);
  }
  return iVar2;
}


// --- GetGroupIntersectionKoefByHandle  @00664d0c  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupIntersectionKoefByHandle(grhandle: Integer): Float */

float __stdcall GetGroupIntersectionKoefByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0x168);
  }
  return fVar2;
}


// --- GetGroupIsTrackMode  @00665164  body=44  c=0/3 ---
//   callees: FUN_007b5424, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupIsTrackMode(grhandle: Integer): Boolean */

bool __stdcall GetGroupIsTrackMode(int grhandle)

{
  bool bVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    bVar1 = false;
  }
  else {
    iVar3 = FUN_007b5424(puVar2);
    bVar1 = 0 < iVar3;
  }
  return bVar1;
}


// --- GetGroupKeyNameIndByHandle  @00662c50  body=42  c=0/3 ---
//   callees: FUN_00864484, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): String */

char * __stdcall GetGroupKeyNameIndByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,index);
  pcVar2 = (char *)0x0;
  if (puVar1 != (undefined *)0x0) {
    pcVar2 = (char *)FUN_00864484(*(undefined4 *)(puVar1 + 0x18),in_stack_0000000c,grhandle);
  }
  return pcVar2;
}


// --- GetGroupMakeCollectingPointsByHandle  @00662464  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupMakeCollectingPointsByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0xba];
  }
  return (bool)unaff_BL;
}


// --- GetGroupMaxHoleHorizontal  @006646ec  body=36  c=0/3 ---
//   callees: FUN_007c2dbc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMaxHoleHorizontal(grhandle: Integer): Integer */

int __stdcall GetGroupMaxHoleHorizontal(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c2dbc(*(undefined4 *)(puVar1 + 0x14));
  }
  return iVar2;
}


// --- GetGroupMaxHoleVertical  @00664710  body=36  c=0/3 ---
//   callees: FUN_007c2ebc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMaxHoleVertical(grhandle: Integer): Integer */

int __stdcall GetGroupMaxHoleVertical(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c2ebc(*(undefined4 *)(puVar1 + 0x14));
  }
  return iVar2;
}


// --- GetGroupMaxUnbalanceHorizontal  @00664734  body=36  c=0/3 ---
//   callees: FUN_007c2fbc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer */

int __stdcall GetGroupMaxUnbalanceHorizontal(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c2fbc(*(undefined4 *)(puVar1 + 0x14));
  }
  return iVar2;
}


// --- GetGroupMaxUnbalanceVertical  @00664758  body=36  c=0/3 ---
//   callees: FUN_007c2fe0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMaxUnbalanceVertical(grhandle: Integer): Integer */

int __stdcall GetGroupMaxUnbalanceVertical(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c2fe0(*(undefined4 *)(puVar1 + 0x14));
  }
  return iVar2;
}


// --- GetGroupMinDistHandleToEnemyGroupByHandle  @00664148  body=44  c=0/4 ---
//   callees: FUN_007b26a4, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMinDistHandleToEnemyGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    FUN_007b26a4(puVar1);
    iVar2 = _GroupStruct_GetHandle();
  }
  return iVar2;
}


// --- GetGroupMinDistHandleToFriendGroupByHandle  @006641c8  body=44  c=0/4 ---
//   callees: FUN_007b26cc, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMinDistHandleToFriendGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    FUN_007b26cc(puVar1);
    iVar2 = _GroupStruct_GetHandle();
  }
  return iVar2;
}


// --- GetGroupMinDistIndexToEnemyGroupByHandle  @006640f4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMinDistIndexToEnemyGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0x120);
  }
  return iVar2;
}


// --- GetGroupMinDistIndexToFriendGroupByHandle  @00664174  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMinDistIndexToFriendGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0x124);
  }
  return iVar2;
}


// --- GetGroupMinDistToEnemyGroupByHandle  @00664118  body=45  c=0/3 ---
//   callees: FUN_007b263c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Float */

float __stdcall GetGroupMinDistToEnemyGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007b263c();
  }
  return fVar2;
}


// --- GetGroupMinDistToFriendGroupByHandle  @00664198  body=45  c=0/3 ---
//   callees: FUN_007b2670, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Float */

float __stdcall GetGroupMinDistToFriendGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007b2670();
  }
  return fVar2;
}


// --- GetGroupMovementGameObjectsCountByHandle  @00664948  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMovementGameObjectsCountByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0x148);
  }
  return iVar2;
}


// --- GetGroupNameByHandle  @00663724  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGroupNameByHandle(grhandle: Integer): String */

char * __stdcall GetGroupNameByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,in_stack_00000008);
  if (puVar1 == (undefined *)0x0) {
    grhandle = (int)_System_LStrClr((char **)grhandle);
  }
  else {
    _System_LStrAsg((char **)grhandle,*(char **)(puVar1 + 0xc));
  }
  return (char *)grhandle;
}


// --- GetGroupNameByIndex  @00660e88  body=94  c=0/6 ---
//   callees: FUN_007c00f0, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGroupNameByIndex(const playername: String; groupindex: Integer): String
    */

char * __stdcall GetGroupNameByIndex(char *playername,int groupindex)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 in_stack_0000000c;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,groupindex);
  }
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007c00f0(*(undefined4 *)(iVar3 + 0x30),in_stack_0000000c);
  }
  if (iVar3 == 0) {
    playername = _System_LStrClr((char **)playername);
  }
  else {
    _System_LStrAsg((char **)playername,*(char **)(iVar3 + 0xc));
  }
  return playername;
}


// --- GetGroupNoRebuildCmdsByHandle  @00665c6c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupNoRebuildCmdsByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0x1ac];
  }
  return (bool)uVar1;
}


// --- GetGroupPlayerHandleByHandle  @00662a8c  body=39  c=0/3 ---
//   callees: FUN_007b049c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupPlayerHandleByHandle(grhandle: integer): integer */

int __stdcall GetGroupPlayerHandleByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b049c(puVar1);
  }
  return iVar2;
}


// --- GetGroupPositionChangedByHandle  @0066496c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupPositionChangedByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupPositionChangedByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 1;
  }
  else {
    uVar1 = puVar2[0x150];
  }
  return (bool)uVar1;
}


// --- GetGroupPriorityByHandle  @006628f8  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupPriorityByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupPriorityByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0x1c);
  }
  return iVar2;
}


// --- GetGroupRelativeQuarterExtByHandle  @00662a14  body=68  c=0/3 ---
//   callees: FUN_007bf904, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupRelativeQuarterExtByHandle(grhandle1: integer; grhandle2: integer;
   fov: Float): integer */

int __stdcall GetGroupRelativeQuarterExtByHandle(int grhandle1,int grhandle2,float fov)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  uint uVar4;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle1);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,grhandle2);
  if ((puVar2 == (undefined *)0x0) || (puVar3 == (undefined *)0x0)) {
    uVar4 = 0;
  }
  else {
    uVar4 = FUN_007bf904(puVar2,puVar3,extraout_ECX,fov);
    uVar4 = uVar4 & 0x7f;
  }
  return uVar4;
}


// --- GetGroupRelativeQuarterPointExtByHandle  @00662a58  body=51  c=0/3 ---
//   callees: FUN_007bf7f0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupRelativeQuarterPointExtByHandle(grhandle: integer; x: Float; y:
   Float; fov: Float): integer */

int __stdcall GetGroupRelativeQuarterPointExtByHandle(int grhandle,float x,float y,float fov)

{
  DMScriptRoot *root;
  undefined *puVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_007bf7f0(puVar1);
    uVar2 = uVar2 & 0x7f;
  }
  return uVar2;
}


// --- GetGroupRetreatVector  @00665260  body=94  c=0/3 ---
//   callees: FUN_007bfa38, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Float;
   var x,y,z: Float) */

void __stdcall
GetGroupRetreatVector(int grhandle,float radius,float retreatdistance,float *x,float y,float z)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined4 extraout_ECX;
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    FUN_007bfa38(puVar1,&local_10,extraout_ECX,retreatdistance,radius);
    *x = local_10;
    *(undefined4 *)y = local_c;
    *(undefined4 *)z = local_8;
  }
  return;
}


// --- GetGroupSTArrowAngleByHandle  @00662864  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupSTArrowAngleByHandle(grhandle: Integer): Float */

float __stdcall GetGroupSTArrowAngleByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0xd4);
  }
  return fVar2;
}


// --- GetGroupSTOHandleByHandle  @00662768  body=66  c=0/4 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle, _System_IsClass


/* DWS-native: function GetGroupSTOHandleByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupSTOHandleByHandle(int grhandle)

{
  undefined *obj;
  bool bVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    obj = *(undefined **)(puVar2 + 0x34);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007af634);
    if (bVar1) {
      iVar3 = _GroupStruct_GetHandle(obj);
    }
    else {
      iVar3 = *(int *)(puVar2 + 0x34);
    }
  }
  return iVar3;
}


// --- GetGroupSTOTypeByHandle  @0066280c  body=87  c=0/3 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _System_IsClass


/* DWS-native: function GetGroupSTOTypeByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupSTOTypeByHandle(int grhandle)

{
  bool bVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    puVar2 = *(undefined **)(puVar2 + 0x34);
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_007af634);
    if (bVar1) {
      iVar3 = 1;
    }
    else {
      bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_007c31ac);
      if (bVar1) {
        iVar3 = 2;
      }
      else {
        iVar3 = 0;
      }
    }
  }
  return iVar3;
}


// --- GetGroupSmoothPointsEndByHandle  @00662540  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupSmoothPointsEndByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0xbc];
  }
  return (bool)unaff_BL;
}


// --- GetGroupSmoothPointsStartByHandle  @006624f8  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupSmoothPointsStartByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0xbb];
  }
  return (bool)unaff_BL;
}


// --- GetGroupStateCollectingCounterByHandle  @006628b4  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupStateCollectingCounterByHandle(grhandle: integer): Integer */

int __stdcall GetGroupStateCollectingCounterByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0xa8);
  }
  return iVar2;
}


// --- GetGroupStateMachineHandle  @006c5304  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupStateMachineHandle(const grhnd: Integer): Integer */

int __stdcall GetGroupStateMachineHandle(int grhnd)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhnd);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0x18);
  }
  return iVar2;
}


// --- GetGroupStateTargetPositionXByHandle  @00661110  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupStateTargetPositionXByHandle(grhandle: Integer): Float */

float __stdcall GetGroupStateTargetPositionXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(*(int *)(puVar1 + 0x38) + 0x1c);
  }
  return fVar2;
}


// --- GetGroupStateTargetPositionYByHandle  @00661138  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupStateTargetPositionYByHandle(grhandle: Integer): Float */

float __stdcall GetGroupStateTargetPositionYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(*(int *)(puVar1 + 0x38) + 0x20);
  }
  return fVar2;
}


// --- GetGroupStateTargetPositionZByHandle  @00661160  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupStateTargetPositionZByHandle(grhandle: Integer): Float */

float __stdcall GetGroupStateTargetPositionZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(*(int *)(puVar1 + 0x38) + 0x24);
  }
  return fVar2;
}


// --- GetGroupStretchBrushMatName  @00664af4  body=117  c=0/5 ---
//   callees: FUN_00870ab8, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle, _System_LStrClr


/* DWS-native: function GetGroupStretchBrushMatName(grhandle: Integer): String */

char * __stdcall GetGroupStretchBrushMatName(int grhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  char *pcVar4;
  int in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,in_stack_00000008);
  if (puVar2 == (undefined *)0x0) {
    pcVar4 = _System_LStrClr((char **)grhandle);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    if (*(int *)(*(int *)(puVar3 + 0x138) + 0xac) == 0) {
      pcVar4 = _System_LStrClr((char **)grhandle);
    }
    else {
      pDVar1 = GetDMScriptRoot();
      puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
      pcVar4 = (char *)FUN_00870ab8(*(undefined4 *)(*(int *)(puVar3 + 0x138) + 0xac),
                                    *(undefined4 *)(puVar2 + 0x160),grhandle);
    }
  }
  return pcVar4;
}


// --- GetGroupStretchBrushTrackMode  @00664fe4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupStretchBrushTrackMode(grhandle: Integer): Boolean */

bool __stdcall GetGroupStretchBrushTrackMode(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0x104];
  }
  return (bool)uVar1;
}


// --- GetGroupStretchFactorByHandle  @006625d0  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupStretchFactorByHandle(grhandle: Integer): Float */

float __stdcall GetGroupStretchFactorByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0xc0);
  }
  return fVar2;
}


// --- GetGroupStringTagByHandle  @00663758  body=55  c=0/4 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGroupStringTagByHandle(grhandle: Integer): String */

char * __stdcall GetGroupStringTagByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,in_stack_00000008);
  if (puVar1 == (undefined *)0x0) {
    grhandle = (int)_System_LStrClr((char **)grhandle);
  }
  else {
    _System_LStrAsg((char **)grhandle,*(char **)(puVar1 + 0xe0));
  }
  return (char *)grhandle;
}


// --- GetGroupTagByHandle  @006629cc  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupTagByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupTagByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0xd8);
  }
  return iVar2;
}


// --- GetGroupTagControlByHandle  @006649f8  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupTagControlByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupTagControlByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int unaff_EBX;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_EBX = *(int *)(puVar1 + 0x3c);
  }
  return unaff_EBX;
}


// --- GetGroupTestPriorityOptionByHandle  @006626bc  body=68  c=0/4 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGroupTestPriorityOptionByHandle(grhandle: Integer): String */

char * __stdcall GetGroupTestPriorityOptionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,in_stack_00000008);
  if (puVar1 == (undefined *)0x0) {
    grhandle = (int)_System_LStrClr((char **)grhandle);
  }
  else {
    _System_LStrAsg((char **)grhandle,
                    *(char **)(PTR_PTR_008fbde0 +
                              (uint)*(byte *)(*(int *)(puVar1 + 0x10c) + 0x28) * 4));
  }
  return (char *)grhandle;
}


// --- GetGroupTrackTargetProp  @00665190  body=207  c=0/8 ---
//   callees: FUN_004a3564, FUN_00510bbc, FUN_007b52ec, FUN_007b5364, FUN_007b53c0, FUN_007b5424, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GetGroupTrackTargetProp(grhandle: Integer; var ax, az: Float; var aangle:
   Float; var acols: Integer) */

void __stdcall GetGroupTrackTargetProp(int grhandle,float *ax,float az,float *aangle,int *acols)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  float10 in_ST0;
  undefined1 local_1c [12];
  float local_10 [2];
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *ax = 0.0;
    *(undefined4 *)az = 0;
    *aangle = 0.0;
    *acols = 0;
  }
  else {
    iVar2 = FUN_007b5424(puVar1);
    if (iVar2 < 1) {
      *ax = *(float *)(puVar1 + 100);
      *(undefined4 *)az = *(undefined4 *)(puVar1 + 0x6c);
      FUN_004a3564(PTR_DAT_008fc358,local_1c);
      FUN_00510bbc(local_1c,puVar1 + 0x70);
      *aangle = (float)-in_ST0;
      *acols = *(int *)(*(int *)(puVar1 + 0x14) + 0x10);
    }
    else {
      iVar2 = FUN_007b5424(puVar1);
      FUN_007b52ec(puVar1,iVar2 + -1,local_10);
      *ax = local_10[0];
      *(undefined4 *)az = local_8;
      iVar2 = FUN_007b5424(puVar1);
      FUN_007b5364(puVar1,iVar2 + -1,aangle);
      iVar2 = FUN_007b5424(puVar1);
      FUN_007b53c0(puVar1,iVar2 + -1,acols);
    }
  }
  return;
}


// --- GetGroupUncollidedPositionByHandle  @00662700  body=104  c=0/4 ---
//   callees: FUN_0084a5a4, GetDMScriptRoot, ResolveTaggedHandle, _Vector_Init3Reversed


/* DWS-native: function GetGroupUncollidedPositionByHandle(grhandle: Integer; x: Float; y: Float;
   rad: Integer; var resx: Float; var resy: Float): Boolean */

bool __stdcall
GetGroupUncollidedPositionByHandle(int grhandle,float x,float y,int rad,float *resx,float *resy)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  float local_1c [2];
  float local_14;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    *resx = x;
    *resy = y;
    uVar1 = 0;
  }
  else {
    _Vector_Init3Reversed(local_10);
    uVar1 = FUN_0084a5a4(*(undefined4 *)(puVar2 + 0x10c),local_10,local_1c,rad);
    *resx = local_1c[0];
    *resy = local_14;
  }
  return (bool)uVar1;
}


// --- GetGroupUnitsMinMaxDistanceByHandle  @00665730  body=111  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax:
   Float): Boolean */

bool __stdcall GetGroupUnitsMinMaxDistanceByHandle(int grhandle,float *amin,float amax)

{
  DMScriptRoot *root;
  undefined *puVar1;
  bool bVar2;
  
  bVar2 = false;
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (((puVar1 == (undefined *)0x0) || (*(int *)(puVar1 + 0x188) == 0)) ||
     (*(int *)(puVar1 + 0x18c) == 0)) {
    *amin = 0.0;
    *(undefined4 *)amax = 0;
  }
  else {
    *amin = *(float *)(*(int *)(*(int *)(puVar1 + 0x188) + 0xcc) + 0xf8);
    *(undefined4 *)amax = *(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x18c) + 0xcc) + 0xf8);
    bVar2 = true;
  }
  return bVar2;
}


// --- GetGroupUseArrowAngleByHandle  @00662588  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupUseArrowAngleByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0xbd];
  }
  return (bool)unaff_BL;
}


// --- GetGroupValueByHandle  @006611b0  body=55  c=0/4 ---
//   callees: FUN_00863fb4, GetDMScriptRoot, ResolveTaggedHandle, _System_LStrClr


/* DWS-native: function GetGroupValueByHandle(grhandle: Integer; const key: String): String */

char * __stdcall GetGroupValueByHandle(int grhandle,char *key)

{
  DMScriptRoot *root;
  undefined *puVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,(int)key);
  if (puVar1 == (undefined *)0x0) {
    pcVar2 = _System_LStrClr((char **)grhandle);
  }
  else {
    pcVar2 = (char *)FUN_00863fb4(*(undefined4 *)(puVar1 + 0x18),in_stack_0000000c,grhandle);
  }
  return pcVar2;
}


// --- GetGroupValueIndByHandle  @00662b2c  body=42  c=0/3 ---
//   callees: FUN_00864210, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupValueIndByHandle(grhandle: Integer; index: Integer): String */

char * __stdcall GetGroupValueIndByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,index);
  pcVar2 = (char *)0x0;
  if (puVar1 != (undefined *)0x0) {
    pcVar2 = (char *)FUN_00864210(*(undefined4 *)(puVar1 + 0x18),in_stack_0000000c,grhandle);
  }
  return pcVar2;
}


// --- GetGroupVarsCountByHandle  @00662e00  body=36  c=0/3 ---
//   callees: FUN_008644ac, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupVarsCountByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupVarsCountByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008644ac(*(undefined4 *)(puVar1 + 0x18));
  }
  return iVar2;
}


// --- GetGroupVisibleByHandle  @00663e38  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupVisibleByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupVisibleByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0x194];
  }
  return (bool)uVar1;
}


// --- GroupActionsClear  @00665324  body=29  c=0/3 ---
//   callees: FUN_007b5210, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupActionsClear(grhandle: Integer) */

void __stdcall GroupActionsClear(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b5210();
  }
  return;
}


// --- GroupAddGameObjectByHandle  @00660d14  body=54  c=0/4 ---
//   callees: FUN_007b1d74, GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle


/* DWS-native: procedure GroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer) */

void __stdcall GroupAddGameObjectByHandle(int grhandle,int gohandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  TGameObject *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if ((puVar2 != (undefined *)0x0) && (pTVar3 != (TGameObject *)0x0)) {
    FUN_007b1d74(puVar2,pTVar3);
  }
  return;
}


// --- GroupAddTrackPosition  @00665008  body=29  c=0/3 ---
//   callees: FUN_007b521c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupAddTrackPosition(grhandle: Integer) */

void __stdcall GroupAddTrackPosition(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b521c();
  }
  return;
}


// --- GroupApplyByHandle  @00661608  body=29  c=0/3 ---
//   callees: FUN_007b65fc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupApplyByHandle(grhandle: Integer) */

void __stdcall GroupApplyByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b65fc();
  }
  return;
}


// --- GroupApplyExtByHandle  @00661ec4  body=29  c=0/3 ---
//   callees: FUN_007b7264, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupApplyExtByHandle(grhandle: Integer) */

void __stdcall GroupApplyExtByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b7264();
  }
  return;
}


// --- GroupCalcCentralDirectionByHandle  @006658c0  body=29  c=0/3 ---
//   callees: FUN_007b3958, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupCalcCentralDirectionByHandle(grhandle: Integer) */

void __stdcall GroupCalcCentralDirectionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b3958();
  }
  return;
}


// --- GroupCalcCentralPositionAndDirection  @006658e0  body=29  c=0/3 ---
//   callees: FUN_007b3a80, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupCalcCentralPositionAndDirection(grhandle: Integer) */

void __stdcall GroupCalcCentralPositionAndDirection(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b3a80();
  }
  return;
}


// --- GroupCalcCentralPositionByHandle  @00661c0c  body=29  c=0/3 ---
//   callees: FUN_007b39f0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupCalcCentralPositionByHandle(grhandle: Integer) */

void __stdcall GroupCalcCentralPositionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b39f0();
  }
  return;
}


// --- GroupCalcEnemyGroupDataByHandle  @00663c10  body=32  c=0/3 ---
//   callees: FUN_007b2100, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Float) */

void __stdcall GroupCalcEnemyGroupDataByHandle(int grhandle,float maxdist)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b2100();
  }
  return;
}


// --- GroupCalcFriendGroupDataByHandle  @00663d14  body=32  c=0/3 ---
//   callees: FUN_007b24bc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Float) */

void __stdcall GroupCalcFriendGroupDataByHandle(int grhandle,float maxdist)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b24bc();
  }
  return;
}


// --- GroupCancelDelayExecuteStateByHandle  @00665b58  body=29  c=0/3 ---
//   callees: FUN_007b20d8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupCancelDelayExecuteStateByHandle(grhandle: Integer) */

void __stdcall GroupCancelDelayExecuteStateByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b20d8();
  }
  return;
}


// --- GroupClearGameObjectsByHandle  @00660d84  body=29  c=0/3 ---
//   callees: FUN_007b1f20, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupClearGameObjectsByHandle(grhandle: Integer) */

void __stdcall GroupClearGameObjectsByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b1f20();
  }
  return;
}


// --- GroupClearNearestObjectsByHandle  @00662184  body=29  c=0/3 ---
//   callees: FUN_007bdf60, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupClearNearestObjectsByHandle(grhandle: Integer) */

void __stdcall GroupClearNearestObjectsByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bdf60();
  }
  return;
}


// --- GroupClearTrackPosition  @00665028  body=29  c=0/3 ---
//   callees: FUN_007b5274, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupClearTrackPosition(grhandle: Integer) */

void __stdcall GroupClearTrackPosition(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b5274();
  }
  return;
}


// --- GroupDelayExecuteStateByHandle  @00665abc  body=138  c=0/6 ---
//   callees: FUN_007b2058, FUN_00863e74, GetDMScriptRoot, ResolveTaggedHandle, _System_LStrClr, _System_LStrEqu


/* DWS-native: procedure GroupDelayExecuteStateByHandle(grhandle: Integer; const state: String;
   ftime: Float) */

void __stdcall GroupDelayExecuteStateByHandle(int grhandle,char *state,float ftime)

{
  bool bVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_00665b46;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 != (undefined *)0x0) {
    if (*(float *)(puVar2 + 0x1a4) < 0.0) {
      FUN_007b2058(puVar2,state);
    }
    else {
      FUN_00863e74(*(undefined4 *)(puVar2 + 0x18),*(undefined4 *)(puVar2 + 0x1a8),&local_8);
      bVar1 = _System_LStrEqu(local_8,state);
      if (!bVar1) {
        FUN_007b2058(puVar2,state);
      }
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_00665b4d;
  puStack_14 = (undefined1 *)0x665b45;
  _System_LStrClr(&local_8);
  return;
}


// --- GroupDeleteTrackByIndex  @00665144  body=32  c=0/3 ---
//   callees: FUN_007b529c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer) */

void __stdcall GroupDeleteTrackByIndex(int grhandle,int aindex)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b529c(puVar1,aindex);
  }
  return;
}


// --- GroupExecuteStateByHandle  @0066124c  body=82  c=0/5 ---
//   callees: FUN_007b1fb0, GetDMScriptRoot, ResolveTaggedHandle, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure GroupExecuteStateByHandle(grhandle: Integer; const state: String) */

void __stdcall GroupExecuteStateByHandle(int grhandle,char *state)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_0066129e;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  _System_IntfCopy(&local_8,state);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b1fb0(puVar1,local_8);
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006612a5;
  puStack_14 = (undefined1 *)0x66129d;
  _System_LStrClr(&local_8);
  return;
}


// --- GroupExecuteStateForCirclesByHandle  @00664d60  body=304  c=0/13 ---
//   callees: FUN_005103e0, FUN_007b1d58, FUN_007bed44, FUN_007ca4f8, FUN_00863e74, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, ... +5 more


/* DWS-native: procedure GroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: String)
    */

void __stdcall GroupExecuteStateForCirclesByHandle(int grhandle,char *state)

{
  bool bVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar6;
  float10 in_ST7;
  float10 fVar7;
  undefined4 uStack_3c;
  undefined1 *puStack_38;
  undefined1 *puStack_34;
  char *local_24;
  undefined1 local_20 [12];
  float local_14;
  float local_10;
  undefined4 local_c;
  int local_8;
  
  puStack_34 = &stack0xfffffffc;
  local_24 = (char *)0x0;
  puStack_38 = &LAB_00664e90;
  uStack_3c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_3c;
  local_c = 0xffffffff;
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if ((puVar2 != (undefined *)0x0) && (puVar2[0xa4] != '\0')) {
    FUN_007bed44(puVar2);
    local_10 = (float)in_ST0;
    fVar6 = in_ST7;
    iVar3 = _Group_GetCount(puVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_007b1d58(puVar2,iVar3);
        _TTransform_CopyPositionTo(*(undefined4 *)(iVar4 + 0x44),local_20);
        FUN_005103e0(local_20,puVar2 + 100);
        local_14 = (float)in_ST1 / *(float *)(puVar2 + 0x8c);
        local_8 = _System_RoundFloatToInt();
        fVar7 = fVar6;
        iVar5 = _System_RoundFloatToInt();
        if (iVar5 + -1 <= local_8) {
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 200) + 0x28) + 0x10),local_c,
                       &local_24);
          bVar1 = _System_LStrEqu(local_24,state);
          if (bVar1) {
            FUN_007ca4f8(iVar4,local_c);
          }
          else {
            local_c = _StateMachine_GetStateByName
                                (*(undefined4 *)(*(int *)(*(int *)(iVar4 + 200) + 0x28) + 0x10),
                                 state);
            FUN_007ca4f8(iVar4,local_c);
          }
        }
        iVar3 = iVar3 + -1;
        in_ST1 = in_ST2;
        in_ST2 = in_ST3;
        in_ST3 = in_ST4;
        in_ST4 = in_ST5;
        in_ST5 = in_ST6;
        in_ST6 = in_ST7;
        in_ST7 = fVar6;
        fVar6 = fVar7;
      } while (iVar3 != -1);
    }
  }
  *in_FS_OFFSET = uStack_3c;
  puStack_34 = &LAB_00664e97;
  puStack_38 = (undefined1 *)0x664e8f;
  _System_LStrClr(&local_24);
  return;
}


// --- GroupFastCalcCentralPositionByHandle  @00661ff8  body=29  c=0/3 ---
//   callees: FUN_007b3c28, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupFastCalcCentralPositionByHandle(grhandle: Integer) */

void __stdcall GroupFastCalcCentralPositionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b3c28();
  }
  return;
}


// --- GroupHeightReflectByHandle  @00665be0  body=32  c=0/3 ---
//   callees: FUN_007c1f90, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupHeightReflectByHandle(grhandle: Integer) */

void __stdcall GroupHeightReflectByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c1f90(*(undefined4 *)(puVar1 + 0x14));
  }
  return;
}


// --- GroupInvertTurnPositionToGroupByHandle  @00663b0c  body=133  c=0/6 ---
//   callees: FUN_004a3308, FUN_004a3564, FUN_007b3c28, FUN_007b4520, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle:
   Integer; speed: Float; time: Float; var posx: Float; var posz: Float) */

void __stdcall
GroupInvertTurnPositionToGroupByHandle
          (int grhandle,int togrhandle,float speed,float time,float *posx,float *posz)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  float local_10 [2];
  float local_8;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((puVar2 == (undefined *)0x0) || (puVar3 == (undefined *)0x0)) {
    *posx = 0.0;
    *posz = 0.0;
  }
  else {
    FUN_007b3c28(puVar3);
    FUN_004a3308(puVar3 + 0x54,local_28);
    FUN_004a3564(local_28,local_1c);
    FUN_007b4520(puVar2,local_1c,local_10,time,speed);
    *posx = local_10[0];
    *posz = local_8;
  }
  return;
}


// --- GroupRebuildCmds  @006652c0  body=29  c=0/3 ---
//   callees: FUN_007be054, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupRebuildCmds(grhandle: Integer) */

void __stdcall GroupRebuildCmds(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007be054();
  }
  return;
}


// --- GroupRemoveGameObjectByHandle  @00660d4c  body=54  c=0/4 ---
//   callees: FUN_007b1ed0, GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle


/* DWS-native: procedure GroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer) */

void __stdcall GroupRemoveGameObjectByHandle(int grhandle,int gohandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  TGameObject *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if ((puVar2 != (undefined *)0x0) && (pTVar3 != (TGameObject *)0x0)) {
    FUN_007b1ed0(puVar2,pTVar3);
  }
  return;
}


// --- GroupResetLastTimeFastCalcCentralPosition  @006658a0  body=29  c=0/3 ---
//   callees: FUN_007bff88, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupResetLastTimeFastCalcCentralPosition(grhandle: Integer) */

void __stdcall GroupResetLastTimeFastCalcCentralPosition(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bff88();
  }
  return;
}


// --- GroupSwitchToByHandle  @00660c64  body=35  c=0/3 ---
//   callees: FUN_00863a38, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSwitchToByHandle(grhandle: Integer; const state: String) */

void __stdcall GroupSwitchToByHandle(int grhandle,char *state)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_00863a38(*(undefined4 *)(puVar1 + 0x18),state);
  }
  return;
}


// --- GroupTurnPositionToGroupByHandle  @00663b94  body=122  c=0/5 ---
//   callees: FUN_004a3308, FUN_007b3c28, FUN_007b4520, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer;
   speed: Float; time: Float; var posx: Float; var posz: Float) */

void __stdcall
GroupTurnPositionToGroupByHandle
          (int grhandle,int togrhandle,float speed,float time,float *posx,float *posz)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  undefined1 local_1c [12];
  float local_10 [2];
  float local_8;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((puVar2 == (undefined *)0x0) || (puVar3 == (undefined *)0x0)) {
    *posx = 0.0;
    *posz = 0.0;
  }
  else {
    FUN_007b3c28(puVar3);
    FUN_004a3308(puVar3 + 0x54,local_1c);
    FUN_007b4520(puVar2,local_1c,local_10,time,speed);
    *posx = local_10[0];
    *posz = local_8;
  }
  return;
}


// --- GroupTurnToGroupByHandle  @00661d0c  body=50  c=0/3 ---
//   callees: FUN_007b4578, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer) */

void __stdcall GroupTurnToGroupByHandle(int grhandle,int grhandletarget)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,grhandletarget);
  if (puVar2 != (undefined *)0x0) {
    FUN_007b4578(puVar2,puVar3);
  }
  return;
}


// --- GroupWidthReflectByHandle  @00665bc0  body=32  c=0/3 ---
//   callees: FUN_007c1edc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupWidthReflectByHandle(grhandle: Integer) */

void __stdcall GroupWidthReflectByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c1edc(*(undefined4 *)(puVar1 + 0x14));
  }
  return;
}


// --- IsGroupByHandle  @0060de08  body=25  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function IsGroupByHandle(grhandle: Integer): Boolean */

bool __stdcall IsGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  return puVar1 != (undefined *)0x0;
}


// --- SetGroupAdditingModeByHandle  @00664804  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean) */

void __stdcall SetGroupAdditingModeByHandle(int grhandle,bool additingmode)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0x144] = additingmode;
  }
  return;
}


// --- SetGroupAlignmentToFlagmanByHandle  @006656a0  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean) */

void __stdcall SetGroupAlignmentToFlagmanByHandle(int grhandle,bool aenabled)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0x184] = aenabled;
  }
  return;
}


// --- SetGroupBoolValueByHandle  @00662adc  body=38  c=0/3 ---
//   callees: FUN_008641d8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupBoolValueByHandle(grhandle: Integer; const key: String; value:
   Boolean) */

void __stdcall SetGroupBoolValueByHandle(int grhandle,char *key,bool value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_008641d8(*(undefined4 *)(puVar1 + 0x18),key,value);
  }
  return;
}


// --- SetGroupBoolValueIndByHandle  @00662c28  body=38  c=0/3 ---
//   callees: FUN_0086444c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value:
   Boolean) */

void __stdcall SetGroupBoolValueIndByHandle(int grhandle,int index,bool value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_0086444c(*(undefined4 *)(puVar1 + 0x18),index,value);
  }
  return;
}


// --- SetGroupCCDirToPosByHandle  @00664924  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean) */

void __stdcall SetGroupCCDirToPosByHandle(int grhandle,bool ccdirtopos)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0x145] = ccdirtopos;
  }
  return;
}


// --- SetGroupCancelCollectingByHandle  @00664a3c  body=29  c=0/3 ---
//   callees: FUN_007b04d4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupCancelCollectingByHandle(grhandle: Integer) */

void __stdcall SetGroupCancelCollectingByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b04d4();
  }
  return;
}


// --- SetGroupCircularByHandle  @00662918  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupCircularByHandle(grhandle: integer; circular: Boolean) */

void __stdcall SetGroupCircularByHandle(int grhandle,bool circular)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0xa3] = circular;
  }
  return;
}


// --- SetGroupCollectingIndexByHandle  @006656e8  body=32  c=0/3 ---
//   callees: FUN_007c02d8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer) */

void __stdcall SetGroupCollectingIndexByHandle(int grhandle,int aindex)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007c02d8(puVar1,aindex);
  }
  return;
}


// --- SetGroupCollectingPointsMinAngleByHandle  @00662488  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupCollectingPointsMinAngleByHandle(grhandle: integer; aminangle:
   Float) */

void __stdcall SetGroupCollectingPointsMinAngleByHandle(int grhandle,float aminangle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0xc4) = aminangle;
  }
  return;
}


// --- SetGroupCollidedStateNameByHandle  @00662ca4  body=111  c=0/7 ---
//   callees: FUN_007b1d58, FUN_007ce44c, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure SetGroupCollidedStateNameByHandle(grhandle: Integer; const statename:
   String) */

void __stdcall SetGroupCollidedStateNameByHandle(int grhandle,char *statename)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_00662d13;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  _System_IntfCopy(&local_8,statename);
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        uVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_007ce44c(uVar3,local_8);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00662d1a;
  puStack_18 = (undefined1 *)0x662d12;
  _System_LStrClr(&local_8);
  return;
}


// --- SetGroupCollisionDetectionByHandle  @00663a14  body=78  c=0/5 ---
//   callees: FUN_007b1d58, FUN_0081fe20, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount


/* DWS-native: procedure SetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection:
   Boolean) */

void __stdcall SetGroupCollisionDetectionByHandle(int grhandle,bool collisiondetection)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined3 in_stack_00000009;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_0081fe20(*(undefined4 *)(iVar3 + 0x98),_collisiondetection);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupCollisionPriorityByHandle  @006625f8  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupCollisionPriorityByHandle(grhandle: integer; collisionpriority:
   Integer) */

void __stdcall SetGroupCollisionPriorityByHandle(int grhandle,int collisionpriority)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(int *)(*(int *)(puVar1 + 0x10c) + 0x14) = collisionpriority;
  }
  return;
}


// --- SetGroupCollisionStateNamesByHandle  @00662da4  body=89  c=0/6 ---
//   callees: FUN_007b1d58, FUN_007ce44c, FUN_007ce4cc, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount


/* DWS-native: procedure SetGroupCollisionStateNamesByHandle(grhandle: Integer; const
   collidedstatename: String; const uncollidedstatename: String) */

void __stdcall
SetGroupCollisionStateNamesByHandle(int grhandle,char *collidedstatename,char *uncollidedstatename)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        uVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_007ce44c(uVar3,collidedstatename);
        uVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_007ce4cc(uVar3,uncollidedstatename);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- SetGroupEnabledByHandle  @00660c10  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean) */

void __stdcall SetGroupEnabledByHandle(int grhandle,bool Enabled)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0x30] = Enabled;
  }
  return;
}


// --- SetGroupFlagmanHandleByHandle  @00664bec  body=50  c=0/4 ---
//   callees: FUN_007b1eec, GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle


/* DWS-native: procedure SetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer) */

void __stdcall SetGroupFlagmanHandleByHandle(int grhandle,int gohandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  TGameObject *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (puVar2 != (undefined *)0x0) {
    FUN_007b1eec(puVar2,pTVar3);
  }
  return;
}


// --- SetGroupFloatValueByHandle  @00662138  body=38  c=0/3 ---
//   callees: FUN_00864040, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupFloatValueByHandle(grhandle: Integer; const key: String; value:
   Float) */

void __stdcall SetGroupFloatValueByHandle(int grhandle,char *key,float value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_00864040(*(undefined4 *)(puVar1 + 0x18),key,extraout_ECX,value);
  }
  return;
}


// --- SetGroupFloatValueIndByHandle  @00662bd4  body=38  c=0/3 ---
//   callees: FUN_0086429c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value:
   Float) */

void __stdcall SetGroupFloatValueIndByHandle(int grhandle,int index,float value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_0086429c(*(undefined4 *)(puVar1 + 0x18),index,extraout_ECX,value);
  }
  return;
}


// --- SetGroupHDefragBalanceMode  @006645cc  body=69  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean) */

void __stdcall SetGroupHDefragBalanceMode(int grhandle,bool mode)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    if (mode) {
      *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) = *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) | 8;
    }
    else {
      *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) = *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) & 0xf7;
    }
  }
  return;
}


// --- SetGroupHDefragHoleMode  @00664534  body=69  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean) */

void __stdcall SetGroupHDefragHoleMode(int grhandle,bool mode)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    if (mode) {
      *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) = *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) | 4;
    }
    else {
      *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) = *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) & 0xfb;
    }
  }
  return;
}


// --- SetGroupIntValueByHandle  @00662090  body=38  c=0/3 ---
//   callees: FUN_008640f4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupIntValueByHandle(grhandle: Integer; const key: String; value:
   Integer) */

void __stdcall SetGroupIntValueByHandle(int grhandle,char *key,int value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_008640f4(*(undefined4 *)(puVar1 + 0x18),key,value);
  }
  return;
}


// --- SetGroupIntValueIndByHandle  @00662b80  body=38  c=0/3 ---
//   callees: FUN_00864350, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value:
   Integer) */

void __stdcall SetGroupIntValueIndByHandle(int grhandle,int index,int value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_00864350(*(undefined4 *)(puVar1 + 0x18),index,value);
  }
  return;
}


// --- SetGroupIntersectionKoefByHandle  @00664d3c  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Float) */

void __stdcall SetGroupIntersectionKoefByHandle(int grhandle,float akoef)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0x168) = akoef;
  }
  return;
}


// --- SetGroupKeyNameIndByHandle  @00662c7c  body=38  c=0/3 ---
//   callees: FUN_008644a0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name:
   String) */

void __stdcall SetGroupKeyNameIndByHandle(int grhandle,int index,char *name)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_008644a0(*(undefined4 *)(puVar1 + 0x18),index,name);
  }
  return;
}


// --- SetGroupMakeCollectingPointsByHandle  @00662440  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupMakeCollectingPointsByHandle(grhandle: integer;
   makecollectingpoints: boolean) */

void __stdcall SetGroupMakeCollectingPointsByHandle(int grhandle,bool makecollectingpoints)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0xba] = makecollectingpoints;
  }
  return;
}


// --- SetGroupNameByHandle  @00663814  body=39  c=0/3 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _System_LStrAsg


/* DWS-native: procedure SetGroupNameByHandle(grhandle: Integer; const name: String) */

void __stdcall SetGroupNameByHandle(int grhandle,char *name)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    _System_LStrAsg((char **)(puVar1 + 0xc),name);
  }
  return;
}


// --- SetGroupNoRebuildCmdsByHandle  @00665c48  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean) */

void __stdcall SetGroupNoRebuildCmdsByHandle(int grhandle,bool val)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0x1ac] = val;
  }
  return;
}


// --- SetGroupOnStateCollectingPointReachedByHandle  @00664a5c  body=42  c=0/3 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _System_LStrAsg


/* DWS-native: procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const
   state: String) */

void __stdcall SetGroupOnStateCollectingPointReachedByHandle(int grhandle,char *state)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    _System_LStrAsg((char **)(puVar1 + 0x158),state);
  }
  return;
}


// --- SetGroupPriorityByHandle  @006628d8  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupPriorityByHandle(priority: Integer; grhandle: Integer) */

void __stdcall SetGroupPriorityByHandle(int priority,int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(int *)(puVar1 + 0x1c) = priority;
  }
  return;
}


// --- SetGroupSTArrowAngleByHandle  @00662894  body=32  c=0/3 ---
//   callees: FUN_007bfd1c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Float) */

void __stdcall SetGroupSTArrowAngleByHandle(int grhandle,float angle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bfd1c();
  }
  return;
}


// --- SetGroupSTOHandleByHandle  @006627ac  body=96  c=0/4 ---
//   callees: FUN_007b1f54, GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle


/* DWS-native: procedure SetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer) */

void __stdcall SetGroupSTOHandleByHandle(int grhandle,int stohandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  TGameObject *pTVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  if (puVar2 != (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = ResolveTaggedHandle((undefined *)pDVar1,stohandle);
    if (puVar3 == (undefined *)0x0) {
      pDVar1 = GetDMScriptRoot();
      pTVar4 = ValidateGameObjectHandle((undefined *)pDVar1,stohandle);
      if (pTVar4 == (TGameObject *)0x0) {
        FUN_007b1f54(puVar2,0);
      }
      else {
        FUN_007b1f54(puVar2,stohandle);
      }
    }
    else {
      FUN_007b1f54(puVar2,puVar3);
    }
  }
  return;
}


// --- SetGroupSmoothPointsEndByHandle  @0066251c  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupSmoothPointsEndByHandle(grhandle: integer; smoothpointsend:
   boolean) */

void __stdcall SetGroupSmoothPointsEndByHandle(int grhandle,bool smoothpointsend)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0xbc] = smoothpointsend;
  }
  return;
}


// --- SetGroupSmoothPointsStartByHandle  @006624d4  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupSmoothPointsStartByHandle(grhandle: integer; smoothpointsstart:
   boolean) */

void __stdcall SetGroupSmoothPointsStartByHandle(int grhandle,bool smoothpointsstart)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0xbb] = smoothpointsstart;
  }
  return;
}


// --- SetGroupStateTargetPositionByHandle  @006620b8  body=73  c=0/3 ---
//   callees: FUN_00890d34, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupStateTargetPositionByHandle(grhandle: Integer; x: Float; y: Float;
   z: Float) */

void __stdcall SetGroupStateTargetPositionByHandle(int grhandle,float x,float y,float z)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_00890d34(*(undefined4 *)(puVar1 + 0x38),0,extraout_ECX,x);
    FUN_00890d34(*(undefined4 *)(puVar1 + 0x38),1,extraout_ECX_00,y);
    FUN_00890d34(*(undefined4 *)(puVar1 + 0x38),2,extraout_ECX_01,z);
  }
  return;
}


// --- SetGroupStretchBrushMatName  @00664a88  body=107  c=0/4 ---
//   callees: FUN_00870ae0, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure SetGroupStretchBrushMatName(grhandle: Integer; const matname: String) */

void __stdcall SetGroupStretchBrushMatName(int grhandle,char *matname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  if (puVar2 != (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    if (*(int *)(*(int *)(puVar3 + 0x138) + 0xac) == 0) {
      *(undefined4 *)(puVar2 + 0x160) = 0xffffffff;
    }
    else {
      pDVar1 = GetDMScriptRoot();
      puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
      uVar4 = FUN_00870ae0(*(undefined4 *)(*(int *)(puVar3 + 0x138) + 0xac),matname);
      *(undefined4 *)(puVar2 + 0x160) = uVar4;
    }
  }
  return;
}


// --- SetGroupStretchFactorByHandle  @006625ac  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupStretchFactorByHandle(grhandle: integer; stretchfactor: Float) */

void __stdcall SetGroupStretchFactorByHandle(int grhandle,float stretchfactor)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0xc0) = stretchfactor;
  }
  return;
}


// --- SetGroupStringTagByHandle  @00663790  body=42  c=0/3 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _System_LStrAsg


/* DWS-native: procedure SetGroupStringTagByHandle(grhandle: Integer; const tag: String) */

void __stdcall SetGroupStringTagByHandle(int grhandle,char *tag)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    _System_LStrAsg((char **)(puVar1 + 0xe0),tag);
  }
  return;
}


// --- SetGroupTagByHandle  @006629f0  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupTagByHandle(grhandle: Integer; tag: Integer) */

void __stdcall SetGroupTagByHandle(int grhandle,int tag)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(int *)(puVar1 + 0xd8) = tag;
  }
  return;
}


// --- SetGroupTagControlByHandle  @006649d8  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer) */

void __stdcall SetGroupTagControlByHandle(int grhandle,int tagcontrol)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(int *)(puVar1 + 0x3c) = tagcontrol;
  }
  return;
}


// --- SetGroupTestPriorityOptionByHandle  @00662644  body=105  c=0/5 ---
//   callees: FUN_00895358, GetDMScriptRoot, ResolveTaggedHandle, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure SetGroupTestPriorityOptionByHandle(grhandle: integer; tpo: String) */

void __stdcall SetGroupTestPriorityOptionByHandle(int grhandle,char *tpo)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x662650;
  _System_LStrAddRef(tpo);
  puStack_10 = &LAB_006626ad;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 != (undefined *)0x0) {
    uVar1 = FUN_00895358(PTR_PTR_008fbde0,7,tpo,*(undefined1 *)(*(int *)(puVar2 + 0x10c) + 0x28));
    *(undefined1 *)(*(int *)(puVar2 + 0x10c) + 0x28) = uVar1;
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006626b4;
  puStack_10 = (undefined1 *)0x6626ac;
  _System_LStrClr(&tpo);
  return;
}


// --- SetGroupUncollidedStateNameByHandle  @00662d24  body=111  c=0/7 ---
//   callees: FUN_007b1d58, FUN_007ce4cc, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure SetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename:
   String) */

void __stdcall SetGroupUncollidedStateNameByHandle(int grhandle,char *statename)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_00662d93;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  _System_IntfCopy(&local_8,statename);
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        uVar3 = FUN_007b1d58(puVar1,iVar2);
        FUN_007ce4cc(uVar3,local_8);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00662d9a;
  puStack_18 = (undefined1 *)0x662d92;
  _System_LStrClr(&local_8);
  return;
}


// --- SetGroupUseArrowAngleByHandle  @00662564  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupUseArrowAngleByHandle(grhandle: integer; usearrowangle: boolean) */

void __stdcall SetGroupUseArrowAngleByHandle(int grhandle,bool usearrowangle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0xbd] = usearrowangle;
  }
  return;
}


// --- SetGroupVDefragBalanceMode  @00664618  body=69  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean) */

void __stdcall SetGroupVDefragBalanceMode(int grhandle,bool mode)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    if (mode) {
      *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) = *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) | 2;
    }
    else {
      *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) = *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) & 0xfd;
    }
  }
  return;
}


// --- SetGroupVDefragHoleMode  @00664580  body=69  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean) */

void __stdcall SetGroupVDefragHoleMode(int grhandle,bool mode)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    if (mode) {
      *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) = *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) | 1;
    }
    else {
      *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) = *(byte *)(*(int *)(puVar1 + 0x14) + 0x3a) & 0xfe;
    }
  }
  return;
}


// --- SetGroupValueByHandle  @00661188  body=38  c=0/3 ---
//   callees: FUN_00863fd0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupValueByHandle(grhandle: Integer; const key: String; const value:
   String) */

void __stdcall SetGroupValueByHandle(int grhandle,char *key,char *value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_00863fd0(*(undefined4 *)(puVar1 + 0x18),key,value);
  }
  return;
}


// --- SetGroupValueIndByHandle  @00662b04  body=38  c=0/3 ---
//   callees: FUN_0086422c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value:
   String) */

void __stdcall SetGroupValueIndByHandle(int grhandle,int index,char *value)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_0086422c(*(undefined4 *)(puVar1 + 0x18),index,value);
  }
  return;
}


// --- SetGroupVarsCountByHandle  @00662e24  body=35  c=0/3 ---
//   callees: FUN_008644b8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupVarsCountByHandle(grhandle: Integer; count: Integer) */

void __stdcall SetGroupVarsCountByHandle(int grhandle,int count)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_008644b8(*(undefined4 *)(puVar1 + 0x18),count);
  }
  return;
}


// --- SetGroupVisibleByHandle  @00663e18  body=32  c=0/3 ---
//   callees: FUN_007bff48, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupVisibleByHandle(grhandle: Integer; visible: Boolean) */

void __stdcall SetGroupVisibleByHandle(int grhandle,bool visible)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bff48(puVar1,visible);
  }
  return;
}


