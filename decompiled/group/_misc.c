// =============================================================== //
// Bucket: group/_misc
// Functions: 186
// =============================================================== //
//
// Table of contents:
//   ApplyGroupStretchBrush                                       @ 006951b4  body=29, callers=0
//   CreateGroupByPlHandle                                        @ 00660cd8  body=57, callers=0
//   DoGroupProcLogic0                                            @ 0066592c  body=279, callers=0
//   GetGroupActionsCount                                         @ 006652e0  body=33, callers=0
//   GetGroupAdditingModeByHandle                                 @ 006647e0  body=34, callers=0
//   GetGroupAlignmentToFlagmanByHandle                           @ 006656c4  body=34, callers=0
//   GetGroupArmyIndexByHandle                                    @ 00664a18  body=35, callers=0
//   GetGroupBVRayCastIntersectedByHandle                         @ 00665a54  body=34, callers=0
//   GetGroupBaseReflectedByHandle                                @ 00662984  body=34, callers=0
//   GetGroupBetweenCoordsHandle                                  @ 00664098  body=89, callers=0
//   GetGroupBoolValueByHandle                                    @ 00662ab4  body=39, callers=0
//   GetGroupBoolValueIndByHandle                                 @ 00662bfc  body=41, callers=0
//   GetGroupCCDirToPosByHandle                                   @ 00664900  body=34, callers=0
//   GetGroupCenterDirectionByHandle                              @ 00664990  body=70, callers=0
//   GetGroupCheckLineToGroup                                     @ 00664bac  body=61, callers=0
//   GetGroupCircularBuildedByHandle                              @ 00662960  body=34, callers=0
//   GetGroupCircularByHandle                                     @ 0066293c  body=34, callers=0
//   GetGroupCollectingIndexByHandle                              @ 00665708  body=37, callers=0
//   GetGroupCollectingPointsMinAngleByHandle                     @ 006624ac  body=38, callers=0
//   GetGroupCollisionPriorityByHandle                            @ 0066261c  body=37, callers=0
//   GetGroupComeToGroupByHandle                                  @ 00664850  body=85, callers=0
//   GetGroupComeToGroupNoTestByHandle                            @ 006648a8  body=85, callers=0
//   GetGroupControlModeIntByHandle                               @ 00665900  body=43, callers=0
//   GetGroupCountGameObjectsByHandle                             @ 00660da4  body=33, callers=0
//   GetGroupCountNearestObjectsByHandle                          @ 00662160  body=33, callers=0
//   GetGroupCountOfEnemyGroupByHandle                            @ 00663c30  body=33, callers=0
//   GetGroupCountOfFriendGroupByHandle                           @ 00663d34  body=33, callers=0
//   GetGroupCurrentGRHandle                                      @ 006610ec  body=33, callers=0
//   GetGroupCurrentGroupName                                     @ 006610b4  body=55, callers=0
//   GetGroupCurrentPlayerName                                    @ 00661078  body=60, callers=0
//   GetGroupCurrentStateByHandle                                 @ 00660c30  body=52, callers=0
//   GetGroupDefragBalanceModes                                   @ 006646a8  body=66, callers=0
//   GetGroupDefragHoleModes                                      @ 00664664  body=66, callers=0
//   GetGroupDelayExecuteStateNameByHandle                        @ 00665a78  body=67, callers=0
//   GetGroupDirectPathToGroup                                    @ 00663e5c  body=58, callers=0
//   GetGroupDirectVisibleGroupByHandle                           @ 00664b6c  body=64, callers=0
//   GetGroupEnabledByHandle                                      @ 00660bf0  body=31, callers=0
//   GetGroupEndPointsCount                                       @ 00665620  body=125, callers=0
//   GetGroupEnemyCountInQuarterByHandle                          @ 006643ac  body=39, callers=0
//   GetGroupEnemyGRHandleInAreaByHandle                          @ 00663860  body=211, callers=0
//   GetGroupEnemyGroupDataDistByHandle                           @ 00663c84  body=48, callers=0
//   GetGroupEnemyGroupDataHandleByHandle                         @ 00663c54  body=47, callers=0
//   GetGroupEnemyGroupDataHisRQByHandle                          @ 00663ce4  body=45, callers=0
//   GetGroupEnemyGroupDataMyRQByHandle                           @ 00663cb4  body=45, callers=0
//   GetGroupEvadeFromGroupByHandle                               @ 0066477c  body=100, callers=0
//   GetGroupExistEnemyInDistByHandle                             @ 00664498  body=36, callers=0
//   GetGroupExistEnemyInQuarterByHandle                          @ 006644e4  body=39, callers=0
//   GetGroupExistFriendInDistByHandle                            @ 00664474  body=36, callers=0
//   GetGroupExistFriendInQuarterByHandle                         @ 006644bc  body=39, callers=0
//   GetGroupFastDistanceToGroupByHandle                          @ 00663e98  body=72, callers=0
//   GetGroupFinalReflectedByHandle                               @ 006629a8  body=34, callers=0
//   GetGroupFlagmanHandleByHandle                                @ 00664c20  body=34, callers=0
//   GetGroupFloatValueByHandle                                   @ 00662104  body=51, callers=0
//   GetGroupFloatValueIndByHandle                                @ 00662ba8  body=44, callers=0
//   GetGroupGOHandleByGOIndexByHandle                            @ 00660dc8  body=42, callers=0
//   GetGroupGridChangedByHandle                                  @ 006641f4  body=36, callers=0
//   GetGroupIDByHandle                                           @ 00665c00  body=31, callers=0
//   GetGroupInFrontOfGroupByHandle                               @ 00664348  body=58, callers=0
//   GetGroupIndexByHandle                                        @ 0066383c  body=33, callers=0
//   GetGroupIntValueByHandle                                     @ 00662068  body=39, callers=0
//   GetGroupIntValueIndByHandle                                  @ 00662b58  body=39, callers=0
//   GetGroupIntersectionKoefByHandle                             @ 00664d0c  body=45, callers=0
//   GetGroupIsTrackMode                                          @ 00665164  body=44, callers=0
//   GetGroupKeyNameIndByHandle                                   @ 00662c50  body=42, callers=0
//   GetGroupMakeCollectingPointsByHandle                         @ 00662464  body=34, callers=0
//   GetGroupMaxHoleHorizontal                                    @ 006646ec  body=36, callers=0
//   GetGroupMaxHoleVertical                                      @ 00664710  body=36, callers=0
//   GetGroupMaxUnbalanceHorizontal                               @ 00664734  body=36, callers=0
//   GetGroupMaxUnbalanceVertical                                 @ 00664758  body=36, callers=0
//   GetGroupMinDistHandleToEnemyGroupByHandle                    @ 00664148  body=44, callers=0
//   GetGroupMinDistHandleToFriendGroupByHandle                   @ 006641c8  body=44, callers=0
//   GetGroupMinDistIndexToEnemyGroupByHandle                     @ 006640f4  body=34, callers=0
//   GetGroupMinDistIndexToFriendGroupByHandle                    @ 00664174  body=34, callers=0
//   GetGroupMinDistToEnemyGroupByHandle                          @ 00664118  body=45, callers=0
//   GetGroupMinDistToFriendGroupByHandle                         @ 00664198  body=45, callers=0
//   GetGroupMovementGameObjectsCountByHandle                     @ 00664948  body=34, callers=0
//   GetGroupNameByHandle                                         @ 00663724  body=52, callers=0
//   GetGroupNameByIndex                                          @ 00660e88  body=94, callers=0
//   GetGroupNoRebuildCmdsByHandle                                @ 00665c6c  body=34, callers=0
//   GetGroupPlayerHandleByHandle                                 @ 00662a8c  body=39, callers=0
//   GetGroupPositionChangedByHandle                              @ 0066496c  body=34, callers=0
//   GetGroupPriorityByHandle                                     @ 006628f8  body=31, callers=0
//   GetGroupRelativeQuarterExtByHandle                           @ 00662a14  body=68, callers=0
//   GetGroupRelativeQuarterPointExtByHandle                      @ 00662a58  body=51, callers=0
//   GetGroupRetreatVector                                        @ 00665260  body=94, callers=0
//   GetGroupSTArrowAngleByHandle                                 @ 00662864  body=45, callers=0
//   GetGroupSTOHandleByHandle                                    @ 00662768  body=66, callers=0
//   GetGroupSTOTypeByHandle                                      @ 0066280c  body=87, callers=0
//   GetGroupSmoothPointsEndByHandle                              @ 00662540  body=34, callers=0
//   GetGroupSmoothPointsStartByHandle                            @ 006624f8  body=34, callers=0
//   GetGroupStateCollectingCounterByHandle                       @ 006628b4  body=35, callers=0
//   GetGroupStateMachineHandle                                   @ 006c5304  body=31, callers=0
//   GetGroupStateTargetPositionXByHandle                         @ 00661110  body=38, callers=0
//   GetGroupStateTargetPositionYByHandle                         @ 00661138  body=38, callers=0
//   GetGroupStateTargetPositionZByHandle                         @ 00661160  body=38, callers=0
//   GetGroupStretchBrushMatName                                  @ 00664af4  body=117, callers=0
//   GetGroupStretchBrushTrackMode                                @ 00664fe4  body=34, callers=0
//   GetGroupStretchFactorByHandle                                @ 006625d0  body=38, callers=0
//   GetGroupStringTagByHandle                                    @ 00663758  body=55, callers=0
//   GetGroupTagByHandle                                          @ 006629cc  body=35, callers=0
//   GetGroupTagControlByHandle                                   @ 006649f8  body=31, callers=0
//   GetGroupTestPriorityOptionByHandle                           @ 006626bc  body=68, callers=0
//   GetGroupTrackTargetProp                                      @ 00665190  body=207, callers=0
//   GetGroupUncollidedPositionByHandle                           @ 00662700  body=104, callers=0
//   GetGroupUnitsMinMaxDistanceByHandle                          @ 00665730  body=111, callers=0
//   GetGroupUseArrowAngleByHandle                                @ 00662588  body=34, callers=0
//   GetGroupValueByHandle                                        @ 006611b0  body=55, callers=0
//   GetGroupValueIndByHandle                                     @ 00662b2c  body=42, callers=0
//   GetGroupVarsCountByHandle                                    @ 00662e00  body=36, callers=0
//   GetGroupVisibleByHandle                                      @ 00663e38  body=34, callers=0
//   GroupActionsClear                                            @ 00665324  body=29, callers=0
//   GroupAddGameObjectByHandle                                   @ 00660d14  body=54, callers=0
//   GroupAddTrackPosition                                        @ 00665008  body=29, callers=0
//   GroupApplyByHandle                                           @ 00661608  body=29, callers=0
//   GroupApplyExtByHandle                                        @ 00661ec4  body=29, callers=0
//   GroupCalcCentralDirectionByHandle                            @ 006658c0  body=29, callers=0
//   GroupCalcCentralPositionAndDirection                         @ 006658e0  body=29, callers=0
//   GroupCalcCentralPositionByHandle                             @ 00661c0c  body=29, callers=0
//   GroupCalcEnemyGroupDataByHandle                              @ 00663c10  body=32, callers=0
//   GroupCalcFriendGroupDataByHandle                             @ 00663d14  body=32, callers=0
//   GroupCancelDelayExecuteStateByHandle                         @ 00665b58  body=29, callers=0
//   GroupClearGameObjectsByHandle                                @ 00660d84  body=29, callers=0
//   GroupClearNearestObjectsByHandle                             @ 00662184  body=29, callers=0
//   GroupClearTrackPosition                                      @ 00665028  body=29, callers=0
//   GroupDelayExecuteStateByHandle                               @ 00665abc  body=138, callers=0
//   GroupDeleteTrackByIndex                                      @ 00665144  body=32, callers=0
//   GroupExecuteStateByHandle                                    @ 0066124c  body=82, callers=0
//   GroupExecuteStateForCirclesByHandle                          @ 00664d60  body=304, callers=0
//   GroupFastCalcCentralPositionByHandle                         @ 00661ff8  body=29, callers=0
//   GroupHeightReflectByHandle                                   @ 00665be0  body=32, callers=0
//   GroupInvertTurnPositionToGroupByHandle                       @ 00663b0c  body=133, callers=0
//   GroupRebuildCmds                                             @ 006652c0  body=29, callers=0
//   GroupRemoveGameObjectByHandle                                @ 00660d4c  body=54, callers=0
//   GroupResetLastTimeFastCalcCentralPosition                    @ 006658a0  body=29, callers=0
//   GroupSwitchToByHandle                                        @ 00660c64  body=35, callers=0
//   GroupTurnPositionToGroupByHandle                             @ 00663b94  body=122, callers=0
//   GroupTurnToGroupByHandle                                     @ 00661d0c  body=50, callers=0
//   GroupWidthReflectByHandle                                    @ 00665bc0  body=32, callers=0
//   IsGroupByHandle                                              @ 0060de08  body=25, callers=0
//   SetGroupAdditingModeByHandle                                 @ 00664804  body=33, callers=0
//   SetGroupAlignmentToFlagmanByHandle                           @ 006656a0  body=33, callers=0
//   SetGroupBoolValueByHandle                                    @ 00662adc  body=38, callers=0
//   SetGroupBoolValueIndByHandle                                 @ 00662c28  body=38, callers=0
//   SetGroupCCDirToPosByHandle                                   @ 00664924  body=33, callers=0
//   SetGroupCancelCollectingByHandle                             @ 00664a3c  body=29, callers=0
//   SetGroupCircularByHandle                                     @ 00662918  body=33, callers=0
//   SetGroupCollectingIndexByHandle                              @ 006656e8  body=32, callers=0
//   SetGroupCollectingPointsMinAngleByHandle                     @ 00662488  body=33, callers=0
//   SetGroupCollidedStateNameByHandle                            @ 00662ca4  body=111, callers=0
//   SetGroupCollisionDetectionByHandle                           @ 00663a14  body=78, callers=0
//   SetGroupCollisionPriorityByHandle                            @ 006625f8  body=36, callers=0
//   SetGroupCollisionStateNamesByHandle                          @ 00662da4  body=89, callers=0
//   SetGroupEnabledByHandle                                      @ 00660c10  body=30, callers=0
//   SetGroupFlagmanHandleByHandle                                @ 00664bec  body=50, callers=0
//   SetGroupFloatValueByHandle                                   @ 00662138  body=38, callers=0
//   SetGroupFloatValueIndByHandle                                @ 00662bd4  body=38, callers=0
//   SetGroupHDefragBalanceMode                                   @ 006645cc  body=69, callers=0
//   SetGroupHDefragHoleMode                                      @ 00664534  body=69, callers=0
//   SetGroupIntValueByHandle                                     @ 00662090  body=38, callers=0
//   SetGroupIntValueIndByHandle                                  @ 00662b80  body=38, callers=0
//   SetGroupIntersectionKoefByHandle                             @ 00664d3c  body=33, callers=0
//   SetGroupKeyNameIndByHandle                                   @ 00662c7c  body=38, callers=0
//   SetGroupMakeCollectingPointsByHandle                         @ 00662440  body=33, callers=0
//   SetGroupNameByHandle                                         @ 00663814  body=39, callers=0
//   SetGroupNoRebuildCmdsByHandle                                @ 00665c48  body=33, callers=0
//   SetGroupOnStateCollectingPointReachedByHandle                @ 00664a5c  body=42, callers=0
//   SetGroupPriorityByHandle                                     @ 006628d8  body=30, callers=0
//   SetGroupSTArrowAngleByHandle                                 @ 00662894  body=32, callers=0
//   SetGroupSTOHandleByHandle                                    @ 006627ac  body=96, callers=0
//   SetGroupSmoothPointsEndByHandle                              @ 0066251c  body=33, callers=0
//   SetGroupSmoothPointsStartByHandle                            @ 006624d4  body=33, callers=0
//   SetGroupStateTargetPositionByHandle                          @ 006620b8  body=73, callers=0
//   SetGroupStretchBrushMatName                                  @ 00664a88  body=107, callers=0
//   SetGroupStretchFactorByHandle                                @ 006625ac  body=33, callers=0
//   SetGroupStringTagByHandle                                    @ 00663790  body=42, callers=0
//   SetGroupTagByHandle                                          @ 006629f0  body=33, callers=0
//   SetGroupTagControlByHandle                                   @ 006649d8  body=30, callers=0
//   SetGroupTestPriorityOptionByHandle                           @ 00662644  body=105, callers=0
//   SetGroupUncollidedStateNameByHandle                          @ 00662d24  body=111, callers=0
//   SetGroupUseArrowAngleByHandle                                @ 00662564  body=33, callers=0
//   SetGroupVDefragBalanceMode                                   @ 00664618  body=69, callers=0
//   SetGroupVDefragHoleMode                                      @ 00664580  body=69, callers=0
//   SetGroupValueByHandle                                        @ 00661188  body=38, callers=0
//   SetGroupValueIndByHandle                                     @ 00662b04  body=38, callers=0
//   SetGroupVarsCountByHandle                                    @ 00662e24  body=35, callers=0
//   SetGroupVisibleByHandle                                      @ 00663e18  body=32, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006951b4
// name:      ApplyGroupStretchBrush
// signature: DWS-native: procedure ApplyGroupStretchBrush(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b50b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ApplyGroupStretchBrush(grhandle: Integer) */

