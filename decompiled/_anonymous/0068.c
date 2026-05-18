// =============================================================== //
// Anonymous bucket: 0x0068xxxx  (3 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_00686c84             @ 00686c84  body=37, c=0/0
//   FUN_00686cbc             @ 00686cbc  body=2236, c=1/0
//   FUN_0068b7d8             @ 0068b7d8  body=5262, c=1/0
//
// =============================================================== //

// --- FUN_00686c84  @00686c84  body=37  c=0/0 ---


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00686c84(void)

{
  undefined4 uVar1;
  undefined4 *in_FS_OFFSET;
  undefined1 auStack_10 [12];
  
  uVar1 = *in_FS_OFFSET;
  *in_FS_OFFSET = auStack_10;
  _DAT_009048f8 = _DAT_009048f8 + 1;
  *in_FS_OFFSET = uVar1;
  return;
}


// --- FUN_00686cbc  @00686cbc  body=2236  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_00686cbc(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapValue(const key: String; const value: String)",SetMapValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapValue(const key: String): String",GetMapValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapIntValue(const key: String; value: Integer)",SetMapIntValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapIntValue(const key: String): Integer",GetMapIntValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapFloatValue(const key: String; value: Float)",SetMapFloatValue)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapFloatValue(const key: String): Float",GetMapFloatValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapBoolValue(const key: String): Boolean",GetMapBoolValue);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapBoolValue(const key: String; value: Boolean)",SetMapBoolValue)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapValueInd(index: Integer; const value: String)",SetMapValueInd)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapValueInd(index: Integer): String",GetMapValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapIntValueInd(index: Integer): Integer",GetMapIntValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapIntValueInd(index: Integer; value: Integer)",SetMapIntValueInd
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapFloatValueInd(index: Integer): Float",GetMapFloatValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapFloatValueInd(index: Integer; value: Float)",
             SetMapFloatValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapBoolValueInd(index: Integer): Boolean",GetMapBoolValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapBoolValueInd(index: Integer; value: Boolean)",
             SetMapBoolValueInd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapExecuteState(const state: String)",MapExecuteState);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure MapClearStateMachine",MapClearStateMachine);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure MapClearStates",MapClearStates);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure MapStateAdd(const state: String)",MapStateAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapStateAddCodeLine(const state, codeline : String)",
             MapStateAddCodeLine);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetInitState(const state: String)",MapSetInitState);
  (**(code **)(*param_1 + 0x30))(param_1," function MapGetInitState : String",MapGetInitState);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetSaveState(const state : String)",MapSetSaveState);
  (**(code **)(*param_1 + 0x30))(param_1," function MapGetSaveState : String",MapGetSaveState);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetLoadState(const state : String)",MapSetLoadState);
  (**(code **)(*param_1 + 0x30))(param_1," function MapGetLoadState : String",MapGetLoadState);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetLoadFullState(const state : String)",MapSetLoadFullState);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetLoadFullState : String",MapGetLoadFullState);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetStateMachineStore(const val : Boolean)",
             MapSetStateMachineStore);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetStateMachineStore : Boolean",MapGetStateMachineStore);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetStackStore(const val : Boolean)",MapSetStackStore);
  (**(code **)(*param_1 + 0x30))(param_1," function MapGetStackStore : Boolean",MapGetStackStore);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetStateMachineReset(const val : Boolean)",
             MapSetStateMachineReset);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetStateMachineReset : Boolean",MapGetStateMachineReset);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetInfoStructStore(const val : Boolean)",MapSetInfoStructStore);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetInfoStructStore : Boolean",MapGetInfoStructStore);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetInfoStructReset(const val : Boolean)",MapSetInfoStructReset);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetInfoStructReset : Boolean",MapGetInfoStructReset);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetInitMachineFileName : String",MapGetInitMachineFileName);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure MapGenerateUniqueId",MapGenerateUniqueId);
  (**(code **)(*param_1 + 0x30))(param_1," function GetMapUniqueId : String",GetMapUniqueId);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapCollisionTag(x, y : Float; buselayers: Boolean): Integer",
             GetMapCollisionTag);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetMapCollisionTagInRadius(x, y : Float; rad : Integer; buselayers: Boolean): Integer"
             ,GetMapCollisionTagInRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure MapDrawCollision(x, y : Float; tag : Integer; radius : Float; round : Boolean)"
             ,MapDrawCollision);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapDrawCustomMaskCollision(x, y, angle : Float; tag : Integer)",
             MapDrawCustomMaskCollision);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure MapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag : Integer)",
             MapDrawCustomMaskCollisionInGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetCustomMaskSize(w, h : Integer)",MapSetCustomMaskSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapSetCustomMaskItem(x, y : Integer; val: Boolean)",
             MapSetCustomMaskItem);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ClearTrackNodeList(const group: String)",ClearTrackNodeList);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddTrackNode(const group: String; const x, y, z : Float; const alayer : Integer) : Integer"
             ,AddTrackNode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function AddTrackNodeCheckPos(const group: String; const x, y, z : Float; const alayer : Integer; const checkpos : Boolean) : Integer"
             ,AddTrackNodeCheckPos);
  (**(code **)(*param_1 + 0x30))(param_1," function GetTrackNodeCount : Integer",GetTrackNodeCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeHandleByIndex(const index : Integer) : Integer",
             GetTrackNodeHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeHandleByPosition(const x, y, z : Float) : Integer",
             GetTrackNodeHandleByPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetTrackNodePositionByIndex(const index : Integer; var x, y, z : Float)",
             GetTrackNodePositionByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeHandleByGOHandle(const gohandle : Integer) : Integer",
             GetTrackNodeHandleByGOHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)",
             ConnectTrackNodesByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure OneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)",
             OneSideConnectTrackNodesByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ReflectTrackNodeConnections",ReflectTrackNodeConnections);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BreakConnectionsByTrackNodes(dist: Float)",
             BreakConnectionsByTrackNodes);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetTrackNodeNeighboursCountByHandle(const tnhandle : Integer) : Integer",
             GetTrackNodeNeighboursCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle, index : Integer) : Integer"
             ,GetTrackNodeNeighbourHandleByHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetTrackNodePositionByHandle(const tnhandle : Integer; var x, y, z : Float)"
             ,GetTrackNodePositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetLayerTrackNodesCount(const layer : Integer) : Integer",
             GetLayerTrackNodesCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetTrackNodeHandleByLayerByIndex(const layer, index : Integer) : Integer",
             GetTrackNodeHandleByLayerByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetTrackNodePathByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean",
             GetTrackNodePathByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeLayerByHandle(const tnhandle: Integer) : Integer",
             GetTrackNodeLayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetTrackNodePositionByHandle(const tnhandle : Integer; x, y, z : Float)",
             SetTrackNodePositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function TrackNodePathExistByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean",
             TrackNodePathExistByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean"
             ,GetTrackNodesConnectedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodesCountByGroup(const agroup : String) : Integer",
             GetTrackNodesCountByGroup);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetTrackNodeBoundedByHandle(const tnhandle : Integer; const cbounded : Boolean)"
             ,SetTrackNodeBoundedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetTrackNodeBoundingPositionByHandle(const tnhandle : Integer; const posx, posy, posz : Float)"
             ,SetTrackNodeBoundingPositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetTrackNodeBoundingDirectionByHandle(const tnhandle : Integer; const dirx, diry, dirz : Float)"
             ,SetTrackNodeBoundingDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetTrackNodeFOVByHandle(const tnhandle : Integer; const fov : Float)",
             SetTrackNodeFOVByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeNameByHandle(const tnhandle : Integer) : String",
             GetTrackNodeNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetTrackNodeNameByHandle(const tnhandle : Integer; const aname : String)",
             SetTrackNodeNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeTPCount : Integer",GetTrackNodeTPCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure GetTrackNodeTPByIndex(const tpIndex : Integer; var x, y : Float)",
             GetTrackNodeTPByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetNearestTrackNodeHandle(const x, y : Float; layer : Integer) : Integer",
             GetNearestTrackNodeHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeEnabledByHandle(const tnhandle : Integer) : Boolean",
             GetTrackNodeEnabledByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetTrackNodeEnabledByHandle(const tnhandle : Integer; const aenabled : Boolean)"
             ,SetTrackNodeEnabledByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeDistFactorByHandle(const tnhandle : Integer) : Float",
             GetTrackNodeDistFactorByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetTrackNodeDistFactorByHandle(const tnhandle : Integer; const adistfactor : Float)"
             ,SetTrackNodeDistFactorByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodePathLength : Float",GetTrackNodePathLength);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeleteTrackNodeByIndex(const index : Integer)",
             DeleteTrackNodeByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeIndexByHandle(const tnhandle : Integer) : Integer",
             GetTrackNodeIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeIndexByName(const name : String) : Integer",
             GetTrackNodeIndexByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetTrackNodeNameByIndex(const index : Integer) : String",
             GetTrackNodeNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetTrackNodeNameByIndex(const index : Integer; const name : String)"
             ,SetTrackNodeNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetOrCreateTrackNodeList(index : Integer) : Integer",
             GetOrCreateTrackNodeList);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetActiveTrackNodeList(index : Integer)",SetActiveTrackNodeList);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetActiveTrackNodeListIndex : Integer",GetActiveTrackNodeListIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapInitMachineHandle : Integer",GetMapInitMachineHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapInitMachineLoadFromFile(const val : String)",
             MapInitMachineLoadFromFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PathDataThreadTerminate",PathDataThreadTerminate);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure PathDataThreadResume",PathDataThreadResume);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure PathDataThreadSuspend",PathDataThreadSuspend);
  (**(code **)(*param_1 + 0x30))
            (param_1," function PathDataThreadSuspended : Boolean",PathDataThreadSuspended);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PathDataThreadSafeClean",PathDataThreadSafeClean);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PathDataThreadDeltaPriority(const val : Integer)",
             PathDataThreadDeltaPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PathDataThreadDynamicPriority(const val : Boolean)",
             PathDataThreadDynamicPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PathDataThreadStaticPriority(const val : Integer)",
             PathDataThreadStaticPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PathDataThreadMinPriority(const val : Integer)",
             PathDataThreadMinPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PathDataThreadMaxPriority(const val : Integer)",
             PathDataThreadMaxPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PathDataThreadSleepLength(const val : Integer)",
             PathDataThreadSleepLength);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PathDataThreadSleepStep(const val : Integer)",
             PathDataThreadSleepStep);
  (**(code **)(*param_1 + 0x30))
            (param_1," function PathDataThreadCount : Integer",PathDataThreadCount);
  (**(code **)(*param_1 + 0x30))(param_1," function MapUniqIdCounter : Integer",MapUniqIdCounter);
  (**(code **)(*param_1 + 0x30))(param_1," function MapUniqNullIndex : Integer",MapUniqNullIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapUniqueGOListCount : Integer",MapUniqueGOListCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapUniqueGOListByIndex(index : Integer) : Integer",
             MapUniqueGOListByIndex);
  (**(code **)(*param_1 + 0x30))(param_1," function GetMapNextUniqId: Integer",GetMapNextUniqId);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapUseUniqNullIndex: Boolean",GetMapUseUniqNullIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetMapUseUniqNullIndex(const val: Boolean)",SetMapUseUniqNullIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapAngleCollisionTagClear",MapAngleCollisionTagClear);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapAngleCollisionTagCount : Integer",MapAngleCollisionTagCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function MapAngleCollisionTagAdd(startangle, endangle : Float; tag : Integer) : Integer"
             ,MapAngleCollisionTagAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapAngleCollisionTagDelete(index : Integer)",
             MapAngleCollisionTagDelete);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetMapAngleCollisionTagByIndex(index : Integer; var startangle : Float; var endangle : Float; var tag : Integer)"
             ,GetMapAngleCollisionTagByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapAngleCollisionTagExists(tag : Integer) : Boolean",
             GetMapAngleCollisionTagExists);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetMapAngleCollisionTagByAngle(angle : Float) : Integer",
             GetMapAngleCollisionTagByAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapAngleCollisionTagLoadFromFile(const filename : String)",
             MapAngleCollisionTagLoadFromFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure MapAngleCollisionTagSaveToFile(const filename : String)",
             MapAngleCollisionTagSaveToFile);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function MapReplaceTiles(const oldtileind, newtileind : Integer; const swap : Boolean) : Integer"
             ,MapReplaceTiles);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetTileBlockByTileIndex(const index : Integer) : String",
             MapGetTileBlockByTileIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetTileIndexByTileBlock(const tile : String): Integer",
             MapGetTileIndexByTileBlock);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetAngleByAxisX(const x, z, dx : Float) : Float",
             MapGetAngleByAxisX);
  (**(code **)(*param_1 + 0x30))
            (param_1," function MapGetAngleByAxisZ(const x, z, dz : Float) : Float",
             MapGetAngleByAxisZ);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure NewMap(const awidth, aheight, atilebrush: Integer)",NewMap);
  return 1;
}


