// =============================================================== //
// Anonymous bucket: 0x0065xxxx  (3 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_00650980             @ 00650980  body=64, c=2/2
//   FUN_006542cc             @ 006542cc  body=266, c=1/7
//   FUN_0065791c             @ 0065791c  body=5959, c=1/0
//
// =============================================================== //

// --- FUN_00650980  @00650980  body=64  c=2/2 ---
//   callees: FUN_00650980, _System_IsClass
//   callers: FUN_00650980, GetGameObjectRootHandleByHandle


int FUN_00650980(int param_1)

{
  undefined *obj;
  bool bVar1;
  
  obj = *(undefined **)(param_1 + 0x58);
  if (((obj != (undefined *)0x0) &&
      (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac), bVar1)) &&
     (*(char *)(param_1 + 0xa0) == '\0')) {
    param_1 = FUN_00650980(obj);
  }
  return param_1;
}


// --- FUN_006542cc  @006542cc  body=266  c=1/7 ---
//   callees: FUN_0078eb78, FUN_007c7eac, FUN_007cc808, FUN_007ce3c0, FUN_007ce3cc, FUN_007d1824, FUN_007d5d0c
//   callers: GObjDoProcFrndsStLog2


undefined1 FUN_006542cc(int param_1,int param_2,int param_3,int param_4)