void __stdcall ApplyGroupStretchBrush(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b50b8();
  }
  return;
}


// ====================================================================== //
// addr:      00660cd8
// name:      CreateGroupByPlHandle
// signature: DWS-native: function CreateGroupByPlHandle(const playerhandle: Integer; const groupname: String): Integer
// body_size: 57
// callers (0): (none)
// callees (5): FUN_00405454, FUN_00706180, FUN_0078ee04, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CreateGroupByPlHandle(const playerhandle: Integer; const groupname: String):
   Integer */

int __stdcall CreateGroupByPlHandle(int playerhandle,char *groupname)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,playerhandle);
  if (iVar2 != 0) {
    iVar2 = FUN_0078ee04();
    FUN_00405454(iVar2 + 0xc,groupname);
    iVar3 = FUN_007b03c0(iVar2);
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0066592c
// name:      DoGroupProcLogic0
// signature: DWS-native: procedure DoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: String)
// body_size: 279
// callers (0): (none)
// callees (9): FUN_00405400, FUN_0040be30, FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007ca4f8, FUN_00863c3c, FUN_00863e74, ... +1 more
// ====================================================================== //


/* DWS-native: procedure DoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: String)
    */

void __stdcall DoGroupProcLogic0(int grhandle,int grattackhandle,char *state)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_30;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined4 local_1c;
  int local_18;
  undefined4 local_14;
  int local_10;
  int local_c;
  int local_8;
  
  puStack_28 = &stack0xfffffffc;
  local_1c = 0;
  puStack_2c = &LAB_00665a43;
  uStack_30 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_30;
  uVar3 = GetDMScriptRoot();
  local_8 = FUN_007060d8(uVar3,grhandle);
  uVar3 = GetDMScriptRoot();
  local_c = FUN_007060d8(uVar3,grattackhandle);
  if ((local_8 != 0) && (local_c != 0)) {
    local_18 = FUN_007b1f4c(local_c);
    local_14 = 0xffffffff;
    iVar4 = FUN_007b1f4c(local_8);
    if (-1 < iVar4 + -1) {
      iVar6 = 0;
      do {
        local_10 = FUN_007b1d58(local_8,iVar6);
        iVar5 = FUN_007b1d58(local_c,iVar6 % local_18);
        if (iVar5 != 0) {
          *(int *)PTR_DAT_008fcb10 = iVar5;
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(local_10 + 200) + 0x28) + 0x10),local_14,
                       &local_1c);
          cVar2 = FUN_0040be30(local_1c,state);
          if (cVar2 == '\0') {
            local_14 = FUN_00863c3c(*(undefined4 *)
                                     (*(int *)(*(int *)(local_10 + 200) + 0x28) + 0x10),state);
            FUN_007ca4f8(local_10,local_14);
          }
          else {
            FUN_007ca4f8(local_10,local_14);
          }
        }
        iVar6 = iVar6 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  puVar1 = puStack_28;
  *in_FS_OFFSET = uStack_30;
  puStack_28 = &LAB_00665a4a;
  puStack_2c = (undefined1 *)0x665a42;
  FUN_00405400(&local_1c,uStack_30,puVar1);
  return;
}


// ====================================================================== //
// addr:      006652e0
// name:      GetGroupActionsCount
// signature: DWS-native: function GetGroupActionsCount(grhandle: Integer):Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b5190, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupActionsCount(grhandle: Integer):Integer */

int __stdcall GetGroupActionsCount(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b5190();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006647e0
// name:      GetGroupAdditingModeByHandle
// signature: DWS-native: function GetGroupAdditingModeByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupAdditingModeByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupAdditingModeByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0x144);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006656c4
// name:      GetGroupAlignmentToFlagmanByHandle
// signature: DWS-native: function GetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupAlignmentToFlagmanByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x184);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00664a18
// name:      GetGroupArmyIndexByHandle
// signature: DWS-native: function GetGroupArmyIndexByHandle(grhandle: Integer): Integer
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupArmyIndexByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupArmyIndexByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x154);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00665a54
// name:      GetGroupBVRayCastIntersectedByHandle
// signature: DWS-native: function GetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupBVRayCastIntersectedByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x19c);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00662984
// name:      GetGroupBaseReflectedByHandle
// signature: DWS-native: function GetGroupBaseReflectedByHandle(grhandle: integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupBaseReflectedByHandle(grhandle: integer): Boolean */

bool __stdcall GetGroupBaseReflectedByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xa5);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00664098
// name:      GetGroupBetweenCoordsHandle
// signature: DWS-native: function GetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz: Float): Integer
// body_size: 89
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_007060d8, FUN_007b03c0, FUN_007b372c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz:
   Float): Integer */

int __stdcall
GetGroupBetweenCoordsHandle(int grhandle,float startx,float startz,float endx,float endz)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_004a2144(local_10);
    FUN_004a2144(local_1c);
    FUN_007b372c(iVar2,local_1c,local_10);
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00662ab4
// name:      GetGroupBoolValueByHandle
// signature: DWS-native: function GetGroupBoolValueByHandle(grhandle: Integer; const key: String): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_0086414c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupBoolValueByHandle(grhandle: Integer; const key: String): Boolean */

bool __stdcall GetGroupBoolValueByHandle(int grhandle,char *key)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086414c(*(undefined4 *)(iVar3 + 0x18),key);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00662bfc
// name:      GetGroupBoolValueIndByHandle
// signature: DWS-native: function GetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean
// body_size: 41
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_008643a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean */

bool __stdcall GetGroupBoolValueIndByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = FUN_008643a8(*(undefined4 *)(iVar2 + 0x18),index);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00664900
// name:      GetGroupCCDirToPosByHandle
// signature: DWS-native: function GetGroupCCDirToPosByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCCDirToPosByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupCCDirToPosByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 1;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x145);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00664990
// name:      GetGroupCenterDirectionByHandle
// signature: DWS-native: procedure GetGroupCenterDirectionByHandle(grhandle: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 70
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGroupCenterDirectionByHandle(grhandle: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall GetGroupCenterDirectionByHandle(int grhandle,float *x,float *y,float *z)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *x = 1.0;
    *y = 0.0;
    *z = 0.0;
  }
  else {
    *x = *(float *)(iVar2 + 0x54);
    *y = *(float *)(iVar2 + 0x58);
    *z = *(float *)(iVar2 + 0x5c);
  }
  return;
}