// --- FUN_0068b7d8  @0068b7d8  body=5262  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_0068b7d8(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerEnabled(const playername: String): Boolean",
             GetPlayerEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerEnabled(const playername: String; enabled: Boolean)",
             SetPlayerEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStatic(const playername: String): Boolean",GetPlayerStatic)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerStatic(const playername: String; Static: Boolean)",
             SetPlayerStatic);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerValueByHandle(plhandle: Integer; const key: String; const value: String)"
             ,SetPlayerValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerValueByHandle(plhandle: Integer; const key: String): String",
             GetPlayerValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerIntValueByHandle(plhandle: Integer; const key: String; value: Integer)"
             ,SetPlayerIntValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer",
             GetPlayerIntValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerFloatValueByHandle(plhandle: Integer; const key: String; value: Float)"
             ,SetPlayerFloatValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerFloatValueByHandle(plhandle: Integer; const key: String): Float",
             GetPlayerFloatValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean",
             GetPlayerBoolValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerBoolValueByHandle(plhandle: Integer; const key: String; value: Boolean)"
             ,SetPlayerBoolValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: String)"
             ,SetPlayerValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerValueIndByHandle(plhandle: Integer; index: Integer): String",
             GetPlayerValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer",
             GetPlayerIntValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer)"
             ,SetPlayerIntValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Float",
             GetPlayerFloatValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Float)"
             ,SetPlayerFloatValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean",
             GetPlayerBoolValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean)"
             ,SetPlayerBoolValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PlayerExecuteStateByHandle(plhandle: Integer; const state: String)",
             PlayerExecuteStateByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerControlMode(const playername: String): String",
             GetPlayerControlMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerControlMode(const playername: String; const controlmode: String)",
             SetPlayerControlMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerControlModeByHandle(plhandle: Integer): String",
             GetPlayerControlModeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerControlModeByHandle(plhandle: Integer; const controlmode: String)",
             SetPlayerControlModeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerControlModeIntByHandle(plhandle: Integer): Integer",
             GetPlayerControlModeIntByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer)",
             SetPlayerControlModeIntByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerGameObjectsSwitchToState(const playername: String; const statename: String)"
             ,PlayerGameObjectsSwitchToState);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerGameObjectByBaseNameSwitchToState(const playername: String; const basename: String; const statename: String)"
             ,PlayerGameObjectByBaseNameSwitchToState);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerCountOfGameObjects(const playername: String): Integer",
             GetPlayerCountOfGameObjects);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function CreatePlayerGameObject(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): String"
             ,CreatePlayerGameObject);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerNameByIndex(playerindex: Integer): String",
             GetPlayerNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerNameByIndex(playerindex: Integer; const newplayername: String)",
             SetPlayerNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerHandleByIndex(playerindex: Integer): Integer",
             GetPlayerHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerControlModeByIndex(playerindex: Integer): String",
             GetPlayerControlModeByIndex);
  (**(code **)(*param_1 + 0x30))(param_1," function GetCountOfPlayers(): Integer",GetCountOfPlayers)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerNameByControlMode(const controlmode: String): String",
             GetPlayerNameByControlMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerNameInterfaceIO(): String",GetPlayerNameInterfaceIO);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerHandleInterfaceIO(): Integer",GetPlayerHandleInterfaceIO);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerIndexInterfaceIO(): Integer",GetPlayerIndexInterfaceIO);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerHandleInterfaceIO(const plhandle: Integer)",
             SetPlayerHandleInterfaceIO);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function CreatePlayer(const playername, racename, controlmode: String): Integer",
             CreatePlayer);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function CreatePlayerFirst(const playername, racename, controlmode: String): Integer"
             ,CreatePlayerFirst);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function CreatePlayerInsert(const playername, racename, controlmode: String; const index: Integer): Integer"
             ,CreatePlayerInsert);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ExchangePlayerIndex(const index1, index2: Integer)",
             ExchangePlayerIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function CreatePlayerGameObject2(const playername: String; const racename: String; const basename: String; const meshname: String; const materialname: String; positionx: Float; positiony: Float; positionz: Float): String"
             ,CreatePlayerGameObject2);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure ClearPlayers()",ClearPlayers);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetIsEnemyPlayers(const playername1: String; const playername2: String): Boolean"
             ,GetIsEnemyPlayers);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetIsFriendPlayers(const playername1: String; const playername2: String): Boolean"
             ,GetIsFriendPlayers);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean"
             ,GetIsFriendPlayersByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean"
             ,GetIsEnemyPlayersByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function CreatePlayerGameObjectHandle(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer"
             ,CreatePlayerGameObjectHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function CreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer"
             ,CreatePlayerGameObjectHandleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCurrentPlayerName(): String",GetCurrentPlayerName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerCountOfEnemyPlayers(const playername: String): Integer",
             GetPlayerCountOfEnemyPlayers);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer",
             GetPlayerCountOfEnemyPlayersByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetEnemyPlayerNameByIndex(const playername: String; index: Integer): String"
             ,GetEnemyPlayerNameByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer"
             ,GetEnemyPlayerHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer",
             GetPlayerCountOfFriendPlayersByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer"
             ,GetFriendPlayerHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerHandleByName(const playername: String): Integer",
             GetPlayerHandleByName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer)",
             SetPlayerStretchBrushRowsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushRowsCount(plhandle: Integer): Integer",
             GetPlayerStretchBrushRowsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer)"
             ,SetPlayerStretchBrushRowPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AddPlayerStretchBrushGroupHandle(grhandle: Integer)",
             AddPlayerStretchBrushGroupHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerStretchBrushGroupHandle(grhandle: Integer)",
             SetPlayerStretchBrushGroupHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ClearPlayerStretchBrushGroups(plhandle: Integer)",
             ClearPlayerStretchBrushGroups);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ApplyPlayerStretchBrush(plhandle: Integer)",ApplyPlayerStretchBrush)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ApplyGroupStretchBrush(grhandle: Integer)",ApplyGroupStretchBrush);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean)",
             SetPlayerStretchBrushCompleted);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PlayerStretchBrushRayTrace(plhandle: Integer)",
             PlayerStretchBrushRayTrace);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer"
             ,GetPlayerStretchBrushGroupHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushCompleted(plhandle: Integer): Boolean",
             GetPlayerStretchBrushCompleted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer",
             GetPlayerStretchBrushGroupsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushGroupCols(grhandle: Integer): Integer",
             GetPlayerStretchBrushGroupCols);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushGroupRows(grhandle: Integer): Integer",
             GetPlayerStretchBrushGroupRows);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Float",
             GetPlayerStretchBrushGroupTargetAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Float"
             ,GetPlayerStretchBrushGroupTargetPositionX);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Float"
             ,GetPlayerStretchBrushGroupTargetPositionY);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean",
             GetPlayerStretchBrushGroupWallMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer)",
             SetPlayerStretchBrushGroupCols);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Float)",
             SetPlayerStretchBrushGroupTargetAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Float; z: Float)"
             ,SetPlayerStretchBrushGroupTargetPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean)",
             SetPlayerStretchBrushGroupWallMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean)"
             ,SetPlayerStretchBrushAdditiveMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean",
             GetPlayerStretchBrushAdditiveMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmClassicDefence);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmClassicAttack);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmDeepDefence);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmDeepAttack);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmRightFlankDefence);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmRightFlankAttack);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmLeftFlankDefence);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmLeftFlankAttack);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmLine);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean"
             ,ProcessPlayerSLogicFrmPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Float; posy: Float): Boolean"
             ,ProcessPlayerSLogicFrmPointDot);
  (**(code **)(*param_1 + 0x30))
            (param_1," function ProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean",
             ProcessPlayerSLogicFrmAntiCover);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function ProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Float; fromy: Float; tox: Float; toy: Float): Boolean"
             ,ProcessPlayerStretchBrushLogicLines);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure ProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Float; posy: Float; dirx: Float; diry: Float; changepos: Boolean)"
             ,ProcessPlayerSLogicFrmRotate);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayersStretchBrushesMinDistance(mindistance: Float)",
             SetPlayersStretchBrushesMinDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PlayerCastCubes2d6ByHandle(playerhandle: Integer)",
             PlayerCastCubes2d6ByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerFirstCubeByHandle(playerhandle: Integer): Integer",
             GetPlayerFirstCubeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerSecondCubeByHandle(playerhandle: Integer): Integer",
             GetPlayerSecondCubeByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerCubeRandomValue(playerhandle: Integer): Float",
             GetPlayerCubeRandomValue);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer",
             GetPlayerGameObjectsCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerNameByHandle(plhandle: Integer): String",
             GetPlayerNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerIndexByHandle(plhandle: Integer): Integer",
             GetPlayerIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)",
             PlayerCalcGroupsInArmiesByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)"
             ,PlayerCalcRectanglesInArmiesByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)"
             ,PlayerCalcRectangleInArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies: Boolean; usedirection: Boolean)"
             ,PlayerCalcRectanglesInArmiesExtByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; usedirection: Boolean)"
             ,PlayerCalcRectangleInArmyExtByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float"
             ,GetPlayerArmyDistanceByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; fov: Float): Integer"
             ,GetPlayerArmyRelativeQuarterByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; fov: Float; enemyarmy: Boolean): Integer"
             ,GetPlayerArmyRelativeQuarterToGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: String; enemyarmy: Boolean): Integer"
             ,GetPlayerArmyIndexOfNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean): String"
             ,GetPlayerArmyNameOfIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer"
             ,GetPlayerArmiesCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer"
             ,GetPlayerGroupsCountInArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean): Integer"
             ,GetPlayerGRHandleInArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean)"
             ,PlayerRemoveGroupFromArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)"
             ,GetPlayerArmyDirectionToArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float; var angle: Float)"
             ,GetPlayerArmyDirectionToGroupByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posy: Float)"
             ,GetPlayerArmyPositionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float"
             ,GetPlayerArmyWidthByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float"
             ,GetPlayerArmyHeightByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float)"
             ,GetPlayerArmyDirectionByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): String"
             ,GetPlayerArmyValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; const value: String)"
             ,SetPlayerArmyValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Integer"
             ,GetPlayerArmyIntValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Integer)"
             ,SetPlayerArmyIntValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Float"
             ,GetPlayerArmyFloatValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Float)"
             ,SetPlayerArmyFloatValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; const value: String)"
             ,SetPlayerArmyValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): String"
             ,GetPlayerArmyValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Integer"
             ,GetPlayerArmyIntValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Integer)"
             ,SetPlayerArmyIntValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Float"
             ,GetPlayerArmyFloatValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Float)"
             ,SetPlayerArmyFloatValueIndByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean"
             ,GetPlayerArmyDirectPathToArmy);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerCurrentPlHandle(): Integer",GetPlayerCurrentPlHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayersInitialArmyDist(): Float",GetPlayersInitialArmyDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayersInitialArmyDist(value: Float)",SetPlayersInitialArmyDist);
  (**(code **)(*param_1 + 0x30))(param_1," function GetPlayersDistKoef(): Float",GetPlayersDistKoef)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayersDistKoef(value: Float)",SetPlayersDistKoef);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerGrHandle(const playername: String; const groupname: String): Integer"
             ,GetPlayerGrHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: String): Integer"
             ,GetPlayerGrHandleByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies: Boolean)"
             ,PlayerSaveCurrentArmiesRectanglesByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean"
             ,GetPlayerArmiesCalcNeededByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float"
             ,GetPlayerArmyFrontCenterDistToArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)"
             ,GetPlayerArmyFrontCenterByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)"
             ,GetPlayerArmyFrontCenterDirToArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)"
             ,PlayerRemoveArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function PlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): integer",
             PlayerAddArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function PlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; grouphandle: integer): integer"
             ,PlayerAddGroupToArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure PlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; name: string)"
             ,PlayerArmySetNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)"
             ,GetPlayerArmyDistAndDirToArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float"
             ,GetPlayerArmyDistToEnemyArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; fov: Float): Integer"
             ,GetPlayerArmyRelativeQuarterToEnemyArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)"
             ,GetPlayerArmyDirectionToEnemyArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean"
             ,GetPlayerArmyDirectPathToEnemyArmy);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float"
             ,GetPlayerArmyFrontCenterDistToEnemyArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)"
             ,GetPlayerArmyFrontCenterDirToEnemyArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)"
             ,GetPlayerArmyDistAndDirToEnemyArmyByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; posx: Float; posz: Float)"
             ,SetPlayerArmyStretchPosByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)"
             ,GetPlayerArmyStretchPosByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Float; dirx: Float; diry: Float)"
             ,GetPlayerArmyStretchPosDistAndDirToArmy);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)"
             ,GetPlayerArmyStretchPosDistAndDirToEnemyArmy);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function PlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): boolean"
             ,PlayerArmyCheckLineToEnemyArmy);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function PlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x,y: Float): boolean"
             ,PlayerArmyCheckLineToPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function PlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1,y1, x2,y2: Float): boolean"
             ,PlayerArmyCheckLinePointToPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function PlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Float): boolean"
             ,PlayerArmyTestLineToEnemyArmy);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function PlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y: Float; var resx, resy: Float): boolean"
             ,PlayerArmyTestLineToPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function PlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; groupindex: integer): integer"
             ,PlayerArmyGroupSideLeftRight);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayersLogicPointMaxDistance: Float",
             GetPlayersLogicPointMaxDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float)",
             SetPlayersLogicPointMaxDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayersLogicPointMaxAngle: Float",GetPlayersLogicPointMaxAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayersLogicPointMaxAngle(amaxangle: Float)",
             SetPlayersLogicPointMaxAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeletePlayerByHandle(plhandle: Integer)",DeletePlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)",
             AddPlayerEnemyPlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)",
             AddPlayerFriendPlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)",
             DeletePlayerEnemyPlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)"
             ,DeletePlayerFriendPlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ClearEnemyPlayersByHandle(plhandle: Integer)",
             ClearEnemyPlayersByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ClearFriendPlayersByHandle(plhandle: Integer)",
             ClearFriendPlayersByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerRaceNameByHandle(plhandle: Integer): String",
             GetPlayerRaceNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerRaceTagByHandle(plhandle: Integer): Integer",
             GetPlayerRaceTagByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerRaceIndexByHandle(plhnd: Integer): Integer",
             GetPlayerRaceIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerRaceNameByHandle(const plhnd: Integer; const racename: String)",
             SetPlayerRaceNameByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerRaceTagByHandle(const plhnd, racetag: Integer)",
             SetPlayerRaceTagByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer)",
             SetPlayerRaceIndexByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean",
             GetPlayersGlobalStateMachineEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: boolean)",
             SetPlayersGlobalStateMachineEnabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean)",
             SetPlayerStretchBrushRestrictMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean",
             GetPlayerStretchBrushRestrictMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy: Float)"
             ,SetPlayerStretchBrushRestrictLTPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Float)"
             ,SetPlayerStretchBrushRestrictRBPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Float; var ltpointy: Float)"
             ,GetPlayerStretchBrushRestrictLTPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx: Float; var rbpointy: Float)"
             ,GetPlayerStretchBrushRestrictRBPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float"
             ,GetPlayerArmyDistanceToPointByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float"
             ,GetPlayerEnemyArmyDistanceToPointByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure PlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer)",
             PlayerMoveToPlayerByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Boolean"
             ,GetPlayerArmyValueIndExistedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: String): Boolean"
             ,GetPlayerArmyValueKeyExistedByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float)"
             ,SetPlayersSLogicFrmPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float; var maxangle: Float)"
             ,GetPlayersSLogicFrmPoint);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Float)"
             ,SetPlayerStretchBrushUseOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Float; var offsety: Float; var offsetz: Float)"
             ,GetPlayerStretchBrushUseOffset);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetSLogicFrmMaxWidth: Float",GetSLogicFrmMaxWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetAllFormationLogicsMaxWidth(cmaxwidth: Float)",
             SetAllFormationLogicsMaxWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Float): Float",
             GetSLogicTestLineDistance);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Float)"
             ,GetCastlePlayerBounds);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer",
             GetCastlePlayerOuterBarbakanHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer",
             GetPlayerStretchLogicLinesGO);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer)",
             SetPlayerStretchLogicLinesGO);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayersStretchLogicLinesWallMode: Boolean",
             GetPlayersStretchLogicLinesWallMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean)",
             SetPlayersStretchLogicLinesWallMode);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayersStretchTransferDist: Float",GetPlayersStretchTransferDist)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayersStretchTransferDist(adist: Float)",
             SetPlayersStretchTransferDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function PlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Float): Float"
             ,PlayerGetArmySegmentDistanceByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SLogicFrmPointGetPath(const startx, starty, endx, endy: Float): Boolean",
             SLogicFrmPointGetPath);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicGetTrackPointsCount: Integer",SLogicGetTrackPointsCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Float)",
             SLogicGetTrackPointByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetReactionRadius: Float",
             SLogicFrmRotateGetReactionRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetReactionRadius(aradius: Float)",
             SLogicFrmRotateSetReactionRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetStretchRadius: Float",
             SLogicFrmRotateGetStretchRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetStretchRadius(aradius: Float)",
             SLogicFrmRotateSetStretchRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetUseStretchRadius: Boolean",
             SLogicFrmRotateGetUseStretchRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetUseStretchRadius(avalue: Boolean)",
             SLogicFrmRotateSetUseStretchRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetStretchResult: Integer",
             SLogicFrmRotateGetStretchResult);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SLogicFrmRotateGetPosition(var posx: Float; var posy: Float; var posz: Float)"
             ,SLogicFrmRotateGetPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetAlignPosition: Boolean",
             SLogicFrmRotateGetAlignPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetAlignPosition(avalue: Boolean)",
             SLogicFrmRotateSetAlignPosition);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetAlignDefDirection: Boolean",
             SLogicFrmRotateGetAlignDefDirection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetAlignDefDirection(avalue: Boolean)",
             SLogicFrmRotateSetAlignDefDirection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetBlockRadius: Float",SLogicFrmRotateGetBlockRadius)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetBlockRadius(aradius: Float)",
             SLogicFrmRotateSetBlockRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetSamplingDirRadius: Float",
             SLogicFrmRotateGetSamplingDirRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float)",
             SLogicFrmRotateSetSamplingDirRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetDeltaAngle: Float",SLogicFrmRotateGetDeltaAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetDeltaAngle(angle: Float)",
             SLogicFrmRotateSetDeltaAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SLogicFrmRotateGetDirection(var dirx: Float; var diry: Float; var dirz: Float)"
             ,SLogicFrmRotateGetDirection);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetFindFreePosition: Boolean",
             SLogicFrmRotateGetFindFreePosition);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetFindFreePosition(avalue: Boolean)",
             SLogicFrmRotateSetFindFreePosition);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetShift: Float",SLogicFrmRotateGetShift);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetShift(avalue: Float)",SLogicFrmRotateSetShift);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetRowShift: Float",SLogicFrmRotateGetRowShift);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetRowShift(avalue: Float)",
             SLogicFrmRotateSetRowShift);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetMaxWidth: Float",SLogicFrmRotateGetMaxWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetMaxWidth(avalue: Float)",
             SLogicFrmRotateSetMaxWidth);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetMaxGroupsDist: Float",
             SLogicFrmRotateGetMaxGroupsDist);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float)",
             SLogicFrmRotateSetMaxGroupsDist);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetMaxGroupsAngle: Float",
             SLogicFrmRotateGetMaxGroupsAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetMaxGroupsAngle(avalue: Float)",
             SLogicFrmRotateSetMaxGroupsAngle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetUseReflect: Boolean",SLogicFrmRotateGetUseReflect)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetUseReflect(avalue: Boolean)",
             SLogicFrmRotateSetUseReflect);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetStaticDir: Boolean",SLogicFrmRotateGetStaticDir);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetStaticDir(avalue: Boolean)",
             SLogicFrmRotateSetStaticDir);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetUsePointFormation: Boolean",
             SLogicFrmRotateGetUsePointFormation);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetUsePointFormation(avalue: Boolean)",
             SLogicFrmRotateSetUsePointFormation);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SLogicFrmRotateGetUseLinesFormation: Boolean",
             SLogicFrmRotateGetUseLinesFormation);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SLogicFrmRotateSetUseLinesFormation(avalue: Boolean)",
             SLogicFrmRotateSetUseLinesFormation);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure ClearPlayerGameObjectsByHandle(plhandle: Integer)",
             ClearPlayerGameObjectsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerCountOfGroupsByName(plname: String): Integer",
             GetPlayerCountOfGroupsByName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer",
             GetPlayerCountOfGroupsByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: String)"
             ,SetPlayerArmyTagByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): String"
             ,GetPlayerArmyTagByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer"
             ,GetPlayerArmyStackCountByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: String; var value: String)"
             ,GetPlayerArmyStackKeyValueByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean)",
             FastClearPlayers);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function IsExistsGameObjectProperty(const racename: String; const basename: String): Boolean"
             ,IsExistsGameObjectProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean",
             GetPlayerProgressOnLanByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean)",
             SetPlayerProgressOnLanByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean",
             GetPlayerProgressOnEditByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean)",
             SetPlayerProgressOnEditByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerProgressOnceByHandle(plhnd: Integer): Boolean",
             GetPlayerProgressOnceByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean)",
             SetPlayerProgressOnceByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerGlobalBeforeSaveStateName(plhnd: Integer): String",
             GetPlayerGlobalBeforeSaveStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String)",
             SetPlayerGlobalBeforeSaveStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerGlobalAfterLoadStateName(plhnd: Integer): String",
             GetPlayerGlobalAfterLoadStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: String)",
             SetPlayerGlobalAfterLoadStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerGroupsBeforeSaveStateName(plhnd: Integer): String",
             GetPlayerGroupsBeforeSaveStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String)",
             SetPlayerGroupsBeforeSaveStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerGroupsAfterLoadStateName(plhnd: Integer): String",
             GetPlayerGroupsAfterLoadStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: String)",
             SetPlayerGroupsAfterLoadStateName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerProgressSectionMax: Integer",GetPlayerProgressSectionMax);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerProgressSectionMax(val: Integer)",
             SetPlayerProgressSectionMax);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer",
             GetPlayerProgressSectionMaxByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer)",
             SetPlayerProgressSectionMaxByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean",
             GetPlayerProgressSectionAutoClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean)",
             SetPlayerProgressSectionAutoClear);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer",
             GetPlayerProgressSectionAutoClearInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer)",
             SetPlayerProgressSectionAutoClearInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPlayerProgressSectionCount(plhnd: Integer): Integer",
             GetPlayerProgressSectionCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer",
             GetPlayerProgressSectionIntervalByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer",
             GetPlayerProgressSectionCountGOByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer"
             ,GetPlayerProgressSectionIndexByInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer"
             ,GetOrAddPlayerProgressSectionByInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer; psfunc: String)"
             ,SetPlayerProgressSectionOnReachedFuncByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer): String"
             ,GetPlayerProgressSectionOnReachedFuncByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer): Integer"
             ,GetPlayerProgressSectionGOHandleByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetProgressPlayersThread: Boolean",GetProgressPlayersThread);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetProgressPlayersThread(const v: Boolean)",SetProgressPlayersThread
            );
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetProgressPlayersPriority: Integer",GetProgressPlayersPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetProgressPlayersPriority(const v: Integer)",
             SetProgressPlayersPriority);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetProgressPlayersPerformance: Float",GetProgressPlayersPerformance)
  ;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetProgressMaxDisabled(const v: Boolean)",SetProgressMaxDisabled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetProgressMaxDisabled: Boolean",GetProgressMaxDisabled);
  return 1;
}