{
  int iVar1;
  char cVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  
  cVar2 = FUN_007d1824(*(undefined4 *)(param_1 + 0xcc));
  if ((cVar2 == *(char *)(param_4 + 0x14)) &&
     (iVar3 = FUN_007ce3c0(param_1), *(int *)(param_4 + 0x18) < iVar3)) {
    uVar4 = FUN_007d5d0c(*(undefined4 *)(param_1 + 0xcc));
    iVar3 = FUN_007ce3c0(param_1);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar5 = FUN_007ce3cc(param_1,iVar3);
        iVar1 = *(int *)(iVar5 + 0xa8);
        if ((((iVar5 != param_3) && (cVar2 = FUN_007c7eac(iVar5), cVar2 != '\0')) &&
            ((iVar1 == param_2 || (cVar2 = FUN_0078eb78(param_2,iVar1), cVar2 != '\0')))) &&
           (((cVar2 = FUN_007d1824(*(undefined4 *)(iVar5 + 0xcc)),
             cVar2 == *(char *)(param_4 + 0x14) &&
             (uVar6 = FUN_007cc808(param_1,iVar5), (uVar6 & 0x7f) == (uVar4 & 0x7f))) &&
            (uVar6 = FUN_007cc808(iVar5,param_1), (uVar6 & 0x7f) != *(uint *)(param_4 + 0x1c))))) {
          return 0;
        }
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return 1;
}


// --- FUN_0065791c  @0065791c  body=5959  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_0065791c(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupEnabledByHandle(grhandle: Integer): Boolean",
             GetGroupEnabledByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean)",
             SetGroupEnabledByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCurrentStateByHandle(grhandle: Integer): String",
             GetGroupCurrentStateByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSwitchToByHandle(grhandle: Integer; const state: String)",
             GroupSwitchToByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function CreateGroup(const playername: String; const groupname: String): Integer",
             CreateGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function CreateGroupByPlHandle(const playerhandle: Integer; const groupname: String): Integer"
             ,CreateGroupByPlHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer)",
             GroupAddGameObjectByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer)"
             ,GroupRemoveGameObjectByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupClearGameObjectsByHandle(grhandle: Integer)",
             GroupClearGameObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer",
             GetGroupCountGameObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex: Integer): Integer"
             ,GetGroupGOHandleByGOIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RemoveGroupByHandle(grhandle: Integer)",RemoveGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function CountGroup(const playername: String): Integer",CountGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1," function CountGroupByHandle(playerhandle: Integer): Integer",
             CountGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupNameByIndex(const playername: String; groupindex: Integer): String",
             GetGroupNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGRHandleByIndex(const playername: String; groupindex: Integer): Integer",
             GetGRHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex: Integer): Integer"
             ,GetGRHandleByPlayerHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetMovementModeByHandle(grhandle: Integer; const movementmode: String)"
             ,GroupSetMovementModeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetMinXByHandle(grhandle: Integer): Float",GroupGetMinXByHandle
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetMinYByHandle(grhandle: Integer): Float",GroupGetMinYByHandle
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetOffsetXByHandle(grhandle: Integer): Float",
             GroupGetOffsetXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetOffsetYByHandle(grhandle: Integer): Float",
             GroupGetOffsetYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetMovementModeByHandle(grhandle: Integer): String",
             GroupGetMovementModeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCurrentPlayerName(): String",GetGroupCurrentPlayerName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCurrentGroupName(): String",GetGroupCurrentGroupName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCurrentGRHandle(): Integer",GetGroupCurrentGRHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupStateTargetPositionXByHandle(grhandle: Integer): Float",
             GetGroupStateTargetPositionXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupStateTargetPositionYByHandle(grhandle: Integer): Float",
             GetGroupStateTargetPositionYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupStateTargetPositionZByHandle(grhandle: Integer): Float",
             GetGroupStateTargetPositionZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupValueByHandle(grhandle: Integer; const key: String; const value: String)"
             ,SetGroupValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupValueByHandle(grhandle: Integer; const key: String): String"
             ,GetGroupValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupGameObjectExistsByHandle(grhandle: Integer; const basename: String): Boolean"
             ,GetGroupGameObjectExistsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer): Integer"
             ,GetGroupNearestGameObjectByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupExecuteStateByHandle(grhandle: Integer; const state: String)",
             GroupExecuteStateByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean)",
             GroupSetDesignTimeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetDesignTimeByHandle(grhandle: Integer): Boolean",
             GroupGetDesignTimeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)",
             GroupSetPositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Float; y: Float; z: Float)"
             ,GroupSetPositionTrackNodesByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)",
             GroupSetDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetDirectPosAndDirByHandle(grhandle: Integer; x, y, z, dirx, diry, dirz: Float)"
             ,GroupSetDirectPosAndDirByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetObjectsDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)"
             ,GroupSetObjectsDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSetMinXByHandle(grhandle: Integer; minx: Float)",
             GroupSetMinXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSetMinYByHandle(grhandle: Integer; miny: Float)",
             GroupSetMinYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetCentralPositionXByHandle(grhandle: Integer): Float",
             GroupGetCentralPositionXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetCentralPositionYByHandle(grhandle: Integer): Float",
             GroupGetCentralPositionYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetCentralPositionZByHandle(grhandle: Integer): Float",
             GroupGetCentralPositionZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean)",
             GroupSetRandomOffsetByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetRandomOffsetByHandle(grhandle: Integer): Boolean",
             GroupGetRandomOffsetByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGameObjectsGridSetColumnsByHandle(grhandle: Integer; columns: Integer)"
             ,GroupGameObjectsGridSetColumnsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGameObjectsGridGetColumnsByHandle(grhandle: Integer): Integer",
             GroupGameObjectsGridGetColumnsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGameObjectsGridGetRowsByHandle(grhandle: Integer): Integer",
             GroupGameObjectsGridGetRowsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer; const gridformat: String)"
             ,GroupGameObjectsGridSetGridFormatByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): String",
             GroupGameObjectsGridGetGridFormatByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupApplyByHandle(grhandle: Integer)",GroupApplyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupGameObjectsGridRebuildByHandle(grhandle: Integer)",
             GroupGameObjectsGridRebuildByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGameObjectsGridRebuildExtByHandle(grhandle: Integer; x, y, dirx, diry: Float)"
             ,GroupGameObjectsGridRebuildExtByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupGameObjectsGridRebuildExtDefaultByHandle(grhandle: Integer)",
             GroupGameObjectsGridRebuildExtDefaultByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSetOffsetXByHandle(grhandle: Integer; offsetx: Float)",
             GroupSetOffsetXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSetOffsetyByHandle(grhandle: Integer; offsety: Float)",
             GroupSetOffsetyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSetAngleByHandle(grhandle: Integer; angle: Float)",
             GroupSetAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetAngleByHandle(grhandle: Integer): Float",
             GroupGetAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean)",
             GroupSetNearestPointByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetNearestPointByHandle(grhandle: Integer): Boolean",
             GroupGetNearestPointByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetDirectionXByHandle(grhandle: Integer): Float",
             GroupGetDirectionXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetDirectionYByHandle(grhandle: Integer): Float",
             GroupGetDirectionYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetDirectionZByHandle(grhandle: Integer): Float",
             GroupGetDirectionZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean",
             GroupGetPermitWidthReflectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean",
             GroupGetPermitHeightReflectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetPermitWidthReflectionByHandle(grhandle: Integer; permitwidthreflection: Boolean)"
             ,GroupSetPermitWidthReflectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetPermitHeightReflectionByHandle(grhandle: Integer; permitheightreflection: Boolean)"
             ,GroupSetPermitHeightReflectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetFindPathByHandle(grhandle: Integer): Boolean",
             GroupGetFindPathByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetDirectPathByHandle(grhandle: Integer): Boolean",
             GroupGetDirectPathByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetDirectPathColPointCancel(grhandle: Integer): Boolean",
             GroupGetDirectPathColPointCancel);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupSetDirectPathColPointCancel(grhandle: Integer; directpathcolpointcancel: Boolean)"
             ,GroupSetDirectPathColPointCancel);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetTopLeftCoordXByHandle(grhandle: Integer): Float",
             GroupGetTopLeftCoordXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetTopLeftCoordYByHandle(grhandle: Integer): Float",
             GroupGetTopLeftCoordYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetTopLeftCoordZByHandle(grhandle: Integer): Float",
             GroupGetTopLeftCoordZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetTopRightCoordXByHandle(grhandle: Integer): Float",
             GroupGetTopRightCoordXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetTopRightCoordYByHandle(grhandle: Integer): Float",
             GroupGetTopRightCoordYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetTopRightCoordZByHandle(grhandle: Integer): Float",
             GroupGetTopRightCoordZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetBottomLeftCoordXByHandle(grhandle: Integer): Float",
             GroupGetBottomLeftCoordXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetBottomLeftCoordYByHandle(grhandle: Integer): Float",
             GroupGetBottomLeftCoordYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetBottomLeftCoordZByHandle(grhandle: Integer): Float",
             GroupGetBottomLeftCoordZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetBottomRightCoordXByHandle(grhandle: Integer): Float",
             GroupGetBottomRightCoordXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetBottomRightCoordYByHandle(grhandle: Integer): Float",
             GroupGetBottomRightCoordYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetBottomRightCoordZByHandle(grhandle: Integer): Float",
             GroupGetBottomRightCoordZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetRadiusByHandle(grhandle: Integer): Float",
             GroupGetRadiusByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetPositionXByHandle(grhandle: Integer): Float",
             GroupGetPositionXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetPositionYByHandle(grhandle: Integer): Float",
             GroupGetPositionYByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetPositionZByHandle(grhandle: Integer): Float",
             GroupGetPositionZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupCalcCentralPositionByHandle(grhandle: Integer)",
             GroupCalcCentralPositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer; needdefragmentation: Boolean)"
             ,GroupGameObjectsGridSetNeedDefragmantationByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer): Boolean"
             ,GroupGameObjectsGridGetNeedDefragmantationByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetAbsoluteHeightByHandle(grhandle: Integer): Float",
             GroupGetAbsoluteHeightByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetAbsoluteWidthByHandle(grhandle: Integer): Float",
             GroupGetAbsoluteWidthByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Float"
             ,GroupGetDistanceByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer)",
             GroupTurnToGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSetPickedByHandle(grhandle: Integer; picked: Boolean)",
             GroupSetPickedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetPickedByHandle(grhandle: Integer): Boolean",
             GroupGetPickedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupGameObjectsGridIsGameObjectInRowByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean"
             ,GetGroupGameObjectsGridIsGameObjectInRowByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupGameObjectsGridIsGameObjectInColByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean"
             ,GetGroupGameObjectsGridIsGameObjectInColByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupGameObjectHandleByGridColRow(grhandle: Integer; col: Integer; row: Integer): Integer"
             ,GetGroupGameObjectHandleByGridColRow);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupGameObjectHandleByGridColRowNearest(grhandle: Integer; col: Integer; row: Integer; colnearest: Boolean; rownearest: Boolean): Integer"
             ,GetGroupGameObjectHandleByGridColRowNearest);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupApplyExtByHandle(grhandle: Integer)",GroupApplyExtByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer): Boolean"
             ,GroupGameObjectsGridGetIsDefragmentationNeededByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetCenterFirstRowXByHandle(grhandle: Integer): Float",
             GroupGetCenterFirstRowXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetCenterFirstRowZByHandle(grhandle: Integer): Float",
             GroupGetCenterFirstRowZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetCenterLastRowXByHandle(grhandle: Integer): Float",
             GroupGetCenterLastRowXByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetCenterLastRowZByHandle(grhandle: Integer): Float",
             GroupGetCenterLastRowZByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupFastCalcCentralPositionByHandle(grhandle: Integer)",
             GroupFastCalcCentralPositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean"
             ,GroupGetIsEnemyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupIntValueByHandle(grhandle: Integer; const key: String): Integer",
             GetGroupIntValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupIntValueByHandle(grhandle: Integer; const key: String; value: Integer)"
             ,SetGroupIntValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupStateTargetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)"
             ,SetGroupStateTargetPositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFloatValueByHandle(grhandle: Integer; const key: String): Float",
             GetGroupFloatValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupFloatValueByHandle(grhandle: Integer; const key: String; value: Float)"
             ,SetGroupFloatValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer",
             GetGroupCountNearestObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupClearNearestObjectsByHandle(grhandle: Integer)",
             GroupClearNearestObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float)"
             ,GroupGetNearestObjectsInAreaByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer",
             GetGroupNearestObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Float)",
             GroupSetDirectionViaAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetAngleViaDirectionByHandle(grhandle: Integer): Float",
             GetAngleViaDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetInvertAngleViaDirectionByHandle(grhandle: Integer): Float",
             GetInvertAngleViaDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGameObjectsGridGetCountNullCellsHandle(grhandle: Integer): Integer",
             GroupGameObjectsGridGetCountNullCellsHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGameObjectsGridGetGameObjectHandlePosition(gohandle: Integer; var col: Integer; var row: Integer): Boolean"
             ,GroupGameObjectsGridGetGameObjectHandlePosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGameObjectsGridSetGameObjectHandlePosition(gohandle: Integer; const col: Integer; const row: Integer)"
             ,GroupGameObjectsGridSetGameObjectHandlePosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupGameObjectsGridDefragmantationByHandle(grhandle: Integer)",
             GroupGameObjectsGridDefragmantationByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer): Boolean"
             ,GroupGameObjectsGridGetIsDefragmentationNeededHByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer)",
             GroupGameObjectsGridDefragmantationHByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupMakeCollectingPointsByHandle(grhandle: integer; makecollectingpoints: boolean)"
             ,SetGroupMakeCollectingPointsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean",
             GetGroupMakeCollectingPointsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupCollectingPointsMinAngleByHandle(grhandle: integer; aminangle: Float)"
             ,SetGroupCollectingPointsMinAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Float",
             GetGroupCollectingPointsMinAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupSmoothPointsStartByHandle(grhandle: integer; smoothpointsstart: boolean)"
             ,SetGroupSmoothPointsStartByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean",
             GetGroupSmoothPointsStartByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupSmoothPointsEndByHandle(grhandle: integer; smoothpointsend: boolean)"
             ,SetGroupSmoothPointsEndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean",
             GetGroupSmoothPointsEndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupUseArrowAngleByHandle(grhandle: integer; usearrowangle: boolean)",
             SetGroupUseArrowAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean",
             GetGroupUseArrowAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupStretchFactorByHandle(grhandle: integer; stretchfactor: Float)",
             SetGroupStretchFactorByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupStretchFactorByHandle(grhandle: Integer): Float",
             GetGroupStretchFactorByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupCollisionPriorityByHandle(grhandle: integer; collisionpriority: Integer)"
             ,SetGroupCollisionPriorityByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCollisionPriorityByHandle(grhandle: Integer): Integer",
             GetGroupCollisionPriorityByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupTestPriorityOptionByHandle(grhandle: integer; tpo: String)",
             SetGroupTestPriorityOptionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupTestPriorityOptionByHandle(grhandle: Integer): String",
             GetGroupTestPriorityOptionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupUncollidedPositionByHandle(grhandle: Integer; x: Float; y: Float; rad: Integer; var resx: Float; var resy: Float): Boolean"
             ,GetGroupUncollidedPositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupSTOHandleByHandle(grhandle: Integer): Integer",
             GetGroupSTOHandleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer)",
             SetGroupSTOHandleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupSTOTypeByHandle(grhandle: Integer): Integer",
             GetGroupSTOTypeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupSTArrowAngleByHandle(grhandle: Integer): Float",
             GetGroupSTArrowAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Float)",
             SetGroupSTArrowAngleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupStateCollectingCounterByHandle(grhandle: integer): Integer",
             GetGroupStateCollectingCounterByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupPriorityByHandle(priority: Integer; grhandle: Integer)",
             SetGroupPriorityByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupPriorityByHandle(grhandle: Integer): Integer",
             GetGroupPriorityByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupCircularByHandle(grhandle: integer; circular: Boolean)",
             SetGroupCircularByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCircularByHandle(grhandle: integer): Boolean",
             GetGroupCircularByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCircularBuildedByHandle(grhandle: integer): Boolean",
             GetGroupCircularBuildedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupBaseReflectedByHandle(grhandle: integer): Boolean",
             GetGroupBaseReflectedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupFinalReflectedByHandle(grhandle: integer): Boolean",
             GetGroupFinalReflectedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupTagByHandle(grhandle: Integer): Integer",GetGroupTagByHandle
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupTagByHandle(grhandle: Integer; tag: Integer)",
             SetGroupTagByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupRelativeQuarterExtByHandle(grhandle1: integer; grhandle2: integer; fov: Float): integer"
             ,GetGroupRelativeQuarterExtByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupRelativeQuarterPointExtByHandle(grhandle: integer; x: Float; y: Float; fov: Float): integer"
             ,GetGroupRelativeQuarterPointExtByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupPlayerHandleByHandle(grhandle: integer): integer",
             GetGroupPlayerHandleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupBoolValueByHandle(grhandle: Integer; const key: String): Boolean",
             GetGroupBoolValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean)"
             ,SetGroupBoolValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value: String)"
             ,SetGroupValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupValueIndByHandle(grhandle: Integer; index: Integer): String"
             ,GetGroupValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer",
             GetGroupIntValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer)"
             ,SetGroupIntValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Float",
             GetGroupFloatValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float)"
             ,SetGroupFloatValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean",
             GetGroupBoolValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean)"
             ,SetGroupBoolValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): String",
             GetGroupKeyNameIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name: String)"
             ,SetGroupKeyNameIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupCollidedStateNameByHandle(grhandle: Integer; const statename: String)"
             ,SetGroupCollidedStateNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename: String)"
             ,SetGroupUncollidedStateNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupCollisionStateNamesByHandle(grhandle: Integer; const collidedstatename: String; const uncollidedstatename: String)"
             ,SetGroupCollisionStateNamesByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupVarsCountByHandle(grhandle: Integer): Integer",
             GetGroupVarsCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupVarsCountByHandle(grhandle: Integer; count: Integer)",
             SetGroupVarsCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsCurrentPointByHandle(grhandle: Integer; index: Integer)",
             SetGroupGameObjectsCurrentPointByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsExecuteStateByHandle(grhandle: Integer; const statename: String)"
             ,SetGroupGameObjectsExecuteStateByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsExecuteStateByCollideTagByHandle(grhandle: Integer; atag: Integer; const statename: String)"
             ,SetGroupGameObjectsExecuteStateByCollideTagByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsDelayExecuteStateByHandle(grhandle: Integer; const statename: String; aoffset, anoise, ainc: Float)"
             ,SetGroupGameObjectsDelayExecuteStateByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupGameObjectsTrackPointClearByHandle(grhandle: Integer)",
             SetGroupGameObjectsTrackPointClearByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsSwitchToStateByHandle(grhandle: Integer; const statename: String)"
             ,SetGroupGameObjectsSwitchToStateByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsIntValueByHandle(grhandle: Integer; const key: String; value: Integer)"
             ,SetGroupGameObjectsIntValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsFloatValueByHandle(grhandle: Integer; const key: String; value: Float)"
             ,SetGroupGameObjectsFloatValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean)"
             ,SetGroupGameObjectsBoolValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsValueByHandle(grhandle: Integer; const key: String; const value: String)"
             ,SetGroupGameObjectsValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer)"
             ,SetGroupGameObjectsIntValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float)"
             ,SetGroupGameObjectsFloatValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsValueIndByHandle(grhandle: Integer; index: Integer; const value: String)"
             ,SetGroupGameObjectsValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean)"
             ,SetGroupGameObjectsBoolValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupGameObjectsExecuteStateResetTrackPointByHandle(grhandle: Integer; const statename: String)"
             ,SetGroupGameObjectsExecuteStateResetTrackPointByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupNameByHandle(grhandle: Integer): String",
             GetGroupNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupStringTagByHandle(grhandle: Integer): String",
             GetGroupStringTagByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupStringTagByHandle(grhandle: Integer; const tag: String)",
             SetGroupStringTagByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer)",
             SetMinMaxGridCols);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol: Integer)"
             ,GetMinMaxGridCols);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupNameByHandle(grhandle: Integer; const name: String)",
             SetGroupNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupIndexByHandle(grhandle: Integer): Integer",
             GetGroupIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer"
             ,GetGroupEnemyGRHandleInAreaByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer"
             ,GetGroupFriendGRHandleInAreaByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection: Boolean)"
             ,SetGroupCollisionDetectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Float",
             GroupGetAngleViaCentralDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Float",
             GroupGetInvertAngleViaCentralDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Float"
             ,GroupGetAngleToGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)"
             ,GroupInvertTurnPositionToGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)"
             ,GroupTurnPositionToGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Float)",
             GroupCalcEnemyGroupDataByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer",
             GetGroupCountOfEnemyGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer"
             ,GetGroupEnemyGroupDataHandleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Float"
             ,GetGroupEnemyGroupDataDistByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer"
             ,GetGroupEnemyGroupDataMyRQByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer"
             ,GetGroupEnemyGroupDataHisRQByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Float)"
             ,GroupCalcFriendGroupDataByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer",
             GetGroupCountOfFriendGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer"
             ,GetGroupFriendGroupDataHandleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer): Float"
             ,GetGroupFriendGroupDataDistByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer"
             ,GetGroupFriendGroupDataMyRQByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer"
             ,GetGroupFriendGroupDataHisRQByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupVisibleByHandle(grhandle: Integer; visible: Boolean)",
             SetGroupVisibleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupVisibleByHandle(grhandle: Integer): Boolean",
             GetGroupVisibleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean",
             GetGroupDirectPathToGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer): Float"
             ,GetGroupFastDistanceToGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer"
             ,GetGroupFriendGroupBetweenGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer"
             ,GetGroupFriendGroupBetweenGroupLineByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; aFOV: Float): Integer"
             ,GetGroupFriendGroupBetweenGroupInMyFOVByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer",
             GetGroupMinDistIndexToEnemyGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer"
             ,GetEnemyGroupBetweenGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer"
             ,GetEnemyGroupBetweenGroupLineByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; afov: Float): Integer"
             ,GetEnemyGroupBetweenGroupInMyFOVByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz: Float): Integer"
             ,GetGroupBetweenCoordsHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Float",
             GetGroupMinDistToEnemyGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer",
             GetGroupMinDistHandleToEnemyGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer",
             GetGroupMinDistIndexToFriendGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Float",
             GetGroupMinDistToFriendGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer",
             GetGroupMinDistHandleToFriendGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupGridChangedByHandle(grhandle: Integer): Boolean",
             GetGroupGridChangedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Float; var z: Float)"
             ,GroupGetCenterFirstRowByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGetCenterLastRowByHandle(grhandle: Integer; var x: Float; var z: Float)"
             ,GroupGetCenterLastRowByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGetCenterFirstColByHandle(grhandle: Integer; var x: Float; var z: Float)"
             ,GroupGetCenterFirstColByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGetCenterLastColByHandle(grhandle: Integer; var x: Float; var z: Float)"
             ,GroupGetCenterLastColByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer): Boolean"
             ,GetGroupInFrontOfGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer"
             ,GetGroupFriendCountInQuarterByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer"
             ,GetGroupEnemyCountInQuarterByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer"
             ,GetGroupNearestFriendIndexInQuarterByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer"
             ,GetGroupNearestEnemyIndexInQuarterByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Float): Integer"
             ,GetGroupNearestFriendIndexInDistByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Float): Integer"
             ,GetGroupNearestEnemyIndexInDistByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Float): Boolean",
             GetGroupExistFriendInDistByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Float): Boolean",
             GetGroupExistEnemyInDistByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean"
             ,GetGroupExistFriendInQuarterByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean"
             ,GetGroupExistEnemyInQuarterByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Float): Integer"
             ,GetGroupNearestEnemyIndexInFrontByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean)",
             SetGroupHDefragHoleMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean)",
             SetGroupVDefragHoleMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean)",
             SetGroupHDefragBalanceMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean)",
             SetGroupVDefragBalanceMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean)",
             GetGroupDefragHoleModes);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v: Boolean)"
             ,GetGroupDefragBalanceModes);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupMaxHoleHorizontal(grhandle: Integer): Integer",
             GetGroupMaxHoleHorizontal);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupMaxHoleVertical(grhandle: Integer): Integer",
             GetGroupMaxHoleVertical);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer",
             GetGroupMaxUnbalanceHorizontal);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupMaxUnbalanceVertical(grhandle: Integer): Integer",
             GetGroupMaxUnbalanceVertical);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer; maxevadedist: Float; var x: Float; var z: Float)"
             ,GetGroupEvadeFromGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupAdditingModeByHandle(grhandle: Integer): Boolean",
             GetGroupAdditingModeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean)",
             SetGroupAdditingModeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Float): Integer"
             ,GetGroupNearestEnemyIndexInMyFrontByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)"
             ,GetGroupComeToGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)"
             ,GetGroupComeToGroupNoTestByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCCDirToPosByHandle(grhandle: Integer): Boolean",
             GetGroupCCDirToPosByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean)",
             SetGroupCCDirToPosByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer",
             GetGroupMovementGameObjectsCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupPositionChangedByHandle(grhandle: Integer): Boolean",
             GetGroupPositionChangedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGroupCenterDirectionByHandle(grhandle: Integer; var x: Float; var y: Float; var z: Float)"
             ,GetGroupCenterDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer)",
             SetGroupTagControlByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupTagControlByHandle(grhandle: Integer): Integer",
             GetGroupTagControlByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupArmyIndexByHandle(grhandle: Integer): Integer",
             GetGroupArmyIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupCancelCollectingByHandle(grhandle: Integer)",
             SetGroupCancelCollectingByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const state: String)"
             ,SetGroupOnStateCollectingPointReachedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupStretchBrushMatName(grhandle: Integer; const matname: String)",
             SetGroupStretchBrushMatName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupStretchBrushMatName(grhandle: Integer): String",
             GetGroupStretchBrushMatName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer; offset: Float; priority: integer): Boolean"
             ,GetGroupDirectVisibleGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority: integer): Boolean"
             ,GetGroupCheckLineToGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer)"
             ,SetGroupFlagmanHandleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer",
             GetGroupFlagmanHandleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGroupsListInArea(x: Float; y: Float; width: Float; height: Float)",
             GetGroupsListInArea);
  (**(code **)(*param_1 + 0x30))(param_1," function GetGroupsListCount: Integer",GetGroupsListCount)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupsListGroupHandleByIndex(aindex: Integer): Integer",
             GetGroupsListGroupHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupIntersectionKoefByHandle(grhandle: Integer): Float",
             GetGroupIntersectionKoefByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Float)",
             SetGroupIntersectionKoefByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: String)"
             ,GroupExecuteStateForCirclesByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean)",
             SetGroupExtPointsBuild);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupExtPointsMinDist(grhandle: Integer; avalue: Float)",
             SetGroupExtPointsMinDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupExtPointsMaxDist(grhandle: Integer; avalue: Float)",
             SetGroupExtPointsMaxDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupExtPointsAngle(grhandle: Integer; avalue: Float)",
             SetGroupExtPointsAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetGroupExtPointsBuild(grhandle: Integer): Boolean)",
             GetGroupExtPointsBuild);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetGroupExtPointsMinDist(grhandle: Integer): Float)",
             GetGroupExtPointsMinDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetGroupExtPointsMaxDist(grhandle: Integer): Float)",
             GetGroupExtPointsMaxDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"function GetGroupExtPointsAngle(grhandle: Integer): Float)",
             GetGroupExtPointsAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupStretchBrushTrackMode(grhandle: Integer): Boolean",
             GetGroupStretchBrushTrackMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupAddTrackPosition(grhandle: Integer)",GroupAddTrackPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupClearTrackPosition(grhandle: Integer)",GroupClearTrackPosition)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az: Float): Boolean"
             ,GroupGetTrackPositionByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle: Float): Boolean"
             ,GroupGetTrackAngleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols: Integer): Boolean"
             ,GroupGetTrackColsByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetTrackPositionCount(grhandle: Integer): Integer",
             GroupGetTrackPositionCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer)",
             GroupDeleteTrackByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupIsTrackMode(grhandle: Integer): Boolean",GetGroupIsTrackMode
            );
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGroupTrackTargetProp(grhandle: Integer; var ax, az: Float; var aangle: Float; var acols: Integer)"
             ,GetGroupTrackTargetProp);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Float; var x,y,z: Float)"
             ,GetGroupRetreatVector);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupRebuildCmds(grhandle: Integer)",GroupRebuildCmds);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupActionsCount(grhandle: Integer):Integer",
             GetGroupActionsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupActionRemoveByIndex(grhandle: Integer; aaction: Integer)",
             GroupActionRemoveByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupActionsClear(grhandle: Integer)",GroupActionsClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String):String"
             ,GetGroupActionValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String):Integer"
             ,GetGroupActionIntValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String):Boolean"
             ,GetGroupActionBoolValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String):Float"
             ,GetGroupActionFloatValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :String)"
             ,SetGroupActionValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Integer)"
             ,SetGroupActionIntValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Boolean)"
             ,SetGroupActionBoolValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Float)"
             ,SetGroupActionFloatValueByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupEndPointsCount(grhandle: Integer): Integer",
             GetGroupEndPointsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean)",
             SetGroupAlignmentToFlagmanByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean",
             GetGroupAlignmentToFlagmanByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float): Boolean"
             ,GetGroupUnitsMinMaxDistanceByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure CalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float)"
             ,CalcGroupUnitsMinMaxDistanceByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer)"
             ,SetGroupCollectingIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupCollectingIndexByHandle(grhandle: Integer): Integer",
             GetGroupCollectingIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupResetLastTimeFastCalcCentralPosition(grhandle: Integer)",
             GroupResetLastTimeFastCalcCentralPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupCalcCentralDirectionByHandle(grhandle: Integer)",
             GroupCalcCentralDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupCalcCentralPositionAndDirection(grhandle: Integer)",
             GroupCalcCentralPositionAndDirection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupControlModeIntByHandle(grhandle: Integer): Integer",
             GetGroupControlModeIntByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer",
             GetGroupBVRayCastIntersectedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupDelayExecuteStateNameByHandle(grhandle: Integer): String",
             GetGroupDelayExecuteStateNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupDelayExecuteStateByHandle(grhandle: Integer; const state: String; ftime: Float)"
             ,GroupDelayExecuteStateByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupCancelDelayExecuteStateByHandle(grhandle: Integer)",
             GroupCancelDelayExecuteStateByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure DoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: String)",
             DoGroupProcLogic0);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean)",
             GroupSetStaticGridByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GroupGetStaticGridByHandle(grhandle: Integer): Boolean",
             GroupGetStaticGridByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupWidthReflectByHandle(grhandle: Integer)",
             GroupWidthReflectByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GroupHeightReflectByHandle(grhandle: Integer)",
             GroupHeightReflectByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupIDByHandle(grhandle: Integer): Integer",GetGroupIDByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GroupGameObjectsGridInitialize(grhandle: Integer; rows, cols: Integer)",
             GroupGameObjectsGridInitialize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean)",
             SetGroupNoRebuildCmdsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean",
             GetGroupNoRebuildCmdsByHandle);
  return 1;
}