// ====================================================================== //
// addr:      00664bac
// name:      GetGroupCheckLineToGroup
// signature: DWS-native: function GetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority: integer): Boolean
// body_size: 61
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b658c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority:
   integer): Boolean */

bool __stdcall GetGroupCheckLineToGroup(int grhandle1,int grhandle2,int priority)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle1);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_007060d8(uVar2,grhandle2);
  if ((iVar3 == 0) || (iVar4 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b658c(iVar3,iVar4,priority);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00662960
// name:      GetGroupCircularBuildedByHandle
// signature: DWS-native: function GetGroupCircularBuildedByHandle(grhandle: integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCircularBuildedByHandle(grhandle: integer): Boolean */

bool __stdcall GetGroupCircularBuildedByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xa4);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0066293c
// name:      GetGroupCircularByHandle
// signature: DWS-native: function GetGroupCircularByHandle(grhandle: integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCircularByHandle(grhandle: integer): Boolean */

bool __stdcall GetGroupCircularByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xa3);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00665708
// name:      GetGroupCollectingIndexByHandle
// signature: DWS-native: function GetGroupCollectingIndexByHandle(grhandle: Integer): Integer
// body_size: 37
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCollectingIndexByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCollectingIndexByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 1;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xac);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006624ac
// name:      GetGroupCollectingPointsMinAngleByHandle
// signature: DWS-native: function GetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Float */

float __stdcall GetGroupCollectingPointsMinAngleByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0xc4);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0066261c
// name:      GetGroupCollisionPriorityByHandle
// signature: DWS-native: function GetGroupCollisionPriorityByHandle(grhandle: Integer): Integer
// body_size: 37
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCollisionPriorityByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCollisionPriorityByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_EBX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_EBX = *(int *)(*(int *)(iVar2 + 0x10c) + 0x14);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      00664850
// name:      GetGroupComeToGroupByHandle
// signature: DWS-native: procedure GetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)
// body_size: 85
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b472c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer;
   maxcomedist: Float; var x: Float; var z: Float) */

void __stdcall
GetGroupComeToGroupByHandle(int grhandle,int togrhandle,float maxcomedist,float *x,float *z)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_007b472c(iVar2,iVar3,local_10,maxcomedist);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      006648a8
// name:      GetGroupComeToGroupNoTestByHandle
// signature: DWS-native: procedure GetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)
// body_size: 85
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b46c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer;
   maxcomedist: Float; var x: Float; var z: Float) */

void __stdcall
GetGroupComeToGroupNoTestByHandle(int grhandle,int togrhandle,float maxcomedist,float *x,float *z)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_007b46c8(iVar2,iVar3,local_10,maxcomedist);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00665900
// name:      GetGroupControlModeIntByHandle
// signature: DWS-native: function GetGroupControlModeIntByHandle(grhandle: Integer): Integer
// body_size: 43
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b049c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupControlModeIntByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupControlModeIntByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    iVar2 = FUN_007b049c(iVar2);
    uVar3 = (uint)*(byte *)(iVar2 + 0x1c);
  }
  return uVar3;
}


// ====================================================================== //
// addr:      00660da4
// name:      GetGroupCountGameObjectsByHandle
// signature: DWS-native: function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b1f4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCountGameObjectsByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b1f4c();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00662160
// name:      GetGroupCountNearestObjectsByHandle
// signature: DWS-native: function GetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bdf54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCountNearestObjectsByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007bdf54();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00663c30
// name:      GetGroupCountOfEnemyGroupByHandle
// signature: DWS-native: function GetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2288, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCountOfEnemyGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b2288();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00663d34
// name:      GetGroupCountOfFriendGroupByHandle
// signature: DWS-native: function GetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2568, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCountOfFriendGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b2568();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006610ec
// name:      GetGroupCurrentGRHandle
// signature: DWS-native: function GetGroupCurrentGRHandle(): Integer
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d6c, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCurrentGRHandle(): Integer */

int __stdcall GetGroupCurrentGRHandle(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d6c();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007b03c0();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      006610b4
// name:      GetGroupCurrentGroupName
// signature: DWS-native: function GetGroupCurrentGroupName(): String
// body_size: 55
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCurrentGroupName(): String */

char * __stdcall GetGroupCurrentGroupName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d6c();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar2 + 0xc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00661078
// name:      GetGroupCurrentPlayerName
// signature: DWS-native: function GetGroupCurrentPlayerName(): String
// body_size: 60
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d6c, FUN_007b049c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCurrentPlayerName(): String */

char * __stdcall GetGroupCurrentPlayerName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d6c();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007b049c();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar2 + 0xc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00660c30
// name:      GetGroupCurrentStateByHandle
// signature: DWS-native: function GetGroupCurrentStateByHandle(grhandle: Integer): String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_007060d8, FUN_00863b2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupCurrentStateByHandle(grhandle: Integer): String */

char * __stdcall GetGroupCurrentStateByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(grhandle);
  }
  else {
    pcVar3 = (char *)FUN_00863b2c(*(undefined4 *)(iVar2 + 0x18),grhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006646a8
// name:      GetGroupDefragBalanceModes
// signature: DWS-native: procedure GetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v: Boolean)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v:
   Boolean) */

void __stdcall GetGroupDefragBalanceModes(int grhandle,bool *h,bool *v)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *h = false;
    *v = false;
  }
  else {
    *h = (*(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) & 8) != 0;
    *v = (*(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) & 2) != 0;
  }
  return;
}


// ====================================================================== //
// addr:      00664664
// name:      GetGroupDefragHoleModes
// signature: DWS-native: procedure GetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean)
    */

void __stdcall GetGroupDefragHoleModes(int grhandle,bool *h,bool *v)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *h = false;
    *v = false;
  }
  else {
    *h = (*(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) & 4) != 0;
    *v = (*(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) & 1) != 0;
  }
  return;
}


// ====================================================================== //
// addr:      00665a78
// name:      GetGroupDelayExecuteStateNameByHandle
// signature: DWS-native: function GetGroupDelayExecuteStateNameByHandle(grhandle: Integer): String
// body_size: 67
// callers (0): (none)
// callees (4): FUN_00405400, FUN_007060d8, FUN_00863e74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupDelayExecuteStateNameByHandle(grhandle: Integer): String */

char * __stdcall GetGroupDelayExecuteStateNameByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,in_stack_00000008);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1a8) < 0)) {
    pcVar3 = (char *)FUN_00405400(grhandle);
  }
  else {
    pcVar3 = (char *)FUN_00863e74(*(undefined4 *)(iVar2 + 0x18),*(undefined4 *)(iVar2 + 0x1a8),
                                  grhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00663e5c
// name:      GetGroupDirectPathToGroup
// signature: DWS-native: function GetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean
// body_size: 58
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b44bc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean
    */

bool __stdcall GetGroupDirectPathToGroup(int grhandle,int togrhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_007060d8(uVar2,togrhandle);
  if ((iVar3 == 0) || (iVar4 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b44bc(iVar3,iVar4);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00664b6c
// name:      GetGroupDirectVisibleGroupByHandle
// signature: DWS-native: function GetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer; offset: Float; priority: integer): Boolean
// body_size: 64
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b63e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer;
   offset: Float; priority: integer): Boolean */

bool __stdcall
GetGroupDirectVisibleGroupByHandle(int grhandle1,int grhandle2,float offset,int priority)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle1);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_007060d8(uVar2,grhandle2);
  if ((iVar3 == 0) || (iVar4 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b63e4(iVar3,iVar4,priority,offset);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00660bf0
// name:      GetGroupEnabledByHandle
// signature: DWS-native: function GetGroupEnabledByHandle(grhandle: Integer): Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupEnabledByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupEnabledByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x30);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00665620
// name:      GetGroupEndPointsCount
// signature: DWS-native: function GetGroupEndPointsCount(grhandle: Integer): Integer
// body_size: 125
// callers (0): (none)
// callees (6): FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007d1824, FUN_007d1cf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupEndPointsCount(grhandle: Integer): Integer */

int __stdcall GetGroupEndPointsCount(int grhandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int local_c;
  int local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    local_8 = 0;
  }
  else {
    local_8 = 0;
    iVar4 = FUN_007b1f4c(iVar3);
    if (-1 < iVar4 + -1) {
      local_c = 0;
      do {
        iVar5 = FUN_007b1d58(iVar3,local_c);
        cVar1 = FUN_007d1cf8(*(undefined4 *)(iVar5 + 0xcc));
        if ((cVar1 == '\0') && (cVar1 = FUN_007d1824(*(undefined4 *)(iVar5 + 0xcc)), cVar1 != '\0'))
        {
          local_8 = local_8 + 1;
        }
        local_c = local_c + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  return local_8;
}


// ====================================================================== //
// addr:      006643ac
// name:      GetGroupEnemyCountInQuarterByHandle
// signature: DWS-native: function GetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b274c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Float; rq:
   Integer): Integer */

int __stdcall GetGroupEnemyCountInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b274c(iVar2,rq & 0xff,extraout_ECX,dist);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00663860
// name:      GetGroupEnemyGRHandleInAreaByHandle
// signature: DWS-native: function GetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer
// body_size: 211
// callers (0): (none)
// callees (9): FUN_0040470c, FUN_007060d8, FUN_0078ebd8, FUN_007b03c0, FUN_007b049c, FUN_007bdf28, FUN_007bdf54, FUN_007bdf6c, ... +1 more
// ====================================================================== //


/* DWS-native: function GetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float;
   width: Float; height: Float): Integer */

int __stdcall
GetGroupEnemyGRHandleInAreaByHandle(int grhandle,float x,float y,float width,float height)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int iVar7;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 != 0) {
    FUN_007bdf6c(iVar3);
    iVar4 = FUN_007bdf54(iVar3);
    if (-1 < iVar4 + -1) {
      iVar7 = 0;
      do {
        uVar2 = FUN_007bdf28(iVar3,iVar7);
        cVar1 = FUN_0040470c(uVar2,&PTR_FUN_007c31ac);
        if (((cVar1 != '\0') && (iVar5 = FUN_007bdf28(iVar3,iVar7), *(int *)(iVar5 + 0xac) != 0)) &&
           (iVar5 = FUN_007bdf28(iVar3,iVar7), *(char *)(*(int *)(iVar5 + 0xac) + 0x30) != '\0')) {
          iVar5 = FUN_007bdf28(iVar3,iVar7);
          uVar2 = *(undefined4 *)(iVar5 + 0xa8);
          uVar6 = FUN_007b049c(iVar3);
          cVar1 = FUN_0078ebd8(uVar6,uVar2);
          if (cVar1 != '\0') {
            iVar3 = FUN_007bdf28(iVar3,iVar7);
            iVar3 = FUN_007b03c0(*(undefined4 *)(iVar3 + 0xac));
            return iVar3;
          }
        }
        iVar7 = iVar7 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      00663c84
// name:      GetGroupEnemyGroupDataDistByHandle
// signature: DWS-native: function GetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Float
// body_size: 48
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b22c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Float
    */

float __stdcall GetGroupEnemyGroupDataDistByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007b22c4(iVar2,index);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00663c54
// name:      GetGroupEnemyGroupDataHandleByHandle
// signature: DWS-native: function GetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer
// body_size: 47
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b229c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupEnemyGroupDataHandleByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_007b229c(iVar2,index);
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00663ce4
// name:      GetGroupEnemyGroupDataHisRQByHandle
// signature: DWS-native: function GetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer
// body_size: 45
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2328, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupEnemyGroupDataHisRQByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007b2328(iVar2,index);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      00663cb4
// name:      GetGroupEnemyGroupDataMyRQByHandle
// signature: DWS-native: function GetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer
// body_size: 45
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b22fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupEnemyGroupDataMyRQByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007b22fc(iVar2,index);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      0066477c
// name:      GetGroupEvadeFromGroupByHandle
// signature: DWS-native: procedure GetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer; maxevadedist: Float; var x: Float; var z: Float)
// body_size: 100
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b4788, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer;
   maxevadedist: Float; var x: Float; var z: Float) */

void __stdcall
GetGroupEvadeFromGroupByHandle(int grhandle,int fromgrhandle,float maxevadedist,float *x,float *z)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,fromgrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b4788(iVar2,iVar3,local_10,maxevadedist);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00664498
// name:      GetGroupExistEnemyInDistByHandle
// signature: DWS-native: function GetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Float): Boolean
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b29c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Float): Boolean */

bool __stdcall GetGroupExistEnemyInDistByHandle(int grhandle,float dist)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b29c0();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006644e4
// name:      GetGroupExistEnemyInQuarterByHandle
// signature: DWS-native: function GetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2a5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Float; rq:
   Integer): Boolean */

bool __stdcall GetGroupExistEnemyInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b2a5c(iVar3,rq & 0xff,extraout_ECX,dist);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00664474
// name:      GetGroupExistFriendInDistByHandle
// signature: DWS-native: function GetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Float): Boolean
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b297c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Float): Boolean
    */

bool __stdcall GetGroupExistFriendInDistByHandle(int grhandle,float dist)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b297c();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006644bc
// name:      GetGroupExistFriendInQuarterByHandle
// signature: DWS-native: function GetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2a04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Float; rq:
   Integer): Boolean */

bool __stdcall GetGroupExistFriendInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b2a04(iVar3,rq & 0xff,extraout_ECX,dist);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00663e98
// name:      GetGroupFastDistanceToGroupByHandle
// signature: DWS-native: function GetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer): Float
// body_size: 72
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007beb14, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer):
   Float */

float __stdcall GetGroupFastDistanceToGroupByHandle(int grhandle,int togrhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  fVar3 = (float)FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 != 0) && (fVar3 != 0.0)) {
    fVar3 = (float)FUN_007beb14(iVar2,fVar3);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006629a8
// name:      GetGroupFinalReflectedByHandle
// signature: DWS-native: function GetGroupFinalReflectedByHandle(grhandle: integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFinalReflectedByHandle(grhandle: integer): Boolean */

bool __stdcall GetGroupFinalReflectedByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xa6);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00664c20
// name:      GetGroupFlagmanHandleByHandle
// signature: DWS-native: function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupFlagmanHandleByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x164);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00662104
// name:      GetGroupFloatValueByHandle
// signature: DWS-native: function GetGroupFloatValueByHandle(grhandle: Integer; const key: String): Float
// body_size: 51
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00863fdc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFloatValueByHandle(grhandle: Integer; const key: String): Float */

float __stdcall GetGroupFloatValueByHandle(int grhandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_00863fdc(*(undefined4 *)(iVar2 + 0x18),key);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00662ba8
// name:      GetGroupFloatValueIndByHandle
// signature: DWS-native: function GetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Float
// body_size: 44
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00864238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Float */

float __stdcall GetGroupFloatValueIndByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = (float)FUN_00864238(*(undefined4 *)(iVar2 + 0x18),index);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00660dc8
// name:      GetGroupGOHandleByGOIndexByHandle
// signature: DWS-native: function GetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b1d58, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex:
   Integer): Integer */

int __stdcall GetGroupGOHandleByGOIndexByHandle(int grhandle,int gameobjectindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b1d58(iVar2,gameobjectindex);
  }
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006641f4
// name:      GetGroupGridChangedByHandle
// signature: DWS-native: function GetGroupGridChangedByHandle(grhandle: Integer): Boolean
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007c256c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupGridChangedByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupGridChangedByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c256c(*(undefined4 *)(iVar3 + 0x14));
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00665c00
// name:      GetGroupIDByHandle
// signature: DWS-native: function GetGroupIDByHandle(grhandle: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupIDByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupIDByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664348
// name:      GetGroupInFrontOfGroupByHandle
// signature: DWS-native: function GetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer): Boolean
// body_size: 58
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b493c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer):
   Boolean */

bool __stdcall GetGroupInFrontOfGroupByHandle(int grhandle,int togrhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_007060d8(uVar2,togrhandle);
  if ((iVar3 == 0) || (iVar4 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007b493c(iVar3,iVar4);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0066383c
// name:      GetGroupIndexByHandle
// signature: DWS-native: function GetGroupIndexByHandle(grhandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00425a7c, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupIndexByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupIndexByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00425a7c();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00662068
// name:      GetGroupIntValueByHandle
// signature: DWS-native: function GetGroupIntValueByHandle(grhandle: Integer; const key: String): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_0086409c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupIntValueByHandle(grhandle: Integer; const key: String): Integer */

int __stdcall GetGroupIntValueByHandle(int grhandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0086409c(*(undefined4 *)(iVar2 + 0x18),key);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00662b58
// name:      GetGroupIntValueIndByHandle
// signature: DWS-native: function GetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer */

int __stdcall GetGroupIntValueIndByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008642f8(*(undefined4 *)(iVar2 + 0x18),index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664d0c
// name:      GetGroupIntersectionKoefByHandle
// signature: DWS-native: function GetGroupIntersectionKoefByHandle(grhandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupIntersectionKoefByHandle(grhandle: Integer): Float */

float __stdcall GetGroupIntersectionKoefByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0x168);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00665164
// name:      GetGroupIsTrackMode
// signature: DWS-native: function GetGroupIsTrackMode(grhandle: Integer): Boolean
// body_size: 44
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b5424, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupIsTrackMode(grhandle: Integer): Boolean */

bool __stdcall GetGroupIsTrackMode(int grhandle)

{
  bool bVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    bVar1 = false;
  }
  else {
    iVar3 = FUN_007b5424(iVar3);
    bVar1 = 0 < iVar3;
  }
  return bVar1;
}


// ====================================================================== //
// addr:      00662c50
// name:      GetGroupKeyNameIndByHandle
// signature: DWS-native: function GetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): String
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00864484, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): String */

char * __stdcall GetGroupKeyNameIndByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,index);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00864484(*(undefined4 *)(iVar2 + 0x18),in_stack_0000000c,grhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00662464
// name:      GetGroupMakeCollectingPointsByHandle
// signature: DWS-native: function GetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupMakeCollectingPointsByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0xba);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006646ec
// name:      GetGroupMaxHoleHorizontal
// signature: DWS-native: function GetGroupMaxHoleHorizontal(grhandle: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007c2dbc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMaxHoleHorizontal(grhandle: Integer): Integer */

int __stdcall GetGroupMaxHoleHorizontal(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c2dbc(*(undefined4 *)(iVar2 + 0x14));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664710
// name:      GetGroupMaxHoleVertical
// signature: DWS-native: function GetGroupMaxHoleVertical(grhandle: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007c2ebc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMaxHoleVertical(grhandle: Integer): Integer */

int __stdcall GetGroupMaxHoleVertical(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c2ebc(*(undefined4 *)(iVar2 + 0x14));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664734
// name:      GetGroupMaxUnbalanceHorizontal
// signature: DWS-native: function GetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007c2fbc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer */

int __stdcall GetGroupMaxUnbalanceHorizontal(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c2fbc(*(undefined4 *)(iVar2 + 0x14));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664758
// name:      GetGroupMaxUnbalanceVertical
// signature: DWS-native: function GetGroupMaxUnbalanceVertical(grhandle: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007c2fe0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMaxUnbalanceVertical(grhandle: Integer): Integer */

int __stdcall GetGroupMaxUnbalanceVertical(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c2fe0(*(undefined4 *)(iVar2 + 0x14));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664148
// name:      GetGroupMinDistHandleToEnemyGroupByHandle
// signature: DWS-native: function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer
// body_size: 44
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b26a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMinDistHandleToEnemyGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_007b26a4(iVar2);
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006641c8
// name:      GetGroupMinDistHandleToFriendGroupByHandle
// signature: DWS-native: function GetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer
// body_size: 44
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b26cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMinDistHandleToFriendGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_007b26cc(iVar2);
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006640f4
// name:      GetGroupMinDistIndexToEnemyGroupByHandle
// signature: DWS-native: function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMinDistIndexToEnemyGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x120);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664174
// name:      GetGroupMinDistIndexToFriendGroupByHandle
// signature: DWS-native: function GetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMinDistIndexToFriendGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x124);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664118
// name:      GetGroupMinDistToEnemyGroupByHandle
// signature: DWS-native: function GetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b263c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Float */

float __stdcall GetGroupMinDistToEnemyGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007b263c();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00664198
// name:      GetGroupMinDistToFriendGroupByHandle
// signature: DWS-native: function GetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2670, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Float */

float __stdcall GetGroupMinDistToFriendGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007b2670();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00664948
// name:      GetGroupMovementGameObjectsCountByHandle
// signature: DWS-native: function GetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupMovementGameObjectsCountByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x148);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00663724
// name:      GetGroupNameByHandle
// signature: DWS-native: function GetGroupNameByHandle(grhandle: Integer): String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNameByHandle(grhandle: Integer): String */

char * __stdcall GetGroupNameByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(grhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(grhandle,*(undefined4 *)(iVar2 + 0xc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00660e88
// name:      GetGroupNameByIndex
// signature: DWS-native: function GetGroupNameByIndex(const playername: String; groupindex: Integer): String
// body_size: 94
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405454, FUN_0078f90c, FUN_007c00f0, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetGroupNameByIndex(const playername: String; groupindex: Integer): String
    */

char * __stdcall GetGroupNameByIndex(char *playername,int groupindex)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,groupindex);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007c00f0(*(undefined4 *)(iVar1 + 0x30),in_stack_0000000c);
  }
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(playername);
  }
  else {
    pcVar3 = (char *)FUN_00405454(playername,*(undefined4 *)(iVar1 + 0xc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00665c6c
// name:      GetGroupNoRebuildCmdsByHandle
// signature: DWS-native: function GetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupNoRebuildCmdsByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x1ac);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00662a8c
// name:      GetGroupPlayerHandleByHandle
// signature: DWS-native: function GetGroupPlayerHandleByHandle(grhandle: integer): integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b049c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupPlayerHandleByHandle(grhandle: integer): integer */

int __stdcall GetGroupPlayerHandleByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b049c(iVar2);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0066496c
// name:      GetGroupPositionChangedByHandle
// signature: DWS-native: function GetGroupPositionChangedByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupPositionChangedByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupPositionChangedByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 1;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x150);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006628f8
// name:      GetGroupPriorityByHandle
// signature: DWS-native: function GetGroupPriorityByHandle(grhandle: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupPriorityByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupPriorityByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x1c);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00662a14
// name:      GetGroupRelativeQuarterExtByHandle
// signature: DWS-native: function GetGroupRelativeQuarterExtByHandle(grhandle1: integer; grhandle2: integer; fov: Float): integer
// body_size: 68
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bf904, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupRelativeQuarterExtByHandle(grhandle1: integer; grhandle2: integer;
   fov: Float): integer */

int __stdcall GetGroupRelativeQuarterExtByHandle(int grhandle1,int grhandle2,float fov)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle1);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,grhandle2);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    uVar4 = 0;
  }
  else {
    uVar4 = FUN_007bf904(iVar2,iVar3,extraout_ECX,fov);
    uVar4 = uVar4 & 0x7f;
  }
  return uVar4;
}


// ====================================================================== //
// addr:      00662a58
// name:      GetGroupRelativeQuarterPointExtByHandle
// signature: DWS-native: function GetGroupRelativeQuarterPointExtByHandle(grhandle: integer; x: Float; y: Float; fov: Float): integer
// body_size: 51
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bf7f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupRelativeQuarterPointExtByHandle(grhandle: integer; x: Float; y:
   Float; fov: Float): integer */

int __stdcall GetGroupRelativeQuarterPointExtByHandle(int grhandle,float x,float y,float fov)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007bf7f0(iVar2);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      00665260
// name:      GetGroupRetreatVector
// signature: DWS-native: procedure GetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Float; var x,y,z: Float)
// body_size: 94
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bfa38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Float;
   var x,y,z: Float) */

void __stdcall
GetGroupRetreatVector(int grhandle,float radius,float retreatdistance,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    FUN_007bfa38(iVar2,&local_10,extraout_ECX,retreatdistance,radius);
    *x = local_10;
    *(undefined4 *)y = local_c;
    *(undefined4 *)z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00662864
// name:      GetGroupSTArrowAngleByHandle
// signature: DWS-native: function GetGroupSTArrowAngleByHandle(grhandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupSTArrowAngleByHandle(grhandle: Integer): Float */

float __stdcall GetGroupSTArrowAngleByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xd4);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00662768
// name:      GetGroupSTOHandleByHandle
// signature: DWS-native: function GetGroupSTOHandleByHandle(grhandle: Integer): Integer
// body_size: 66
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_007060d8, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupSTOHandleByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupSTOHandleByHandle(int grhandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    uVar2 = *(undefined4 *)(iVar3 + 0x34);
    cVar1 = FUN_0040470c(uVar2,&PTR_FUN_007af634);
    if (cVar1 == '\0') {
      iVar3 = *(int *)(iVar3 + 0x34);
    }
    else {
      iVar3 = FUN_007b03c0(uVar2);
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0066280c
// name:      GetGroupSTOTypeByHandle
// signature: DWS-native: function GetGroupSTOTypeByHandle(grhandle: Integer): Integer
// body_size: 87
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupSTOTypeByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupSTOTypeByHandle(int grhandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    uVar2 = *(undefined4 *)(iVar3 + 0x34);
    cVar1 = FUN_0040470c(uVar2,&PTR_FUN_007af634);
    if (cVar1 == '\0') {
      cVar1 = FUN_0040470c(uVar2,&PTR_FUN_007c31ac);
      if (cVar1 == '\0') {
        iVar3 = 0;
      }
      else {
        iVar3 = 2;
      }
    }
    else {
      iVar3 = 1;
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00662540
// name:      GetGroupSmoothPointsEndByHandle
// signature: DWS-native: function GetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupSmoothPointsEndByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0xbc);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006624f8
// name:      GetGroupSmoothPointsStartByHandle
// signature: DWS-native: function GetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupSmoothPointsStartByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0xbb);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006628b4
// name:      GetGroupStateCollectingCounterByHandle
// signature: DWS-native: function GetGroupStateCollectingCounterByHandle(grhandle: integer): Integer
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupStateCollectingCounterByHandle(grhandle: integer): Integer */

int __stdcall GetGroupStateCollectingCounterByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xa8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c5304
// name:      GetGroupStateMachineHandle
// signature: DWS-native: function GetGroupStateMachineHandle(const grhnd: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupStateMachineHandle(const grhnd: Integer): Integer */

int __stdcall GetGroupStateMachineHandle(int grhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x18);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00661110
// name:      GetGroupStateTargetPositionXByHandle
// signature: DWS-native: function GetGroupStateTargetPositionXByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupStateTargetPositionXByHandle(grhandle: Integer): Float */

float __stdcall GetGroupStateTargetPositionXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x38) + 0x1c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661138
// name:      GetGroupStateTargetPositionYByHandle
// signature: DWS-native: function GetGroupStateTargetPositionYByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupStateTargetPositionYByHandle(grhandle: Integer): Float */

float __stdcall GetGroupStateTargetPositionYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x38) + 0x20);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661160
// name:      GetGroupStateTargetPositionZByHandle
// signature: DWS-native: function GetGroupStateTargetPositionZByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupStateTargetPositionZByHandle(grhandle: Integer): Float */

float __stdcall GetGroupStateTargetPositionZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x38) + 0x24);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00664af4
// name:      GetGroupStretchBrushMatName
// signature: DWS-native: function GetGroupStretchBrushMatName(grhandle: Integer): String
// body_size: 117
// callers (0): (none)
// callees (5): FUN_00405400, FUN_007060d8, FUN_007101f0, FUN_00870ab8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupStretchBrushMatName(grhandle: Integer): String */

char * __stdcall GetGroupStretchBrushMatName(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar4 = (char *)FUN_00405400(grhandle);
  }
  else {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    if (*(int *)(*(int *)(iVar3 + 0x138) + 0xac) == 0) {
      pcVar4 = (char *)FUN_00405400(grhandle);
    }
    else {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
      pcVar4 = (char *)FUN_00870ab8(*(undefined4 *)(*(int *)(iVar3 + 0x138) + 0xac),
                                    *(undefined4 *)(iVar2 + 0x160),grhandle);
    }
  }
  return pcVar4;
}


// ====================================================================== //
// addr:      00664fe4
// name:      GetGroupStretchBrushTrackMode
// signature: DWS-native: function GetGroupStretchBrushTrackMode(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupStretchBrushTrackMode(grhandle: Integer): Boolean */

bool __stdcall GetGroupStretchBrushTrackMode(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x104);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006625d0
// name:      GetGroupStretchFactorByHandle
// signature: DWS-native: function GetGroupStretchFactorByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupStretchFactorByHandle(grhandle: Integer): Float */

float __stdcall GetGroupStretchFactorByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0xc0);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00663758
// name:      GetGroupStringTagByHandle
// signature: DWS-native: function GetGroupStringTagByHandle(grhandle: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupStringTagByHandle(grhandle: Integer): String */

char * __stdcall GetGroupStringTagByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(grhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(grhandle,*(undefined4 *)(iVar2 + 0xe0));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006629cc
// name:      GetGroupTagByHandle
// signature: DWS-native: function GetGroupTagByHandle(grhandle: Integer): Integer
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupTagByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupTagByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xd8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006649f8
// name:      GetGroupTagControlByHandle
// signature: DWS-native: function GetGroupTagControlByHandle(grhandle: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupTagControlByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupTagControlByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_EBX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_EBX = *(int *)(iVar2 + 0x3c);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      006626bc
// name:      GetGroupTestPriorityOptionByHandle
// signature: DWS-native: function GetGroupTestPriorityOptionByHandle(grhandle: Integer): String
// body_size: 68
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupTestPriorityOptionByHandle(grhandle: Integer): String */

char * __stdcall GetGroupTestPriorityOptionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(grhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(grhandle,*(undefined4 *)
                                            (PTR_PTR_008fbde0 +
                                            (uint)*(byte *)(*(int *)(iVar2 + 0x10c) + 0x28) * 4));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00665190
// name:      GetGroupTrackTargetProp
// signature: DWS-native: procedure GetGroupTrackTargetProp(grhandle: Integer; var ax, az: Float; var aangle: Float; var acols: Integer)
// body_size: 207
// callers (0): (none)
// callees (8): FUN_004a3564, FUN_00510bbc, FUN_007060d8, FUN_007b52ec, FUN_007b5364, FUN_007b53c0, FUN_007b5424, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGroupTrackTargetProp(grhandle: Integer; var ax, az: Float; var aangle:
   Float; var acols: Integer) */

void __stdcall GetGroupTrackTargetProp(int grhandle,float *ax,float az,float *aangle,int *acols)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float10 in_ST0;
  undefined1 local_1c [12];
  float local_10 [2];
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *ax = 0.0;
    *(undefined4 *)az = 0;
    *aangle = 0.0;
    *acols = 0;
  }
  else {
    iVar3 = FUN_007b5424(iVar2);
    if (iVar3 < 1) {
      *ax = *(float *)(iVar2 + 100);
      *(undefined4 *)az = *(undefined4 *)(iVar2 + 0x6c);
      FUN_004a3564(PTR_DAT_008fc358,local_1c);
      FUN_00510bbc(local_1c,iVar2 + 0x70);
      *aangle = (float)-in_ST0;
      *acols = *(int *)(*(int *)(iVar2 + 0x14) + 0x10);
    }
    else {
      iVar3 = FUN_007b5424(iVar2);
      FUN_007b52ec(iVar2,iVar3 + -1,local_10);
      *ax = local_10[0];
      *(undefined4 *)az = local_8;
      iVar3 = FUN_007b5424(iVar2);
      FUN_007b5364(iVar2,iVar3 + -1,aangle);
      iVar3 = FUN_007b5424(iVar2);
      FUN_007b53c0(iVar2,iVar3 + -1,acols);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00662700
// name:      GetGroupUncollidedPositionByHandle
// signature: DWS-native: function GetGroupUncollidedPositionByHandle(grhandle: Integer; x: Float; y: Float; rad: Integer; var resx: Float; var resy: Float): Boolean
// body_size: 104
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_007060d8, FUN_0084a5a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupUncollidedPositionByHandle(grhandle: Integer; x: Float; y: Float;
   rad: Integer; var resx: Float; var resy: Float): Boolean */

bool __stdcall
GetGroupUncollidedPositionByHandle(int grhandle,float x,float y,int rad,float *resx,float *resy)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  float local_1c [2];
  float local_14;
  undefined1 local_10 [12];
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    *resx = x;
    *resy = y;
    uVar1 = 0;
  }
  else {
    FUN_004a2144(local_10);
    uVar1 = FUN_0084a5a4(*(undefined4 *)(iVar3 + 0x10c),local_10,local_1c,rad);
    *resx = local_1c[0];
    *resy = local_14;
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00665730
// name:      GetGroupUnitsMinMaxDistanceByHandle
// signature: DWS-native: function GetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float): Boolean
// body_size: 111
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax:
   Float): Boolean */

bool __stdcall GetGroupUnitsMinMaxDistanceByHandle(int grhandle,float *amin,float amax)

{
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  bVar3 = false;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (((iVar2 == 0) || (*(int *)(iVar2 + 0x188) == 0)) || (*(int *)(iVar2 + 0x18c) == 0)) {
    *amin = 0.0;
    *(undefined4 *)amax = 0;
  }
  else {
    *amin = *(float *)(*(int *)(*(int *)(iVar2 + 0x188) + 0xcc) + 0xf8);
    *(undefined4 *)amax = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x18c) + 0xcc) + 0xf8);
    bVar3 = true;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      00662588
// name:      GetGroupUseArrowAngleByHandle
// signature: DWS-native: function GetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupUseArrowAngleByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0xbd);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006611b0
// name:      GetGroupValueByHandle
// signature: DWS-native: function GetGroupValueByHandle(grhandle: Integer; const key: String): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_007060d8, FUN_00863fb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupValueByHandle(grhandle: Integer; const key: String): String */

char * __stdcall GetGroupValueByHandle(int grhandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,key);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(grhandle);
  }
  else {
    pcVar3 = (char *)FUN_00863fb4(*(undefined4 *)(iVar2 + 0x18),in_stack_0000000c,grhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00662b2c
// name:      GetGroupValueIndByHandle
// signature: DWS-native: function GetGroupValueIndByHandle(grhandle: Integer; index: Integer): String
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00864210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupValueIndByHandle(grhandle: Integer; index: Integer): String */

char * __stdcall GetGroupValueIndByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,index);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00864210(*(undefined4 *)(iVar2 + 0x18),in_stack_0000000c,grhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00662e00
// name:      GetGroupVarsCountByHandle
// signature: DWS-native: function GetGroupVarsCountByHandle(grhandle: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_008644ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupVarsCountByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupVarsCountByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008644ac(*(undefined4 *)(iVar2 + 0x18));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00663e38
// name:      GetGroupVisibleByHandle
// signature: DWS-native: function GetGroupVisibleByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupVisibleByHandle(grhandle: Integer): Boolean */

bool __stdcall GetGroupVisibleByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x194);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00665324
// name:      GroupActionsClear
// signature: DWS-native: procedure GroupActionsClear(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b5210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupActionsClear(grhandle: Integer) */

void __stdcall GroupActionsClear(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b5210();
  }
  return;
}


// ====================================================================== //
// addr:      00660d14
// name:      GroupAddGameObjectByHandle
// signature: DWS-native: procedure GroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer)
// body_size: 54
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007060d8, FUN_007b1d74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer) */

void __stdcall GroupAddGameObjectByHandle(int grhandle,int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_007b1d74(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00665008
// name:      GroupAddTrackPosition
// signature: DWS-native: procedure GroupAddTrackPosition(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b521c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupAddTrackPosition(grhandle: Integer) */

void __stdcall GroupAddTrackPosition(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b521c();
  }
  return;
}


// ====================================================================== //
// addr:      00661608
// name:      GroupApplyByHandle
// signature: DWS-native: procedure GroupApplyByHandle(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b65fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupApplyByHandle(grhandle: Integer) */

void __stdcall GroupApplyByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b65fc();
  }
  return;
}


// ====================================================================== //
// addr:      00661ec4
// name:      GroupApplyExtByHandle
// signature: DWS-native: procedure GroupApplyExtByHandle(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b7264, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupApplyExtByHandle(grhandle: Integer) */

void __stdcall GroupApplyExtByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b7264();
  }
  return;
}


// ====================================================================== //
// addr:      006658c0
// name:      GroupCalcCentralDirectionByHandle
// signature: DWS-native: procedure GroupCalcCentralDirectionByHandle(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b3958, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupCalcCentralDirectionByHandle(grhandle: Integer) */

void __stdcall GroupCalcCentralDirectionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b3958();
  }
  return;
}


// ====================================================================== //
// addr:      006658e0
// name:      GroupCalcCentralPositionAndDirection
// signature: DWS-native: procedure GroupCalcCentralPositionAndDirection(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b3a80, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupCalcCentralPositionAndDirection(grhandle: Integer) */

void __stdcall GroupCalcCentralPositionAndDirection(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b3a80();
  }
  return;
}


// ====================================================================== //
// addr:      00661c0c
// name:      GroupCalcCentralPositionByHandle
// signature: DWS-native: procedure GroupCalcCentralPositionByHandle(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b39f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupCalcCentralPositionByHandle(grhandle: Integer) */

void __stdcall GroupCalcCentralPositionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b39f0();
  }
  return;
}


// ====================================================================== //
// addr:      00663c10
// name:      GroupCalcEnemyGroupDataByHandle
// signature: DWS-native: procedure GroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2100, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Float) */

void __stdcall GroupCalcEnemyGroupDataByHandle(int grhandle,float maxdist)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b2100();
  }
  return;
}


// ====================================================================== //
// addr:      00663d14
// name:      GroupCalcFriendGroupDataByHandle
// signature: DWS-native: procedure GroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b24bc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Float) */

void __stdcall GroupCalcFriendGroupDataByHandle(int grhandle,float maxdist)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b24bc();
  }
  return;
}


// ====================================================================== //
// addr:      00665b58
// name:      GroupCancelDelayExecuteStateByHandle
// signature: DWS-native: procedure GroupCancelDelayExecuteStateByHandle(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b20d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupCancelDelayExecuteStateByHandle(grhandle: Integer) */

void __stdcall GroupCancelDelayExecuteStateByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b20d8();
  }
  return;
}


// ====================================================================== //
// addr:      00660d84
// name:      GroupClearGameObjectsByHandle
// signature: DWS-native: procedure GroupClearGameObjectsByHandle(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b1f20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupClearGameObjectsByHandle(grhandle: Integer) */

void __stdcall GroupClearGameObjectsByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b1f20();
  }
  return;
}


// ====================================================================== //
// addr:      00662184
// name:      GroupClearNearestObjectsByHandle
// signature: DWS-native: procedure GroupClearNearestObjectsByHandle(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bdf60, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupClearNearestObjectsByHandle(grhandle: Integer) */

void __stdcall GroupClearNearestObjectsByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bdf60();
  }
  return;
}


// ====================================================================== //
// addr:      00665028
// name:      GroupClearTrackPosition
// signature: DWS-native: procedure GroupClearTrackPosition(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b5274, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupClearTrackPosition(grhandle: Integer) */

void __stdcall GroupClearTrackPosition(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b5274();
  }
  return;
}


// ====================================================================== //
// addr:      00665abc
// name:      GroupDelayExecuteStateByHandle
// signature: DWS-native: procedure GroupDelayExecuteStateByHandle(grhandle: Integer; const state: String; ftime: Float)
// body_size: 138
// callers (0): (none)
// callees (6): FUN_00405400, FUN_0040be30, FUN_007060d8, FUN_007b2058, FUN_00863e74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupDelayExecuteStateByHandle(grhandle: Integer; const state: String;
   ftime: Float) */

void __stdcall GroupDelayExecuteStateByHandle(int grhandle,char *state,float ftime)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_00665b46;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007060d8(uVar3,grhandle);
  if (iVar4 != 0) {
    if (*(float *)(iVar4 + 0x1a4) < 0.0) {
      FUN_007b2058(iVar4,state);
    }
    else {
      FUN_00863e74(*(undefined4 *)(iVar4 + 0x18),*(undefined4 *)(iVar4 + 0x1a8),&local_8);
      cVar2 = FUN_0040be30(local_8,state);
      if (cVar2 == '\0') {
        FUN_007b2058(iVar4,state);
      }
    }
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_00665b4d;
  puStack_14 = (undefined1 *)0x665b45;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      00665144
// name:      GroupDeleteTrackByIndex
// signature: DWS-native: procedure GroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b529c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer) */

void __stdcall GroupDeleteTrackByIndex(int grhandle,int aindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b529c(iVar2,aindex);
  }
  return;
}


// ====================================================================== //
// addr:      0066124c
// name:      GroupExecuteStateByHandle
// signature: DWS-native: procedure GroupExecuteStateByHandle(grhandle: Integer; const state: String)
// body_size: 82
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405498, FUN_007060d8, FUN_007b1fb0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupExecuteStateByHandle(grhandle: Integer; const state: String) */

void __stdcall GroupExecuteStateByHandle(int grhandle,char *state)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0066129e;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  FUN_00405498(&local_8,state);
  if (iVar3 != 0) {
    FUN_007b1fb0(iVar3,local_8);
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006612a5;
  puStack_14 = (undefined1 *)0x66129d;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      00664d60
// name:      GroupExecuteStateForCirclesByHandle
// signature: DWS-native: procedure GroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: String)
// body_size: 304
// callers (0): (none)
// callees (13): FUN_00405400, FUN_0040be30, FUN_004a6a5c, FUN_005103e0, FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007bed44, ... +5 more
// ====================================================================== //


/* DWS-native: procedure GroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: String)
    */

void __stdcall GroupExecuteStateForCirclesByHandle(int grhandle,char *state)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar8;
  float10 in_ST7;
  float10 fVar9;
  undefined4 uStack_3c;
  undefined1 *puStack_38;
  undefined1 *puStack_34;
  undefined4 local_24;
  undefined1 local_20 [12];
  float local_14;
  float local_10;
  undefined4 local_c;
  int local_8;
  
  puStack_34 = &stack0xfffffffc;
  local_24 = 0;
  puStack_38 = &LAB_00664e90;
  uStack_3c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_3c;
  local_c = 0xffffffff;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007060d8(uVar3,grhandle);
  if ((iVar4 != 0) && (*(char *)(iVar4 + 0xa4) != '\0')) {
    FUN_007bed44(iVar4);
    local_10 = (float)in_ST0;
    fVar8 = in_ST7;
    iVar5 = FUN_007b1f4c(iVar4);
    iVar5 = iVar5 + -1;
    if (-1 < iVar5) {
      do {
        iVar6 = FUN_007b1d58(iVar4,iVar5);
        FUN_00890d28(*(undefined4 *)(iVar6 + 0x44),local_20);
        FUN_005103e0(local_20,iVar4 + 100);
        local_14 = (float)in_ST1 / *(float *)(iVar4 + 0x8c);
        local_8 = FUN_004a6a5c();
        fVar9 = fVar8;
        iVar7 = FUN_004a6a5c();
        if (iVar7 + -1 <= local_8) {
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),local_c,
                       &local_24);
          cVar2 = FUN_0040be30(local_24,state);
          if (cVar2 == '\0') {
            local_c = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),
                                   state);
            FUN_007ca4f8(iVar6,local_c);
          }
          else {
            FUN_007ca4f8(iVar6,local_c);
          }
        }
        iVar5 = iVar5 + -1;
        in_ST1 = in_ST2;
        in_ST2 = in_ST3;
        in_ST3 = in_ST4;
        in_ST4 = in_ST5;
        in_ST5 = in_ST6;
        in_ST6 = in_ST7;
        in_ST7 = fVar8;
        fVar8 = fVar9;
      } while (iVar5 != -1);
    }
  }
  puVar1 = puStack_34;
  *in_FS_OFFSET = uStack_3c;
  puStack_34 = &LAB_00664e97;
  puStack_38 = (undefined1 *)0x664e8f;
  FUN_00405400(&local_24,uStack_3c,puVar1);
  return;
}


// ====================================================================== //
// addr:      00661ff8
// name:      GroupFastCalcCentralPositionByHandle
// signature: DWS-native: procedure GroupFastCalcCentralPositionByHandle(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b3c28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupFastCalcCentralPositionByHandle(grhandle: Integer) */

void __stdcall GroupFastCalcCentralPositionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b3c28();
  }
  return;
}


// ====================================================================== //
// addr:      00665be0
// name:      GroupHeightReflectByHandle
// signature: DWS-native: procedure GroupHeightReflectByHandle(grhandle: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007c1f90, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupHeightReflectByHandle(grhandle: Integer) */

void __stdcall GroupHeightReflectByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c1f90(*(undefined4 *)(iVar2 + 0x14));
  }
  return;
}


// ====================================================================== //
// addr:      00663b0c
// name:      GroupInvertTurnPositionToGroupByHandle
// signature: DWS-native: procedure GroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)
// body_size: 133
// callers (0): (none)
// callees (6): FUN_004a3308, FUN_004a3564, FUN_007060d8, FUN_007b3c28, FUN_007b4520, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle:
   Integer; speed: Float; time: Float; var posx: Float; var posz: Float) */

void __stdcall
GroupInvertTurnPositionToGroupByHandle
          (int grhandle,int togrhandle,float speed,float time,float *posx,float *posz)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    *posx = 0.0;
    *posz = 0.0;
  }
  else {
    FUN_007b3c28(iVar3);
    FUN_004a3308(iVar3 + 0x54,local_28);
    FUN_004a3564(local_28,local_1c);
    FUN_007b4520(iVar2,local_1c,local_10,time,speed);
    *posx = local_10[0];
    *posz = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      006652c0
// name:      GroupRebuildCmds
// signature: DWS-native: procedure GroupRebuildCmds(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be054, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupRebuildCmds(grhandle: Integer) */

void __stdcall GroupRebuildCmds(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007be054();
  }
  return;
}


// ====================================================================== //
// addr:      00660d4c
// name:      GroupRemoveGameObjectByHandle
// signature: DWS-native: procedure GroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer)
// body_size: 54
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007060d8, FUN_007b1ed0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer) */

void __stdcall GroupRemoveGameObjectByHandle(int grhandle,int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_007b1ed0(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      006658a0
// name:      GroupResetLastTimeFastCalcCentralPosition
// signature: DWS-native: procedure GroupResetLastTimeFastCalcCentralPosition(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bff88, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupResetLastTimeFastCalcCentralPosition(grhandle: Integer) */

void __stdcall GroupResetLastTimeFastCalcCentralPosition(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bff88();
  }
  return;
}


// ====================================================================== //
// addr:      00660c64
// name:      GroupSwitchToByHandle
// signature: DWS-native: procedure GroupSwitchToByHandle(grhandle: Integer; const state: String)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00863a38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSwitchToByHandle(grhandle: Integer; const state: String) */

void __stdcall GroupSwitchToByHandle(int grhandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00863a38(*(undefined4 *)(iVar2 + 0x18),state);
  }
  return;
}


// ====================================================================== //
// addr:      00663b94
// name:      GroupTurnPositionToGroupByHandle
// signature: DWS-native: procedure GroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)
// body_size: 122
// callers (0): (none)
// callees (5): FUN_004a3308, FUN_007060d8, FUN_007b3c28, FUN_007b4520, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer;
   speed: Float; time: Float; var posx: Float; var posz: Float) */

void __stdcall
GroupTurnPositionToGroupByHandle
          (int grhandle,int togrhandle,float speed,float time,float *posx,float *posz)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined1 local_1c [12];
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    *posx = 0.0;
    *posz = 0.0;
  }
  else {
    FUN_007b3c28(iVar3);
    FUN_004a3308(iVar3 + 0x54,local_1c);
    FUN_007b4520(iVar2,local_1c,local_10,time,speed);
    *posx = local_10[0];
    *posz = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00661d0c
// name:      GroupTurnToGroupByHandle
// signature: DWS-native: procedure GroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b4578, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer) */

void __stdcall GroupTurnToGroupByHandle(int grhandle,int grhandletarget)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_007060d8(uVar1,grhandletarget);
  if (iVar2 != 0) {
    FUN_007b4578(iVar2,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00665bc0
// name:      GroupWidthReflectByHandle
// signature: DWS-native: procedure GroupWidthReflectByHandle(grhandle: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007c1edc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupWidthReflectByHandle(grhandle: Integer) */

void __stdcall GroupWidthReflectByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c1edc(*(undefined4 *)(iVar2 + 0x14));
  }
  return;
}


// ====================================================================== //
// addr:      0060de08
// name:      IsGroupByHandle
// signature: DWS-native: function IsGroupByHandle(grhandle: Integer): Boolean
// body_size: 25
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsGroupByHandle(grhandle: Integer): Boolean */

bool __stdcall IsGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      00664804
// name:      SetGroupAdditingModeByHandle
// signature: DWS-native: procedure SetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean) */

void __stdcall SetGroupAdditingModeByHandle(int grhandle,bool additingmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x144) = additingmode;
  }
  return;
}


// ====================================================================== //
// addr:      006656a0
// name:      SetGroupAlignmentToFlagmanByHandle
// signature: DWS-native: procedure SetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean) */

void __stdcall SetGroupAlignmentToFlagmanByHandle(int grhandle,bool aenabled)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x184) = aenabled;
  }
  return;
}


// ====================================================================== //
// addr:      00662adc
// name:      SetGroupBoolValueByHandle
// signature: DWS-native: procedure SetGroupBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_008641d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupBoolValueByHandle(grhandle: Integer; const key: String; value:
   Boolean) */

void __stdcall SetGroupBoolValueByHandle(int grhandle,char *key,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_008641d8(*(undefined4 *)(iVar2 + 0x18),key,value);
  }
  return;
}


// ====================================================================== //
// addr:      00662c28
// name:      SetGroupBoolValueIndByHandle
// signature: DWS-native: procedure SetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_0086444c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value:
   Boolean) */

void __stdcall SetGroupBoolValueIndByHandle(int grhandle,int index,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_0086444c(*(undefined4 *)(iVar2 + 0x18),index,value);
  }
  return;
}


// ====================================================================== //
// addr:      00664924
// name:      SetGroupCCDirToPosByHandle
// signature: DWS-native: procedure SetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean) */

void __stdcall SetGroupCCDirToPosByHandle(int grhandle,bool ccdirtopos)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x145) = ccdirtopos;
  }
  return;
}


// ====================================================================== //
// addr:      00664a3c
// name:      SetGroupCancelCollectingByHandle
// signature: DWS-native: procedure SetGroupCancelCollectingByHandle(grhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b04d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupCancelCollectingByHandle(grhandle: Integer) */

void __stdcall SetGroupCancelCollectingByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b04d4();
  }
  return;
}


// ====================================================================== //
// addr:      00662918
// name:      SetGroupCircularByHandle
// signature: DWS-native: procedure SetGroupCircularByHandle(grhandle: integer; circular: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupCircularByHandle(grhandle: integer; circular: Boolean) */

void __stdcall SetGroupCircularByHandle(int grhandle,bool circular)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0xa3) = circular;
  }
  return;
}


// ====================================================================== //
// addr:      006656e8
// name:      SetGroupCollectingIndexByHandle
// signature: DWS-native: procedure SetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007c02d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer) */

void __stdcall SetGroupCollectingIndexByHandle(int grhandle,int aindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007c02d8(iVar2,aindex);
  }
  return;
}


// ====================================================================== //
// addr:      00662488
// name:      SetGroupCollectingPointsMinAngleByHandle
// signature: DWS-native: procedure SetGroupCollectingPointsMinAngleByHandle(grhandle: integer; aminangle: Float)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupCollectingPointsMinAngleByHandle(grhandle: integer; aminangle:
   Float) */

void __stdcall SetGroupCollectingPointsMinAngleByHandle(int grhandle,float aminangle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0xc4) = aminangle;
  }
  return;
}


// ====================================================================== //
// addr:      00662ca4
// name:      SetGroupCollidedStateNameByHandle
// signature: DWS-native: procedure SetGroupCollidedStateNameByHandle(grhandle: Integer; const statename: String)
// body_size: 111
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405498, FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007ce44c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupCollidedStateNameByHandle(grhandle: Integer; const statename:
   String) */

void __stdcall SetGroupCollidedStateNameByHandle(int grhandle,char *statename)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_00662d13;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_00405498(&local_8,statename);
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 != 0) {
    iVar4 = FUN_007b1f4c(iVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        uVar2 = FUN_007b1d58(iVar3,iVar4);
        FUN_007ce44c(uVar2,local_8);
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00662d1a;
  puStack_18 = (undefined1 *)0x662d12;
  FUN_00405400(&local_8,uStack_1c,puVar1);
  return;
}


// ====================================================================== //
// addr:      00663a14
// name:      SetGroupCollisionDetectionByHandle
// signature: DWS-native: procedure SetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection: Boolean)
// body_size: 78
// callers (0): (none)
// callees (5): FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_0081fe20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection:
   Boolean) */

void __stdcall SetGroupCollisionDetectionByHandle(int grhandle,bool collisiondetection)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined3 in_stack_00000009;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_007b1d58(iVar2,iVar3);
        FUN_0081fe20(*(undefined4 *)(iVar4 + 0x98),_collisiondetection);
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006625f8
// name:      SetGroupCollisionPriorityByHandle
// signature: DWS-native: procedure SetGroupCollisionPriorityByHandle(grhandle: integer; collisionpriority: Integer)
// body_size: 36
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupCollisionPriorityByHandle(grhandle: integer; collisionpriority:
   Integer) */

void __stdcall SetGroupCollisionPriorityByHandle(int grhandle,int collisionpriority)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0x10c) + 0x14) = collisionpriority;
  }
  return;
}


// ====================================================================== //
// addr:      00662da4
// name:      SetGroupCollisionStateNamesByHandle
// signature: DWS-native: procedure SetGroupCollisionStateNamesByHandle(grhandle: Integer; const collidedstatename: String; const uncollidedstatename: String)
// body_size: 89
// callers (0): (none)
// callees (6): FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007ce44c, FUN_007ce4cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupCollisionStateNamesByHandle(grhandle: Integer; const
   collidedstatename: String; const uncollidedstatename: String) */

void __stdcall
SetGroupCollisionStateNamesByHandle(int grhandle,char *collidedstatename,char *uncollidedstatename)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        uVar1 = FUN_007b1d58(iVar2,iVar3);
        FUN_007ce44c(uVar1,collidedstatename);
        uVar1 = FUN_007b1d58(iVar2,iVar3);
        FUN_007ce4cc(uVar1,uncollidedstatename);
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00660c10
// name:      SetGroupEnabledByHandle
// signature: DWS-native: procedure SetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean) */

void __stdcall SetGroupEnabledByHandle(int grhandle,bool Enabled)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x30) = Enabled;
  }
  return;
}


// ====================================================================== //
// addr:      00664bec
// name:      SetGroupFlagmanHandleByHandle
// signature: DWS-native: procedure SetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer)
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007060d8, FUN_007b1eec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer) */

void __stdcall SetGroupFlagmanHandleByHandle(int grhandle,int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007b1eec(iVar2,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00662138
// name:      SetGroupFloatValueByHandle
// signature: DWS-native: procedure SetGroupFloatValueByHandle(grhandle: Integer; const key: String; value: Float)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00864040, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupFloatValueByHandle(grhandle: Integer; const key: String; value:
   Float) */

void __stdcall SetGroupFloatValueByHandle(int grhandle,char *key,float value)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00864040(*(undefined4 *)(iVar2 + 0x18),key,extraout_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      00662bd4
// name:      SetGroupFloatValueIndByHandle
// signature: DWS-native: procedure SetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_0086429c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value:
   Float) */

void __stdcall SetGroupFloatValueIndByHandle(int grhandle,int index,float value)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_0086429c(*(undefined4 *)(iVar2 + 0x18),index,extraout_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006645cc
// name:      SetGroupHDefragBalanceMode
// signature: DWS-native: procedure SetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean)
// body_size: 69
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean) */

void __stdcall SetGroupHDefragBalanceMode(int grhandle,bool mode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    if (mode) {
      *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) = *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) | 8;
    }
    else {
      *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) = *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) & 0xf7;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00664534
// name:      SetGroupHDefragHoleMode
// signature: DWS-native: procedure SetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean)
// body_size: 69
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean) */

void __stdcall SetGroupHDefragHoleMode(int grhandle,bool mode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    if (mode) {
      *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) = *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) | 4;
    }
    else {
      *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) = *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) & 0xfb;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00662090
// name:      SetGroupIntValueByHandle
// signature: DWS-native: procedure SetGroupIntValueByHandle(grhandle: Integer; const key: String; value: Integer)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_008640f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupIntValueByHandle(grhandle: Integer; const key: String; value:
   Integer) */

void __stdcall SetGroupIntValueByHandle(int grhandle,char *key,int value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_008640f4(*(undefined4 *)(iVar2 + 0x18),key,value);
  }
  return;
}


// ====================================================================== //
// addr:      00662b80
// name:      SetGroupIntValueIndByHandle
// signature: DWS-native: procedure SetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00864350, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value:
   Integer) */

void __stdcall SetGroupIntValueIndByHandle(int grhandle,int index,int value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00864350(*(undefined4 *)(iVar2 + 0x18),index,value);
  }
  return;
}


// ====================================================================== //
// addr:      00664d3c
// name:      SetGroupIntersectionKoefByHandle
// signature: DWS-native: procedure SetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Float)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Float) */

void __stdcall SetGroupIntersectionKoefByHandle(int grhandle,float akoef)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x168) = akoef;
  }
  return;
}


// ====================================================================== //
// addr:      00662c7c
// name:      SetGroupKeyNameIndByHandle
// signature: DWS-native: procedure SetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_008644a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name:
   String) */

void __stdcall SetGroupKeyNameIndByHandle(int grhandle,int index,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_008644a0(*(undefined4 *)(iVar2 + 0x18),index,name);
  }
  return;
}


// ====================================================================== //
// addr:      00662440
// name:      SetGroupMakeCollectingPointsByHandle
// signature: DWS-native: procedure SetGroupMakeCollectingPointsByHandle(grhandle: integer; makecollectingpoints: boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupMakeCollectingPointsByHandle(grhandle: integer;
   makecollectingpoints: boolean) */

void __stdcall SetGroupMakeCollectingPointsByHandle(int grhandle,bool makecollectingpoints)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0xba) = makecollectingpoints;
  }
  return;
}


// ====================================================================== //
// addr:      00663814
// name:      SetGroupNameByHandle
// signature: DWS-native: procedure SetGroupNameByHandle(grhandle: Integer; const name: String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupNameByHandle(grhandle: Integer; const name: String) */

void __stdcall SetGroupNameByHandle(int grhandle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0xc,name);
  }
  return;
}


// ====================================================================== //
// addr:      00665c48
// name:      SetGroupNoRebuildCmdsByHandle
// signature: DWS-native: procedure SetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean) */

void __stdcall SetGroupNoRebuildCmdsByHandle(int grhandle,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x1ac) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00664a5c
// name:      SetGroupOnStateCollectingPointReachedByHandle
// signature: DWS-native: procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const state: String)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const
   state: String) */

void __stdcall SetGroupOnStateCollectingPointReachedByHandle(int grhandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x158,state);
  }
  return;
}


// ====================================================================== //
// addr:      006628d8
// name:      SetGroupPriorityByHandle
// signature: DWS-native: procedure SetGroupPriorityByHandle(priority: Integer; grhandle: Integer)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupPriorityByHandle(priority: Integer; grhandle: Integer) */

void __stdcall SetGroupPriorityByHandle(int priority,int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x1c) = priority;
  }
  return;
}


// ====================================================================== //
// addr:      00662894
// name:      SetGroupSTArrowAngleByHandle
// signature: DWS-native: procedure SetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bfd1c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Float) */

void __stdcall SetGroupSTArrowAngleByHandle(int grhandle,float angle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bfd1c();
  }
  return;
}


// ====================================================================== //
// addr:      006627ac
// name:      SetGroupSTOHandleByHandle
// signature: DWS-native: procedure SetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer)
// body_size: 96
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007060d8, FUN_007b1f54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer) */

void __stdcall SetGroupSTOHandleByHandle(int grhandle,int stohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_007060d8(uVar1,stohandle);
    if (iVar3 == 0) {
      uVar1 = GetDMScriptRoot();
      iVar3 = FUN_00706090(uVar1,stohandle);
      if (iVar3 == 0) {
        FUN_007b1f54(iVar2,0);
      }
      else {
        FUN_007b1f54(iVar2,stohandle);
      }
    }
    else {
      FUN_007b1f54(iVar2,iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0066251c
// name:      SetGroupSmoothPointsEndByHandle
// signature: DWS-native: procedure SetGroupSmoothPointsEndByHandle(grhandle: integer; smoothpointsend: boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupSmoothPointsEndByHandle(grhandle: integer; smoothpointsend:
   boolean) */

void __stdcall SetGroupSmoothPointsEndByHandle(int grhandle,bool smoothpointsend)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0xbc) = smoothpointsend;
  }
  return;
}


// ====================================================================== //
// addr:      006624d4
// name:      SetGroupSmoothPointsStartByHandle
// signature: DWS-native: procedure SetGroupSmoothPointsStartByHandle(grhandle: integer; smoothpointsstart: boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupSmoothPointsStartByHandle(grhandle: integer; smoothpointsstart:
   boolean) */

void __stdcall SetGroupSmoothPointsStartByHandle(int grhandle,bool smoothpointsstart)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0xbb) = smoothpointsstart;
  }
  return;
}


// ====================================================================== //
// addr:      006620b8
// name:      SetGroupStateTargetPositionByHandle
// signature: DWS-native: procedure SetGroupStateTargetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)
// body_size: 73
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupStateTargetPositionByHandle(grhandle: Integer; x: Float; y: Float;
   z: Float) */

void __stdcall SetGroupStateTargetPositionByHandle(int grhandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x38),0,extraout_ECX,x);
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x38),1,extraout_ECX_00,y);
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x38),2,extraout_ECX_01,z);
  }
  return;
}


// ====================================================================== //
// addr:      00664a88
// name:      SetGroupStretchBrushMatName
// signature: DWS-native: procedure SetGroupStretchBrushMatName(grhandle: Integer; const matname: String)
// body_size: 107
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007101f0, FUN_00870ae0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupStretchBrushMatName(grhandle: Integer; const matname: String) */

void __stdcall SetGroupStretchBrushMatName(int grhandle,char *matname)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    if (*(int *)(*(int *)(iVar3 + 0x138) + 0xac) == 0) {
      *(undefined4 *)(iVar2 + 0x160) = 0xffffffff;
    }
    else {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
      uVar1 = FUN_00870ae0(*(undefined4 *)(*(int *)(iVar3 + 0x138) + 0xac),matname);
      *(undefined4 *)(iVar2 + 0x160) = uVar1;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006625ac
// name:      SetGroupStretchFactorByHandle
// signature: DWS-native: procedure SetGroupStretchFactorByHandle(grhandle: integer; stretchfactor: Float)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupStretchFactorByHandle(grhandle: integer; stretchfactor: Float) */

void __stdcall SetGroupStretchFactorByHandle(int grhandle,float stretchfactor)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0xc0) = stretchfactor;
  }
  return;
}


// ====================================================================== //
// addr:      00663790
// name:      SetGroupStringTagByHandle
// signature: DWS-native: procedure SetGroupStringTagByHandle(grhandle: Integer; const tag: String)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupStringTagByHandle(grhandle: Integer; const tag: String) */

void __stdcall SetGroupStringTagByHandle(int grhandle,char *tag)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0xe0,tag);
  }
  return;
}


// ====================================================================== //
// addr:      006629f0
// name:      SetGroupTagByHandle
// signature: DWS-native: procedure SetGroupTagByHandle(grhandle: Integer; tag: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupTagByHandle(grhandle: Integer; tag: Integer) */

void __stdcall SetGroupTagByHandle(int grhandle,int tag)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xd8) = tag;
  }
  return;
}


// ====================================================================== //
// addr:      006649d8
// name:      SetGroupTagControlByHandle
// signature: DWS-native: procedure SetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer) */

void __stdcall SetGroupTagControlByHandle(int grhandle,int tagcontrol)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x3c) = tagcontrol;
  }
  return;
}


// ====================================================================== //
// addr:      00662644
// name:      SetGroupTestPriorityOptionByHandle
// signature: DWS-native: procedure SetGroupTestPriorityOptionByHandle(grhandle: integer; tpo: String)
// body_size: 105
// callers (0): (none)
// callees (5): FUN_00405400, FUN_004058b0, FUN_007060d8, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupTestPriorityOptionByHandle(grhandle: integer; tpo: String) */

void __stdcall SetGroupTestPriorityOptionByHandle(int grhandle,char *tpo)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x662650;
  FUN_004058b0(tpo);
  puStack_10 = &LAB_006626ad;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007060d8(uVar3,grhandle);
  if (iVar4 != 0) {
    uVar2 = FUN_00895358(PTR_PTR_008fbde0,7,tpo,*(undefined1 *)(*(int *)(iVar4 + 0x10c) + 0x28));
    *(undefined1 *)(*(int *)(iVar4 + 0x10c) + 0x28) = uVar2;
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006626b4;
  puStack_10 = (undefined1 *)0x6626ac;
  FUN_00405400(&tpo,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      00662d24
// name:      SetGroupUncollidedStateNameByHandle
// signature: DWS-native: procedure SetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename: String)
// body_size: 111
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405498, FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, FUN_007ce4cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename:
   String) */

void __stdcall SetGroupUncollidedStateNameByHandle(int grhandle,char *statename)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_00662d93;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_00405498(&local_8,statename);
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 != 0) {
    iVar4 = FUN_007b1f4c(iVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        uVar2 = FUN_007b1d58(iVar3,iVar4);
        FUN_007ce4cc(uVar2,local_8);
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00662d9a;
  puStack_18 = (undefined1 *)0x662d92;
  FUN_00405400(&local_8,uStack_1c,puVar1);
  return;
}


// ====================================================================== //
// addr:      00662564
// name:      SetGroupUseArrowAngleByHandle
// signature: DWS-native: procedure SetGroupUseArrowAngleByHandle(grhandle: integer; usearrowangle: boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupUseArrowAngleByHandle(grhandle: integer; usearrowangle: boolean) */

void __stdcall SetGroupUseArrowAngleByHandle(int grhandle,bool usearrowangle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0xbd) = usearrowangle;
  }
  return;
}


// ====================================================================== //
// addr:      00664618
// name:      SetGroupVDefragBalanceMode
// signature: DWS-native: procedure SetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean)
// body_size: 69
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean) */

void __stdcall SetGroupVDefragBalanceMode(int grhandle,bool mode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    if (mode) {
      *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) = *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) | 2;
    }
    else {
      *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) = *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) & 0xfd;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00664580
// name:      SetGroupVDefragHoleMode
// signature: DWS-native: procedure SetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean)
// body_size: 69
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean) */

void __stdcall SetGroupVDefragHoleMode(int grhandle,bool mode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    if (mode) {
      *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) = *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) | 1;
    }
    else {
      *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) = *(byte *)(*(int *)(iVar2 + 0x14) + 0x3a) & 0xfe;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00661188
// name:      SetGroupValueByHandle
// signature: DWS-native: procedure SetGroupValueByHandle(grhandle: Integer; const key: String; const value: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00863fd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupValueByHandle(grhandle: Integer; const key: String; const value:
   String) */

void __stdcall SetGroupValueByHandle(int grhandle,char *key,char *value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00863fd0(*(undefined4 *)(iVar2 + 0x18),key,value);
  }
  return;
}


// ====================================================================== //
// addr:      00662b04
// name:      SetGroupValueIndByHandle
// signature: DWS-native: procedure SetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_0086422c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value:
   String) */

void __stdcall SetGroupValueIndByHandle(int grhandle,int index,char *value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_0086422c(*(undefined4 *)(iVar2 + 0x18),index,value);
  }
  return;
}


// ====================================================================== //
// addr:      00662e24
// name:      SetGroupVarsCountByHandle
// signature: DWS-native: procedure SetGroupVarsCountByHandle(grhandle: Integer; count: Integer)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_008644b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupVarsCountByHandle(grhandle: Integer; count: Integer) */

void __stdcall SetGroupVarsCountByHandle(int grhandle,int count)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_008644b8(*(undefined4 *)(iVar2 + 0x18),count);
  }
  return;
}


// ====================================================================== //
// addr:      00663e18
// name:      SetGroupVisibleByHandle
// signature: DWS-native: procedure SetGroupVisibleByHandle(grhandle: Integer; visible: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bff48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupVisibleByHandle(grhandle: Integer; visible: Boolean) */

void __stdcall SetGroupVisibleByHandle(int grhandle,bool visible)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bff48(iVar2,visible);
  }
  return;
}


