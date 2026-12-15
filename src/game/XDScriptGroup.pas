unit XDScriptGroup;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XGroup, OSWGeometry, SysUtils, XGameObject, XPlayer, XStateMachine, XGameObjectsGrid, Types;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $65791C

function DScriptGetGroupEnabledByHandle(grhandle: Integer): Boolean; stdcall; // @addr $660BF0
procedure DScriptSetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean); stdcall; // @addr $660C10
function DScriptGetGroupCurrentStateByHandle(grhandle: Integer): AnsiString; stdcall; // @addr $660C30 @ida "void __stdcall $name(char **a_Result, int a_grhandle);"
procedure DScriptGroupSwitchToByHandle(grhandle: Integer; const state: AnsiString); stdcall; // @addr $660C64
function DScriptCreateGroup(const playername: AnsiString; const groupname: AnsiString): Integer; stdcall; // @addr $660C88
function DScriptCreateGroupByPlHandle(const playerhandle: Integer; const groupname: AnsiString): Integer; stdcall; // @addr $660CD8
procedure DScriptGroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer); stdcall; // @addr $660D14
procedure DScriptGroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer); stdcall; // @addr $660D4C
procedure DScriptGroupClearGameObjectsByHandle(grhandle: Integer); stdcall; // @addr $660D84
function DScriptGetGroupCountGameObjectsByHandle(grhandle: Integer): Integer; stdcall; // @addr $660DA4
function DScriptGetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex: Integer): Integer; stdcall; // @addr $660DC8
procedure DScriptRemoveGroupByHandle(grhandle: Integer); stdcall; // @addr $660DF4
function DScriptCountGroup(const playername: AnsiString): Integer; stdcall; // @addr $660E14
function DScriptCountGroupByHandle(playerhandle: Integer): Integer; stdcall; // @addr $660E50
function DScriptGetGroupNameByIndex(const playername: AnsiString; groupindex: Integer): AnsiString; stdcall; // @addr $660E88 @ida "void __stdcall $name(char **a_Result, char * a_playername, int a_groupindex);"
function DScriptGetGRHandleByIndex(const playername: AnsiString; groupindex: Integer): Integer; stdcall; // @addr $660EE8
function DScriptGetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex: Integer): Integer; stdcall; // @addr $660F34
procedure DScriptGroupSetMovementModeByHandle(grhandle: Integer; const movementmode: AnsiString); stdcall; // @addr $660F7C
function DScriptGroupGetMinXByHandle(grhandle: Integer): Single; stdcall; // @addr $660FAC
function DScriptGroupGetMinYByHandle(grhandle: Integer): Single; stdcall; // @addr $660FD4
function DScriptGroupGetOffsetXByHandle(grhandle: Integer): Single; stdcall; // @addr $660FFC
function DScriptGroupGetOffsetYByHandle(grhandle: Integer): Single; stdcall; // @addr $661024
function DScriptGroupGetMovementModeByHandle(grhandle: Integer): AnsiString; stdcall; // @addr $66104C @ida "void __stdcall $name(char **a_Result, int a_grhandle);"
function DScriptGetGroupCurrentPlayerName: AnsiString; stdcall; // @addr $661078 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGroupCurrentGroupName: AnsiString; stdcall; // @addr $6610B4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetGroupCurrentGRHandle: Integer; stdcall; // @addr $6610EC
function DScriptGetGroupStateTargetPositionXByHandle(grhandle: Integer): Single; stdcall; // @addr $661110
function DScriptGetGroupStateTargetPositionYByHandle(grhandle: Integer): Single; stdcall; // @addr $661138
function DScriptGetGroupStateTargetPositionZByHandle(grhandle: Integer): Single; stdcall; // @addr $661160
procedure DScriptSetGroupValueByHandle(grhandle: Integer; const key: AnsiString; const value: AnsiString); stdcall; // @addr $661188
function DScriptGetGroupValueByHandle(grhandle: Integer; const key: AnsiString): AnsiString; stdcall; // @addr $6611B0 @ida "void __stdcall $name(char **a_Result, int a_grhandle, char * a_key);"
function DScriptGetGroupGameObjectExistsByHandle(grhandle: Integer; const basename: AnsiString): Boolean; stdcall; // @addr $6611E8
function DScriptGetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer): Integer; stdcall; // @addr $66120C
procedure DScriptGroupExecuteStateByHandle(grhandle: Integer; const state: AnsiString); stdcall; // @addr $66124C
procedure DScriptGroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean); stdcall; // @addr $6612AC
function DScriptGroupGetDesignTimeByHandle(grhandle: Integer): Boolean; stdcall; // @addr $6612CC
procedure DScriptGroupSetPositionByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $6612EC
procedure DScriptGroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $661324
procedure DScriptGroupSetDirectionByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $66137C
procedure DScriptGroupSetDirectPosAndDirByHandle(grhandle: Integer; x, y, z, dirx, diry, dirz: Single); stdcall; // @addr $6613C0
procedure DScriptGroupSetObjectsDirectionByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $661410
procedure DScriptGroupSetMinXByHandle(grhandle: Integer; minx: Single); stdcall; // @addr $661448
procedure DScriptGroupSetMinYByHandle(grhandle: Integer; miny: Single); stdcall; // @addr $661468
function DScriptGroupGetCentralPositionXByHandle(grhandle: Integer): Single; stdcall; // @addr $661488
function DScriptGroupGetCentralPositionYByHandle(grhandle: Integer): Single; stdcall; // @addr $6614AC
function DScriptGroupGetCentralPositionZByHandle(grhandle: Integer): Single; stdcall; // @addr $6614D0
procedure DScriptGroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean); stdcall; // @addr $6614F4
function DScriptGroupGetRandomOffsetByHandle(grhandle: Integer): Boolean; stdcall; // @addr $661514
procedure DScriptGroupGameObjectsGridSetColumnsByHandle(grhandle: Integer; columns: Integer); stdcall; // @addr $661538
function DScriptGroupGameObjectsGridGetColumnsByHandle(grhandle: Integer): Integer; stdcall; // @addr $66155C
function DScriptGroupGameObjectsGridGetRowsByHandle(grhandle: Integer): Integer; stdcall; // @addr $661584
procedure DScriptGroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer; const gridformat: AnsiString); stdcall; // @addr $6615AC
function DScriptGroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): AnsiString; stdcall; // @addr $6615DC @ida "void __stdcall $name(char **a_Result, int a_grhandle);"
procedure DScriptGroupApplyByHandle(grhandle: Integer); stdcall; // @addr $661608
procedure DScriptGroupGameObjectsGridRebuildByHandle(grhandle: Integer); stdcall; // @addr $661628
procedure DScriptGroupGameObjectsGridRebuildExtByHandle(grhandle: Integer; x, y, dirx, diry: Single); stdcall; // @addr $661648
procedure DScriptGroupGameObjectsGridRebuildExtDefaultByHandle(grhandle: Integer); stdcall; // @addr $661674
procedure DScriptGroupSetOffsetXByHandle(grhandle: Integer; offsetx: Single); stdcall; // @addr $66169C
procedure DScriptGroupSetOffsetyByHandle(grhandle: Integer; offsety: Single); stdcall; // @addr $6616BC
procedure DScriptGroupSetAngleByHandle(grhandle: Integer; angle: Single); stdcall; // @addr $6616DC
function DScriptGroupGetAngleByHandle(grhandle: Integer): Single; stdcall; // @addr $6616FC
procedure DScriptGroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean); stdcall; // @addr $661724
function DScriptGroupGetNearestPointByHandle(grhandle: Integer): Boolean; stdcall; // @addr $661744
function DScriptGroupGetDirectionXByHandle(grhandle: Integer): Single; stdcall; // @addr $661764
function DScriptGroupGetDirectionYByHandle(grhandle: Integer): Single; stdcall; // @addr $661788
function DScriptGroupGetDirectionZByHandle(grhandle: Integer): Single; stdcall; // @addr $6617AC
function DScriptGroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean; stdcall; // @addr $6617D0
function DScriptGroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean; stdcall; // @addr $6617F4
procedure DScriptGroupSetPermitWidthReflectionByHandle(grhandle: Integer; permitwidthreflection: Boolean); stdcall; // @addr $661818
procedure DScriptGroupSetPermitHeightReflectionByHandle(grhandle: Integer; permitheightreflection: Boolean); stdcall; // @addr $66183C
function DScriptGroupGetFindPathByHandle(grhandle: Integer): Boolean; stdcall; // @addr $661860
function DScriptGroupGetDirectPathByHandle(grhandle: Integer): Boolean; stdcall; // @addr $661884
function DScriptGroupGetDirectPathColPointCancel(grhandle: Integer): Boolean; stdcall; // @addr $6618A8
procedure DScriptGroupSetDirectPathColPointCancel(grhandle: Integer; directpathcolpointcancel: Boolean); stdcall; // @addr $6618CC
function DScriptGroupGetTopLeftCoordXByHandle(grhandle: Integer): Single; stdcall; // @addr $6618F0
function DScriptGroupGetTopLeftCoordYByHandle(grhandle: Integer): Single; stdcall; // @addr $661924
function DScriptGroupGetTopLeftCoordZByHandle(grhandle: Integer): Single; stdcall; // @addr $661958
function DScriptGroupGetTopRightCoordXByHandle(grhandle: Integer): Single; stdcall; // @addr $66198C
function DScriptGroupGetTopRightCoordYByHandle(grhandle: Integer): Single; stdcall; // @addr $6619C0
function DScriptGroupGetTopRightCoordZByHandle(grhandle: Integer): Single; stdcall; // @addr $6619F4
function DScriptGroupGetBottomLeftCoordXByHandle(grhandle: Integer): Single; stdcall; // @addr $661A28
function DScriptGroupGetBottomLeftCoordYByHandle(grhandle: Integer): Single; stdcall; // @addr $661A5C
function DScriptGroupGetBottomLeftCoordZByHandle(grhandle: Integer): Single; stdcall; // @addr $661A90
function DScriptGroupGetBottomRightCoordXByHandle(grhandle: Integer): Single; stdcall; // @addr $661AC4
function DScriptGroupGetBottomRightCoordYByHandle(grhandle: Integer): Single; stdcall; // @addr $661AF8
function DScriptGroupGetBottomRightCoordZByHandle(grhandle: Integer): Single; stdcall; // @addr $661B2C
function DScriptGroupGetRadiusByHandle(grhandle: Integer): Single; stdcall; // @addr $661B60
function DScriptGroupGetPositionXByHandle(grhandle: Integer): Single; stdcall; // @addr $661B88
function DScriptGroupGetPositionYByHandle(grhandle: Integer): Single; stdcall; // @addr $661BB4
function DScriptGroupGetPositionZByHandle(grhandle: Integer): Single; stdcall; // @addr $661BE0
procedure DScriptGroupCalcCentralPositionByHandle(grhandle: Integer); stdcall; // @addr $661C0C
procedure DScriptGroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer; needdefragmentation: Boolean); stdcall; // @addr $661C2C
function DScriptGroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer): Boolean; stdcall; // @addr $661C50
function DScriptGroupGetAbsoluteHeightByHandle(grhandle: Integer): Single; stdcall; // @addr $661C74
function DScriptGroupGetAbsoluteWidthByHandle(grhandle: Integer): Single; stdcall; // @addr $661C9C
function DScriptGroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Single; stdcall; // @addr $661CC4
procedure DScriptGroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer); stdcall; // @addr $661D0C
procedure DScriptGroupSetPickedByHandle(grhandle: Integer; picked: Boolean); stdcall; // @addr $661D40
function DScriptGroupGetPickedByHandle(grhandle: Integer): Boolean; stdcall; // @addr $661DB8
function DScriptGetGroupGameObjectsGridIsGameObjectInRowByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean; stdcall; // @addr $661DDC
function DScriptGetGroupGameObjectsGridIsGameObjectInColByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean; stdcall; // @addr $661E1C
function DScriptGetGroupGameObjectHandleByGridColRow(grhandle: Integer; col: Integer; row: Integer): Integer; stdcall; // @addr $661E5C
function DScriptGetGroupGameObjectHandleByGridColRowNearest(grhandle: Integer; col: Integer; row: Integer; colnearest: Boolean; rownearest: Boolean): Integer; stdcall; // @addr $661E8C
procedure DScriptGroupApplyExtByHandle(grhandle: Integer); stdcall; // @addr $661EC4
function DScriptGroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer): Boolean; stdcall; // @addr $661EE4
function DScriptGroupGetCenterFirstRowXByHandle(grhandle: Integer): Single; stdcall; // @addr $661F08
function DScriptGroupGetCenterFirstRowZByHandle(grhandle: Integer): Single; stdcall; // @addr $661F44
function DScriptGroupGetCenterLastRowXByHandle(grhandle: Integer): Single; stdcall; // @addr $661F80
function DScriptGroupGetCenterLastRowZByHandle(grhandle: Integer): Single; stdcall; // @addr $661FBC
procedure DScriptGroupFastCalcCentralPositionByHandle(grhandle: Integer); stdcall; // @addr $661FF8
function DScriptGroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean; stdcall; // @addr $662018
function DScriptGetGroupIntValueByHandle(grhandle: Integer; const key: AnsiString): Integer; stdcall; // @addr $662068
procedure DScriptSetGroupIntValueByHandle(grhandle: Integer; const key: AnsiString; value: Integer); stdcall; // @addr $662090
procedure DScriptSetGroupStateTargetPositionByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall; // @addr $6620B8
function DScriptGetGroupFloatValueByHandle(grhandle: Integer; const key: AnsiString): Single; stdcall; // @addr $662104
procedure DScriptSetGroupFloatValueByHandle(grhandle: Integer; const key: AnsiString; value: Single); stdcall; // @addr $662138
function DScriptGetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer; stdcall; // @addr $662160
procedure DScriptGroupClearNearestObjectsByHandle(grhandle: Integer); stdcall; // @addr $662184
procedure DScriptGroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Single; y: Single; width: Single; height: Single); stdcall; // @addr $6621A4
function DScriptGetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer; stdcall; // @addr $6621D0
procedure DScriptGroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Single); stdcall; // @addr $6621FC
function DScriptGetAngleViaDirectionByHandle(grhandle: Integer): Single; stdcall; // @addr $66223C
function DScriptGetInvertAngleViaDirectionByHandle(grhandle: Integer): Single; stdcall; // @addr $66226C
function DScriptGroupGameObjectsGridGetCountNullCellsHandle(grhandle: Integer): Integer; stdcall; // @addr $66229C
function DScriptGroupGameObjectsGridGetGameObjectHandlePosition(gohandle: Integer; var col: Integer; var row: Integer): Boolean; stdcall; // @addr $6622CC
procedure DScriptGroupGameObjectsGridSetGameObjectHandlePosition(gohandle: Integer; const col: Integer; const row: Integer); stdcall; // @addr $662340
procedure DScriptGroupGameObjectsGridDefragmantationByHandle(grhandle: Integer); stdcall; // @addr $6623DC
function DScriptGroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer): Boolean; stdcall; // @addr $6623FC
procedure DScriptGroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer); stdcall; // @addr $662420
procedure DScriptSetGroupMakeCollectingPointsByHandle(grhandle: Integer; makecollectingpoints: Boolean); stdcall; // @addr $662440
function DScriptGetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean; stdcall; // @addr $662464
procedure DScriptSetGroupCollectingPointsMinAngleByHandle(grhandle: Integer; aminangle: Single); stdcall; // @addr $662488
function DScriptGetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Single; stdcall; // @addr $6624AC
procedure DScriptSetGroupSmoothPointsStartByHandle(grhandle: Integer; smoothpointsstart: Boolean); stdcall; // @addr $6624D4
function DScriptGetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean; stdcall; // @addr $6624F8
procedure DScriptSetGroupSmoothPointsEndByHandle(grhandle: Integer; smoothpointsend: Boolean); stdcall; // @addr $66251C
function DScriptGetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean; stdcall; // @addr $662540
procedure DScriptSetGroupUseArrowAngleByHandle(grhandle: Integer; usearrowangle: Boolean); stdcall; // @addr $662564
function DScriptGetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean; stdcall; // @addr $662588
procedure DScriptSetGroupStretchFactorByHandle(grhandle: Integer; stretchfactor: Single); stdcall; // @addr $6625AC
function DScriptGetGroupStretchFactorByHandle(grhandle: Integer): Single; stdcall; // @addr $6625D0
procedure DScriptSetGroupCollisionPriorityByHandle(grhandle: Integer; collisionpriority: Integer); stdcall; // @addr $6625F8
function DScriptGetGroupCollisionPriorityByHandle(grhandle: Integer): Integer; stdcall; // @addr $66261C
procedure DScriptSetGroupTestPriorityOptionByHandle(grhandle: Integer; tpo: AnsiString); stdcall; // @addr $662644
function DScriptGetGroupTestPriorityOptionByHandle(grhandle: Integer): AnsiString; stdcall; // @addr $6626BC @ida "void __stdcall $name(char **a_Result, int a_grhandle);"
function DScriptGetGroupUncollidedPositionByHandle(grhandle: Integer; x: Single; y: Single; rad: Integer; var resx: Single; var resy: Single): Boolean; stdcall; // @addr $662700
function DScriptGetGroupSTOHandleByHandle(grhandle: Integer): Integer; stdcall; // @addr $662768
procedure DScriptSetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer); stdcall; // @addr $6627AC
function DScriptGetGroupSTOTypeByHandle(grhandle: Integer): Integer; stdcall; // @addr $66280C
function DScriptGetGroupSTArrowAngleByHandle(grhandle: Integer): Single; stdcall; // @addr $662864
procedure DScriptSetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Single); stdcall; // @addr $662894
function DScriptGetGroupStateCollectingCounterByHandle(grhandle: Integer): Integer; stdcall; // @addr $6628B4
procedure DScriptSetGroupPriorityByHandle(priority: Integer; grhandle: Integer); stdcall; // @addr $6628D8
function DScriptGetGroupPriorityByHandle(grhandle: Integer): Integer; stdcall; // @addr $6628F8
procedure DScriptSetGroupCircularByHandle(grhandle: Integer; circular: Boolean); stdcall; // @addr $662918
function DScriptGetGroupCircularByHandle(grhandle: Integer): Boolean; stdcall; // @addr $66293C
function DScriptGetGroupCircularBuildedByHandle(grhandle: Integer): Boolean; stdcall; // @addr $662960
function DScriptGetGroupBaseReflectedByHandle(grhandle: Integer): Boolean; stdcall; // @addr $662984
function DScriptGetGroupFinalReflectedByHandle(grhandle: Integer): Boolean; stdcall; // @addr $6629A8
function DScriptGetGroupTagByHandle(grhandle: Integer): Integer; stdcall; // @addr $6629CC
procedure DScriptSetGroupTagByHandle(grhandle: Integer; tag: Integer); stdcall; // @addr $6629F0
function DScriptGetGroupRelativeQuarterExtByHandle(grhandle1: Integer; grhandle2: Integer; fov: Single): Integer; stdcall; // @addr $662A14
function DScriptGetGroupRelativeQuarterPointExtByHandle(grhandle: Integer; x: Single; y: Single; fov: Single): Integer; stdcall; // @addr $662A58
function DScriptGetGroupPlayerHandleByHandle(grhandle: Integer): Integer; stdcall; // @addr $662A8C
function DScriptGetGroupBoolValueByHandle(grhandle: Integer; const key: AnsiString): Boolean; stdcall; // @addr $662AB4
procedure DScriptSetGroupBoolValueByHandle(grhandle: Integer; const key: AnsiString; value: Boolean); stdcall; // @addr $662ADC
procedure DScriptSetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value: AnsiString); stdcall; // @addr $662B04
function DScriptGetGroupValueIndByHandle(grhandle: Integer; index: Integer): AnsiString; stdcall; // @addr $662B2C @ida "void __stdcall $name(char **a_Result, int a_grhandle, int a_index);"
function DScriptGetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer; stdcall; // @addr $662B58
procedure DScriptSetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer); stdcall; // @addr $662B80
function DScriptGetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Single; stdcall; // @addr $662BA8
procedure DScriptSetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Single); stdcall; // @addr $662BD4
function DScriptGetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean; stdcall; // @addr $662BFC
procedure DScriptSetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean); stdcall; // @addr $662C28
function DScriptGetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): AnsiString; stdcall; // @addr $662C50 @ida "void __stdcall $name(char **a_Result, int a_grhandle, int a_index);"
procedure DScriptSetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name: AnsiString); stdcall; // @addr $662C7C
procedure DScriptSetGroupCollidedStateNameByHandle(grhandle: Integer; const statename: AnsiString); stdcall; // @addr $662CA4
procedure DScriptSetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename: AnsiString); stdcall; // @addr $662D24
procedure DScriptSetGroupCollisionStateNamesByHandle(grhandle: Integer; const collidedstatename: AnsiString; const uncollidedstatename: AnsiString); stdcall; // @addr $662DA4
function DScriptGetGroupVarsCountByHandle(grhandle: Integer): Integer; stdcall; // @addr $662E00
procedure DScriptSetGroupVarsCountByHandle(grhandle: Integer; count: Integer); stdcall; // @addr $662E24
procedure DScriptSetGroupGameObjectsCurrentPointByHandle(grhandle: Integer; index: Integer); stdcall; // @addr $662E48
procedure DScriptSetGroupGameObjectsExecuteStateByHandle(grhandle: Integer; const statename: AnsiString); stdcall; // @addr $662E98
procedure DScriptSetGroupGameObjectsExecuteStateByCollideTagByHandle(grhandle: Integer; atag: Integer; const statename: AnsiString); stdcall; // @addr $662F74
procedure DScriptSetGroupGameObjectsDelayExecuteStateByHandle(grhandle: Integer; const statename: AnsiString; aoffset, anoise, ainc: Single); stdcall; // @addr $66305C
procedure DScriptSetGroupGameObjectsTrackPointClearByHandle(grhandle: Integer); stdcall; // @addr $663368
procedure DScriptSetGroupGameObjectsSwitchToStateByHandle(grhandle: Integer; const statename: AnsiString); stdcall; // @addr $6633B0
procedure DScriptSetGroupGameObjectsIntValueByHandle(grhandle: Integer; const key: AnsiString; value: Integer); stdcall; // @addr $663430
procedure DScriptSetGroupGameObjectsFloatValueByHandle(grhandle: Integer; const key: AnsiString; value: Single); stdcall; // @addr $663480
procedure DScriptSetGroupGameObjectsBoolValueByHandle(grhandle: Integer; const key: AnsiString; value: Boolean); stdcall; // @addr $6634D0
procedure DScriptSetGroupGameObjectsValueByHandle(grhandle: Integer; const key: AnsiString; const value: AnsiString); stdcall; // @addr $663520
procedure DScriptSetGroupGameObjectsIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer); stdcall; // @addr $663570
procedure DScriptSetGroupGameObjectsFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Single); stdcall; // @addr $6635C0
procedure DScriptSetGroupGameObjectsValueIndByHandle(grhandle: Integer; index: Integer; const value: AnsiString); stdcall; // @addr $663610
procedure DScriptSetGroupGameObjectsBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean); stdcall; // @addr $663660
procedure DScriptSetGroupGameObjectsExecuteStateResetTrackPointByHandle(grhandle: Integer; const statename: AnsiString); stdcall; // @addr $6636B0
function DScriptGetGroupNameByHandle(grhandle: Integer): AnsiString; stdcall; // @addr $663724 @ida "void __stdcall $name(char **a_Result, int a_grhandle);"
function DScriptGetGroupStringTagByHandle(grhandle: Integer): AnsiString; stdcall; // @addr $663758 @ida "void __stdcall $name(char **a_Result, int a_grhandle);"
procedure DScriptSetGroupStringTagByHandle(grhandle: Integer; const tag: AnsiString); stdcall; // @addr $663790
procedure DScriptSetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer); stdcall; // @addr $6637BC
procedure DScriptGetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol: Integer); stdcall; // @addr $6637E4
procedure DScriptSetGroupNameByHandle(grhandle: Integer; const name: AnsiString); stdcall; // @addr $663814
function DScriptGetGroupIndexByHandle(grhandle: Integer): Integer; stdcall; // @addr $66383C
function DScriptGetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Single; y: Single; width: Single; height: Single): Integer; stdcall; // @addr $663860
function DScriptGetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Single; y: Single; width: Single; height: Single): Integer; stdcall; // @addr $663934
procedure DScriptSetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection: Boolean); stdcall; // @addr $663A14
function DScriptGroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Single; stdcall; // @addr $663A64
function DScriptGroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Single; stdcall; // @addr $663A94
function DScriptGroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Single; stdcall; // @addr $663AC4
procedure DScriptGroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Single; time: Single; var posx: Single; var posz: Single); stdcall; // @addr $663B0C
procedure DScriptGroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Single; time: Single; var posx: Single; var posz: Single); stdcall; // @addr $663B94
procedure DScriptGroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Single); stdcall; // @addr $663C10
function DScriptGetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer; stdcall; // @addr $663C30
function DScriptGetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer; stdcall; // @addr $663C54
function DScriptGetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Single; stdcall; // @addr $663C84
function DScriptGetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall; // @addr $663CB4
function DScriptGetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall; // @addr $663CE4
procedure DScriptGroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Single); stdcall; // @addr $663D14
function DScriptGetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer; stdcall; // @addr $663D34
function DScriptGetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer; stdcall; // @addr $663D58
function DScriptGetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer): Single; stdcall; // @addr $663D88
function DScriptGetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall; // @addr $663DB8
function DScriptGetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall; // @addr $663DE8
procedure DScriptSetGroupVisibleByHandle(grhandle: Integer; visible: Boolean); stdcall; // @addr $663E18
function DScriptGetGroupVisibleByHandle(grhandle: Integer): Boolean; stdcall; // @addr $663E38
function DScriptGetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean; stdcall; // @addr $663E5C
function DScriptGetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer): Single; stdcall; // @addr $663E98
function DScriptGetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer; stdcall; // @addr $663EE0
function DScriptGetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer; stdcall; // @addr $663F28
function DScriptGetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; aFOV: Single): Integer; stdcall; // @addr $663F70
function DScriptGetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer; stdcall; // @addr $6640F4
function DScriptGetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer; stdcall; // @addr $663FBC
function DScriptGetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer; stdcall; // @addr $664004
function DScriptGetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; afov: Single): Integer; stdcall; // @addr $66404C
function DScriptGetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz: Single): Integer; stdcall; // @addr $664098
function DScriptGetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Single; stdcall; // @addr $664118
function DScriptGetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer; stdcall; // @addr $664148
function DScriptGetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer; stdcall; // @addr $664174
function DScriptGetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Single; stdcall; // @addr $664198
function DScriptGetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer; stdcall; // @addr $6641C8
function DScriptGetGroupGridChangedByHandle(grhandle: Integer): Boolean; stdcall; // @addr $6641F4
procedure DScriptGroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall; // @addr $664218
procedure DScriptGroupGetCenterLastRowByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall; // @addr $664264
procedure DScriptGroupGetCenterFirstColByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall; // @addr $6642B0
procedure DScriptGroupGetCenterLastColByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall; // @addr $6642FC
function DScriptGetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer): Boolean; stdcall; // @addr $664348
function DScriptGetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Integer; stdcall; // @addr $664384
function DScriptGetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Integer; stdcall; // @addr $6643AC
function DScriptGetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Integer; stdcall; // @addr $6643D4
function DScriptGetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Integer; stdcall; // @addr $6643FC
function DScriptGetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Single): Integer; stdcall; // @addr $664424
function DScriptGetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Single): Integer; stdcall; // @addr $66444C
function DScriptGetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Single): Boolean; stdcall; // @addr $664474
function DScriptGetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Single): Boolean; stdcall; // @addr $664498
function DScriptGetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Boolean; stdcall; // @addr $6644BC
function DScriptGetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Boolean; stdcall; // @addr $6644E4
function DScriptGetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Single): Integer; stdcall; // @addr $66450C
procedure DScriptSetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean); stdcall; // @addr $664534
procedure DScriptSetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean); stdcall; // @addr $664580
procedure DScriptSetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean); stdcall; // @addr $6645CC
procedure DScriptSetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean); stdcall; // @addr $664618
procedure DScriptGetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean); stdcall; // @addr $664664
procedure DScriptGetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v: Boolean); stdcall; // @addr $6646A8
function DScriptGetGroupMaxHoleHorizontal(grhandle: Integer): Integer; stdcall; // @addr $6646EC
function DScriptGetGroupMaxHoleVertical(grhandle: Integer): Integer; stdcall; // @addr $664710
function DScriptGetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer; stdcall; // @addr $664734
function DScriptGetGroupMaxUnbalanceVertical(grhandle: Integer): Integer; stdcall; // @addr $664758
procedure DScriptGetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer; maxevadedist: Single; var x: Single; var z: Single); stdcall; // @addr $66477C
function DScriptGetGroupAdditingModeByHandle(grhandle: Integer): Boolean; stdcall; // @addr $6647E0
procedure DScriptSetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean); stdcall; // @addr $664804
function DScriptGetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Single): Integer; stdcall; // @addr $664828
procedure DScriptGetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Single; var x: Single; var z: Single); stdcall; // @addr $664850
procedure DScriptGetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Single; var x: Single; var z: Single); stdcall; // @addr $6648A8
function DScriptGetGroupCCDirToPosByHandle(grhandle: Integer): Boolean; stdcall; // @addr $664900
procedure DScriptSetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean); stdcall; // @addr $664924
function DScriptGetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer; stdcall; // @addr $664948
function DScriptGetGroupPositionChangedByHandle(grhandle: Integer): Boolean; stdcall; // @addr $66496C
procedure DScriptGetGroupCenterDirectionByHandle(grhandle: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $664990
procedure DScriptSetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer); stdcall; // @addr $6649D8
function DScriptGetGroupTagControlByHandle(grhandle: Integer): Integer; stdcall; // @addr $6649F8
function DScriptGetGroupArmyIndexByHandle(grhandle: Integer): Integer; stdcall; // @addr $664A18
procedure DScriptSetGroupCancelCollectingByHandle(grhandle: Integer); stdcall; // @addr $664A3C
procedure DScriptSetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const state: AnsiString); stdcall; // @addr $664A5C
procedure DScriptSetGroupStretchBrushMatName(grhandle: Integer; const matname: AnsiString); stdcall; // @addr $664A88
function DScriptGetGroupStretchBrushMatName(grhandle: Integer): AnsiString; stdcall; // @addr $664AF4 @ida "void __stdcall $name(char **a_Result, int a_grhandle);"
function DScriptGetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer; offset: Single; priority: Integer): Boolean; stdcall; // @addr $664B6C
function DScriptGetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority: Integer): Boolean; stdcall; // @addr $664BAC
procedure DScriptSetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer); stdcall; // @addr $664BEC
function DScriptGetGroupFlagmanHandleByHandle(grhandle: Integer): Integer; stdcall; // @addr $664C20
procedure DScriptGetGroupsListInArea(x: Single; y: Single; width: Single; height: Single); stdcall; // @addr $664C44
function DScriptGetGroupsListCount: Integer; stdcall; // @addr $664CC8
function DScriptGetGroupsListGroupHandleByIndex(aindex: Integer): Integer; stdcall; // @addr $664CD4
function DScriptGetGroupIntersectionKoefByHandle(grhandle: Integer): Single; stdcall; // @addr $664D0C
procedure DScriptSetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Single); stdcall; // @addr $664D3C
procedure DScriptGroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: AnsiString); stdcall; // @addr $664D60
procedure DScriptSetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean); stdcall; // @addr $664EA0
procedure DScriptSetGroupExtPointsMinDist(grhandle: Integer; avalue: Single); stdcall; // @addr $664EC4
procedure DScriptSetGroupExtPointsMaxDist(grhandle: Integer; avalue: Single); stdcall; // @addr $664EE8
procedure DScriptSetGroupExtPointsAngle(grhandle: Integer; avalue: Single); stdcall; // @addr $664F0C
function DScriptGetGroupExtPointsBuild(grhandle: Integer): Boolean; stdcall; // @addr $664F30
function DScriptGetGroupExtPointsMinDist(grhandle: Integer): Single; stdcall; // @addr $664F54
function DScriptGetGroupExtPointsMaxDist(grhandle: Integer): Single; stdcall; // @addr $664F84
function DScriptGetGroupExtPointsAngle(grhandle: Integer): Single; stdcall; // @addr $664FB4
function DScriptGetGroupStretchBrushTrackMode(grhandle: Integer): Boolean; stdcall; // @addr $664FE4
procedure DScriptGroupAddTrackPosition(grhandle: Integer); stdcall; // @addr $665008
procedure DScriptGroupClearTrackPosition(grhandle: Integer); stdcall; // @addr $665028
function DScriptGroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az: Single): Boolean; stdcall; // @addr $665048
function DScriptGroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle: Single): Boolean; stdcall; // @addr $6650B0
function DScriptGroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols: Integer): Boolean; stdcall; // @addr $6650E8
function DScriptGroupGetTrackPositionCount(grhandle: Integer): Integer; stdcall; // @addr $665120
procedure DScriptGroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer); stdcall; // @addr $665144
function DScriptGetGroupIsTrackMode(grhandle: Integer): Boolean; stdcall; // @addr $665164
procedure DScriptGetGroupTrackTargetProp(grhandle: Integer; var ax, az: Single; var aangle: Single; var acols: Integer); stdcall; // @addr $665190
procedure DScriptGetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Single; var x, y, z: Single); stdcall; // @addr $665260
procedure DScriptGroupRebuildCmds(grhandle: Integer); stdcall; // @addr $6652C0
function DScriptGetGroupActionsCount(grhandle: Integer): Integer; stdcall; // @addr $6652E0
procedure DScriptGroupActionRemoveByIndex(grhandle: Integer; aaction: Integer); stdcall; // @addr $665304
procedure DScriptGroupActionsClear(grhandle: Integer); stdcall; // @addr $665324
function DScriptGetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): AnsiString; stdcall; // @addr $665344 @ida "void __stdcall $name(char **a_Result, int a_grhandle, int a_aaction, char * a_aname);"
function DScriptGetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): Integer; stdcall; // @addr $665390
function DScriptGetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): Boolean; stdcall; // @addr $6653EC
function DScriptGetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): Single; stdcall; // @addr $665448
procedure DScriptSetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString; avalue: AnsiString); stdcall; // @addr $6654B0
procedure DScriptSetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString; avalue: Integer); stdcall; // @addr $665514
procedure DScriptSetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString; avalue: Boolean); stdcall; // @addr $66556C
procedure DScriptSetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString; avalue: Single); stdcall; // @addr $6655C4
function DScriptGetGroupEndPointsCount(grhandle: Integer): Integer; stdcall; // @addr $665620
procedure DScriptSetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean); stdcall; // @addr $6656A0
function DScriptGetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean; stdcall; // @addr $6656C4
function DScriptGetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Single): Boolean; stdcall; // @addr $665730
procedure DScriptCalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Single); stdcall; // @addr $6657A0
procedure DScriptSetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer); stdcall; // @addr $6656E8
function DScriptGetGroupCollectingIndexByHandle(grhandle: Integer): Integer; stdcall; // @addr $665708
procedure DScriptGroupResetLastTimeFastCalcCentralPosition(grhandle: Integer); stdcall; // @addr $6658A0
procedure DScriptGroupCalcCentralDirectionByHandle(grhandle: Integer); stdcall; // @addr $6658C0
procedure DScriptGroupCalcCentralPositionAndDirection(grhandle: Integer); stdcall; // @addr $6658E0
function DScriptGetGroupControlModeIntByHandle(grhandle: Integer): Integer; stdcall; // @addr $665900
function DScriptGetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer; stdcall; // @addr $665A54
function DScriptGetGroupDelayExecuteStateNameByHandle(grhandle: Integer): AnsiString; stdcall; // @addr $665A78 @ida "void __stdcall $name(char **a_Result, int a_grhandle);"
procedure DScriptGroupDelayExecuteStateByHandle(grhandle: Integer; const state: AnsiString; ftime: Single); stdcall; // @addr $665ABC
procedure DScriptGroupCancelDelayExecuteStateByHandle(grhandle: Integer); stdcall; // @addr $665B58
procedure DScriptDoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: AnsiString); stdcall; // @addr $66592C
procedure DScriptGroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean); stdcall; // @addr $665B78
function DScriptGroupGetStaticGridByHandle(grhandle: Integer): Boolean; stdcall; // @addr $665B9C
procedure DScriptGroupWidthReflectByHandle(grhandle: Integer); stdcall; // @addr $665BC0
procedure DScriptGroupHeightReflectByHandle(grhandle: Integer); stdcall; // @addr $665BE0
function DScriptGetGroupIDByHandle(grhandle: Integer): Integer; stdcall; // @addr $665C00
procedure DScriptGroupGameObjectsGridInitialize(grhandle: Integer; rows, cols: Integer); stdcall; // @addr $665C20
procedure DScriptSetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean); stdcall; // @addr $665C48
function DScriptGetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean; stdcall; // @addr $665C6C

implementation

uses XMisc, XTypes, OSWUtils, OSWSerializer, XMath, XSpacePartition, XCollisionMask, XTrackPoint, XDScriptMisc, XProperty, XMap, XProject, XTrackNode, XWorld, XRenderer, XStretchBrush, XMaterialLibraryInterface{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

function GroupObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{ @routine $65791C RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function GetGroupEnabledByHandle(grhandle: Integer): Boolean', @DScriptGetGroupEnabledByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean)', @DScriptSetGroupEnabledByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCurrentStateByHandle(grhandle: Integer): String', @DScriptGetGroupCurrentStateByHandle);
  ScriptUnit.CreateFunction('procedure GroupSwitchToByHandle(grhandle: Integer; const state: String)', @DScriptGroupSwitchToByHandle);
  ScriptUnit.CreateFunction(' function CreateGroup(const playername: String; const groupname: String): Integer', @DScriptCreateGroup);
  ScriptUnit.CreateFunction(' function CreateGroupByPlHandle(const playerhandle: Integer; const groupname: String): Integer', @DScriptCreateGroupByPlHandle);
  ScriptUnit.CreateFunction('procedure GroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer)', @DScriptGroupAddGameObjectByHandle);
  ScriptUnit.CreateFunction('procedure GroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer)', @DScriptGroupRemoveGameObjectByHandle);
  ScriptUnit.CreateFunction('procedure GroupClearGameObjectsByHandle(grhandle: Integer)', @DScriptGroupClearGameObjectsByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer', @DScriptGetGroupCountGameObjectsByHandle);
  ScriptUnit.CreateFunction(' function GetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex: Integer): Integer', @DScriptGetGroupGOHandleByGOIndexByHandle);
  ScriptUnit.CreateFunction('procedure RemoveGroupByHandle(grhandle: Integer)', @DScriptRemoveGroupByHandle);
  ScriptUnit.CreateFunction(' function CountGroup(const playername: String): Integer', @DScriptCountGroup);
  ScriptUnit.CreateFunction(' function CountGroupByHandle(playerhandle: Integer): Integer', @DScriptCountGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNameByIndex(const playername: String; groupindex: Integer): String', @DScriptGetGroupNameByIndex);
  ScriptUnit.CreateFunction(' function GetGRHandleByIndex(const playername: String; groupindex: Integer): Integer', @DScriptGetGRHandleByIndex);
  ScriptUnit.CreateFunction(' function GetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex: Integer): Integer', @DScriptGetGRHandleByPlayerHandleByIndex);
  ScriptUnit.CreateFunction('procedure GroupSetMovementModeByHandle(grhandle: Integer; const movementmode: String)', @DScriptGroupSetMovementModeByHandle);
  ScriptUnit.CreateFunction(' function GroupGetMinXByHandle(grhandle: Integer): Float', @DScriptGroupGetMinXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetMinYByHandle(grhandle: Integer): Float', @DScriptGroupGetMinYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetOffsetXByHandle(grhandle: Integer): Float', @DScriptGroupGetOffsetXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetOffsetYByHandle(grhandle: Integer): Float', @DScriptGroupGetOffsetYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetMovementModeByHandle(grhandle: Integer): String', @DScriptGroupGetMovementModeByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCurrentPlayerName(): String', @DScriptGetGroupCurrentPlayerName);
  ScriptUnit.CreateFunction(' function GetGroupCurrentGroupName(): String', @DScriptGetGroupCurrentGroupName);
  ScriptUnit.CreateFunction(' function GetGroupCurrentGRHandle(): Integer', @DScriptGetGroupCurrentGRHandle);
  ScriptUnit.CreateFunction(' function GetGroupStateTargetPositionXByHandle(grhandle: Integer): Float', @DScriptGetGroupStateTargetPositionXByHandle);
  ScriptUnit.CreateFunction(' function GetGroupStateTargetPositionYByHandle(grhandle: Integer): Float', @DScriptGetGroupStateTargetPositionYByHandle);
  ScriptUnit.CreateFunction(' function GetGroupStateTargetPositionZByHandle(grhandle: Integer): Float', @DScriptGetGroupStateTargetPositionZByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupValueByHandle(grhandle: Integer; const key: String; const value: String)', @DScriptSetGroupValueByHandle);
  ScriptUnit.CreateFunction(' function GetGroupValueByHandle(grhandle: Integer; const key: String): String', @DScriptGetGroupValueByHandle);
  ScriptUnit.CreateFunction(' function GetGroupGameObjectExistsByHandle(grhandle: Integer; const basename: String): Boolean', @DScriptGetGroupGameObjectExistsByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer): Integer', @DScriptGetGroupNearestGameObjectByHandle);
  ScriptUnit.CreateFunction('procedure GroupExecuteStateByHandle(grhandle: Integer; const state: String)', @DScriptGroupExecuteStateByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean)', @DScriptGroupSetDesignTimeByHandle);
  ScriptUnit.CreateFunction(' function GroupGetDesignTimeByHandle(grhandle: Integer): Boolean', @DScriptGroupGetDesignTimeByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptGroupSetPositionByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptGroupSetPositionTrackNodesByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptGroupSetDirectionByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetDirectPosAndDirByHandle(grhandle: Integer; x, y, z, dirx, diry, dirz: Float)', @DScriptGroupSetDirectPosAndDirByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetObjectsDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptGroupSetObjectsDirectionByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetMinXByHandle(grhandle: Integer; minx: Float)', @DScriptGroupSetMinXByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetMinYByHandle(grhandle: Integer; miny: Float)', @DScriptGroupSetMinYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetCentralPositionXByHandle(grhandle: Integer): Float', @DScriptGroupGetCentralPositionXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetCentralPositionYByHandle(grhandle: Integer): Float', @DScriptGroupGetCentralPositionYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetCentralPositionZByHandle(grhandle: Integer): Float', @DScriptGroupGetCentralPositionZByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean)', @DScriptGroupSetRandomOffsetByHandle);
  ScriptUnit.CreateFunction(' function GroupGetRandomOffsetByHandle(grhandle: Integer): Boolean', @DScriptGroupGetRandomOffsetByHandle);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridSetColumnsByHandle(grhandle: Integer; columns: Integer)', @DScriptGroupGameObjectsGridSetColumnsByHandle);
  ScriptUnit.CreateFunction(' function GroupGameObjectsGridGetColumnsByHandle(grhandle: Integer): Integer', @DScriptGroupGameObjectsGridGetColumnsByHandle);
  ScriptUnit.CreateFunction(' function GroupGameObjectsGridGetRowsByHandle(grhandle: Integer): Integer', @DScriptGroupGameObjectsGridGetRowsByHandle);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer; const gridformat: String)', @DScriptGroupGameObjectsGridSetGridFormatByHandle);
  ScriptUnit.CreateFunction(' function GroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): String', @DScriptGroupGameObjectsGridGetGridFormatByHandle);
  ScriptUnit.CreateFunction('procedure GroupApplyByHandle(grhandle: Integer)', @DScriptGroupApplyByHandle);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridRebuildByHandle(grhandle: Integer)', @DScriptGroupGameObjectsGridRebuildByHandle);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridRebuildExtByHandle(grhandle: Integer; x, y, dirx, diry: Float)', @DScriptGroupGameObjectsGridRebuildExtByHandle);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridRebuildExtDefaultByHandle(grhandle: Integer)', @DScriptGroupGameObjectsGridRebuildExtDefaultByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetOffsetXByHandle(grhandle: Integer; offsetx: Float)', @DScriptGroupSetOffsetXByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetOffsetyByHandle(grhandle: Integer; offsety: Float)', @DScriptGroupSetOffsetyByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetAngleByHandle(grhandle: Integer; angle: Float)', @DScriptGroupSetAngleByHandle);
  ScriptUnit.CreateFunction(' function GroupGetAngleByHandle(grhandle: Integer): Float', @DScriptGroupGetAngleByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean)', @DScriptGroupSetNearestPointByHandle);
  ScriptUnit.CreateFunction(' function GroupGetNearestPointByHandle(grhandle: Integer): Boolean', @DScriptGroupGetNearestPointByHandle);
  ScriptUnit.CreateFunction(' function GroupGetDirectionXByHandle(grhandle: Integer): Float', @DScriptGroupGetDirectionXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetDirectionYByHandle(grhandle: Integer): Float', @DScriptGroupGetDirectionYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetDirectionZByHandle(grhandle: Integer): Float', @DScriptGroupGetDirectionZByHandle);
  ScriptUnit.CreateFunction(' function GroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean', @DScriptGroupGetPermitWidthReflectionByHandle);
  ScriptUnit.CreateFunction(' function GroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean', @DScriptGroupGetPermitHeightReflectionByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetPermitWidthReflectionByHandle(grhandle: Integer; permitwidthreflection: Boolean)', @DScriptGroupSetPermitWidthReflectionByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetPermitHeightReflectionByHandle(grhandle: Integer; permitheightreflection: Boolean)', @DScriptGroupSetPermitHeightReflectionByHandle);
  ScriptUnit.CreateFunction(' function GroupGetFindPathByHandle(grhandle: Integer): Boolean', @DScriptGroupGetFindPathByHandle);
  ScriptUnit.CreateFunction(' function GroupGetDirectPathByHandle(grhandle: Integer): Boolean', @DScriptGroupGetDirectPathByHandle);
  ScriptUnit.CreateFunction(' function GroupGetDirectPathColPointCancel(grhandle: Integer): Boolean', @DScriptGroupGetDirectPathColPointCancel);
  ScriptUnit.CreateFunction('procedure GroupSetDirectPathColPointCancel(grhandle: Integer; directpathcolpointcancel: Boolean)', @DScriptGroupSetDirectPathColPointCancel);
  ScriptUnit.CreateFunction(' function GroupGetTopLeftCoordXByHandle(grhandle: Integer): Float', @DScriptGroupGetTopLeftCoordXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetTopLeftCoordYByHandle(grhandle: Integer): Float', @DScriptGroupGetTopLeftCoordYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetTopLeftCoordZByHandle(grhandle: Integer): Float', @DScriptGroupGetTopLeftCoordZByHandle);
  ScriptUnit.CreateFunction(' function GroupGetTopRightCoordXByHandle(grhandle: Integer): Float', @DScriptGroupGetTopRightCoordXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetTopRightCoordYByHandle(grhandle: Integer): Float', @DScriptGroupGetTopRightCoordYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetTopRightCoordZByHandle(grhandle: Integer): Float', @DScriptGroupGetTopRightCoordZByHandle);
  ScriptUnit.CreateFunction(' function GroupGetBottomLeftCoordXByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomLeftCoordXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetBottomLeftCoordYByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomLeftCoordYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetBottomLeftCoordZByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomLeftCoordZByHandle);
  ScriptUnit.CreateFunction(' function GroupGetBottomRightCoordXByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomRightCoordXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetBottomRightCoordYByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomRightCoordYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetBottomRightCoordZByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomRightCoordZByHandle);
  ScriptUnit.CreateFunction(' function GroupGetRadiusByHandle(grhandle: Integer): Float', @DScriptGroupGetRadiusByHandle);
  ScriptUnit.CreateFunction(' function GroupGetPositionXByHandle(grhandle: Integer): Float', @DScriptGroupGetPositionXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetPositionYByHandle(grhandle: Integer): Float', @DScriptGroupGetPositionYByHandle);
  ScriptUnit.CreateFunction(' function GroupGetPositionZByHandle(grhandle: Integer): Float', @DScriptGroupGetPositionZByHandle);
  ScriptUnit.CreateFunction('procedure GroupCalcCentralPositionByHandle(grhandle: Integer)', @DScriptGroupCalcCentralPositionByHandle);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer; needdefragmentation: Boolean)', @DScriptGroupGameObjectsGridSetNeedDefragmantationByHandle);
  ScriptUnit.CreateFunction(' function GroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer): Boolean', @DScriptGroupGameObjectsGridGetNeedDefragmantationByHandle);
  ScriptUnit.CreateFunction(' function GroupGetAbsoluteHeightByHandle(grhandle: Integer): Float', @DScriptGroupGetAbsoluteHeightByHandle);
  ScriptUnit.CreateFunction(' function GroupGetAbsoluteWidthByHandle(grhandle: Integer): Float', @DScriptGroupGetAbsoluteWidthByHandle);
  ScriptUnit.CreateFunction(' function GroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Float', @DScriptGroupGetDistanceByHandle);
  ScriptUnit.CreateFunction('procedure GroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer)', @DScriptGroupTurnToGroupByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetPickedByHandle(grhandle: Integer; picked: Boolean)', @DScriptGroupSetPickedByHandle);
  ScriptUnit.CreateFunction(' function GroupGetPickedByHandle(grhandle: Integer): Boolean', @DScriptGroupGetPickedByHandle);
  ScriptUnit.CreateFunction(' function GetGroupGameObjectsGridIsGameObjectInRowByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean', @DScriptGetGroupGameObjectsGridIsGameObjectInRowByHandle);
  ScriptUnit.CreateFunction(' function GetGroupGameObjectsGridIsGameObjectInColByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean', @DScriptGetGroupGameObjectsGridIsGameObjectInColByHandle);
  ScriptUnit.CreateFunction(' function GetGroupGameObjectHandleByGridColRow(grhandle: Integer; col: Integer; row: Integer): Integer', @DScriptGetGroupGameObjectHandleByGridColRow);
  ScriptUnit.CreateFunction(' function GetGroupGameObjectHandleByGridColRowNearest(grhandle: Integer; col: Integer; row: Integer; colnearest: Boolean; rownearest: Boolean): Integer', @DScriptGetGroupGameObjectHandleByGridColRowNearest);
  ScriptUnit.CreateFunction('procedure GroupApplyExtByHandle(grhandle: Integer)', @DScriptGroupApplyExtByHandle);
  ScriptUnit.CreateFunction(' function GroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer): Boolean', @DScriptGroupGameObjectsGridGetIsDefragmentationNeededByHandle);
  ScriptUnit.CreateFunction(' function GroupGetCenterFirstRowXByHandle(grhandle: Integer): Float', @DScriptGroupGetCenterFirstRowXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetCenterFirstRowZByHandle(grhandle: Integer): Float', @DScriptGroupGetCenterFirstRowZByHandle);
  ScriptUnit.CreateFunction(' function GroupGetCenterLastRowXByHandle(grhandle: Integer): Float', @DScriptGroupGetCenterLastRowXByHandle);
  ScriptUnit.CreateFunction(' function GroupGetCenterLastRowZByHandle(grhandle: Integer): Float', @DScriptGroupGetCenterLastRowZByHandle);
  ScriptUnit.CreateFunction('procedure GroupFastCalcCentralPositionByHandle(grhandle: Integer)', @DScriptGroupFastCalcCentralPositionByHandle);
  ScriptUnit.CreateFunction(' function GroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean', @DScriptGroupGetIsEnemyByHandle);
  ScriptUnit.CreateFunction(' function GetGroupIntValueByHandle(grhandle: Integer; const key: String): Integer', @DScriptGetGroupIntValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupIntValueByHandle(grhandle: Integer; const key: String; value: Integer)', @DScriptSetGroupIntValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupStateTargetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptSetGroupStateTargetPositionByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFloatValueByHandle(grhandle: Integer; const key: String): Float', @DScriptGetGroupFloatValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupFloatValueByHandle(grhandle: Integer; const key: String; value: Float)', @DScriptSetGroupFloatValueByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer', @DScriptGetGroupCountNearestObjectsByHandle);
  ScriptUnit.CreateFunction('procedure GroupClearNearestObjectsByHandle(grhandle: Integer)', @DScriptGroupClearNearestObjectsByHandle);
  ScriptUnit.CreateFunction('procedure GroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float)', @DScriptGroupGetNearestObjectsInAreaByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupNearestObjectsByHandle);
  ScriptUnit.CreateFunction('procedure GroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Float)', @DScriptGroupSetDirectionViaAngleByHandle);
  ScriptUnit.CreateFunction(' function GetAngleViaDirectionByHandle(grhandle: Integer): Float', @DScriptGetAngleViaDirectionByHandle);
  ScriptUnit.CreateFunction(' function GetInvertAngleViaDirectionByHandle(grhandle: Integer): Float', @DScriptGetInvertAngleViaDirectionByHandle);
  ScriptUnit.CreateFunction(' function GroupGameObjectsGridGetCountNullCellsHandle(grhandle: Integer): Integer', @DScriptGroupGameObjectsGridGetCountNullCellsHandle);
  ScriptUnit.CreateFunction(' function GroupGameObjectsGridGetGameObjectHandlePosition(gohandle: Integer; var col: Integer; var row: Integer): Boolean', @DScriptGroupGameObjectsGridGetGameObjectHandlePosition);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridSetGameObjectHandlePosition(gohandle: Integer; const col: Integer; const row: Integer)', @DScriptGroupGameObjectsGridSetGameObjectHandlePosition);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridDefragmantationByHandle(grhandle: Integer)', @DScriptGroupGameObjectsGridDefragmantationByHandle);
  ScriptUnit.CreateFunction(' function GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer): Boolean', @DScriptGroupGameObjectsGridGetIsDefragmentationNeededHByHandle);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer)', @DScriptGroupGameObjectsGridDefragmantationHByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupMakeCollectingPointsByHandle(grhandle: integer; makecollectingpoints: boolean)', @DScriptSetGroupMakeCollectingPointsByHandle);
  ScriptUnit.CreateFunction(' function GetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean', @DScriptGetGroupMakeCollectingPointsByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupCollectingPointsMinAngleByHandle(grhandle: integer; aminangle: Float)', @DScriptSetGroupCollectingPointsMinAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Float', @DScriptGetGroupCollectingPointsMinAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupSmoothPointsStartByHandle(grhandle: integer; smoothpointsstart: boolean)', @DScriptSetGroupSmoothPointsStartByHandle);
  ScriptUnit.CreateFunction(' function GetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean', @DScriptGetGroupSmoothPointsStartByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupSmoothPointsEndByHandle(grhandle: integer; smoothpointsend: boolean)', @DScriptSetGroupSmoothPointsEndByHandle);
  ScriptUnit.CreateFunction(' function GetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean', @DScriptGetGroupSmoothPointsEndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupUseArrowAngleByHandle(grhandle: integer; usearrowangle: boolean)', @DScriptSetGroupUseArrowAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean', @DScriptGetGroupUseArrowAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupStretchFactorByHandle(grhandle: integer; stretchfactor: Float)', @DScriptSetGroupStretchFactorByHandle);
  ScriptUnit.CreateFunction(' function GetGroupStretchFactorByHandle(grhandle: Integer): Float', @DScriptGetGroupStretchFactorByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupCollisionPriorityByHandle(grhandle: integer; collisionpriority: Integer)', @DScriptSetGroupCollisionPriorityByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCollisionPriorityByHandle(grhandle: Integer): Integer', @DScriptGetGroupCollisionPriorityByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupTestPriorityOptionByHandle(grhandle: integer; tpo: String)', @DScriptSetGroupTestPriorityOptionByHandle);
  ScriptUnit.CreateFunction(' function GetGroupTestPriorityOptionByHandle(grhandle: Integer): String', @DScriptGetGroupTestPriorityOptionByHandle);
  ScriptUnit.CreateFunction(' function GetGroupUncollidedPositionByHandle(grhandle: Integer; x: Float; y: Float; rad: Integer; var resx: Float; var resy: Float): Boolean', @DScriptGetGroupUncollidedPositionByHandle);
  ScriptUnit.CreateFunction(' function GetGroupSTOHandleByHandle(grhandle: Integer): Integer', @DScriptGetGroupSTOHandleByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer)', @DScriptSetGroupSTOHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupSTOTypeByHandle(grhandle: Integer): Integer', @DScriptGetGroupSTOTypeByHandle);
  ScriptUnit.CreateFunction(' function GetGroupSTArrowAngleByHandle(grhandle: Integer): Float', @DScriptGetGroupSTArrowAngleByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Float)', @DScriptSetGroupSTArrowAngleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupStateCollectingCounterByHandle(grhandle: integer): Integer', @DScriptGetGroupStateCollectingCounterByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupPriorityByHandle(priority: Integer; grhandle: Integer)', @DScriptSetGroupPriorityByHandle);
  ScriptUnit.CreateFunction(' function GetGroupPriorityByHandle(grhandle: Integer): Integer', @DScriptGetGroupPriorityByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupCircularByHandle(grhandle: integer; circular: Boolean)', @DScriptSetGroupCircularByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCircularByHandle(grhandle: integer): Boolean', @DScriptGetGroupCircularByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCircularBuildedByHandle(grhandle: integer): Boolean', @DScriptGetGroupCircularBuildedByHandle);
  ScriptUnit.CreateFunction(' function GetGroupBaseReflectedByHandle(grhandle: integer): Boolean', @DScriptGetGroupBaseReflectedByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFinalReflectedByHandle(grhandle: integer): Boolean', @DScriptGetGroupFinalReflectedByHandle);
  ScriptUnit.CreateFunction(' function GetGroupTagByHandle(grhandle: Integer): Integer', @DScriptGetGroupTagByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupTagByHandle(grhandle: Integer; tag: Integer)', @DScriptSetGroupTagByHandle);
  ScriptUnit.CreateFunction(' function GetGroupRelativeQuarterExtByHandle(grhandle1: integer; grhandle2: integer; fov: Float): integer', @DScriptGetGroupRelativeQuarterExtByHandle);
  ScriptUnit.CreateFunction(' function GetGroupRelativeQuarterPointExtByHandle(grhandle: integer; x: Float; y: Float; fov: Float): integer', @DScriptGetGroupRelativeQuarterPointExtByHandle);
  ScriptUnit.CreateFunction(' function GetGroupPlayerHandleByHandle(grhandle: integer): integer', @DScriptGetGroupPlayerHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupBoolValueByHandle(grhandle: Integer; const key: String): Boolean', @DScriptGetGroupBoolValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean)', @DScriptSetGroupBoolValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value: String)', @DScriptSetGroupValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGroupValueIndByHandle(grhandle: Integer; index: Integer): String', @DScriptGetGroupValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupIntValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer)', @DScriptSetGroupIntValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Float', @DScriptGetGroupFloatValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float)', @DScriptSetGroupFloatValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean', @DScriptGetGroupBoolValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean)', @DScriptSetGroupBoolValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): String', @DScriptGetGroupKeyNameIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name: String)', @DScriptSetGroupKeyNameIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupCollidedStateNameByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupCollidedStateNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupUncollidedStateNameByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupCollisionStateNamesByHandle(grhandle: Integer; const collidedstatename: String; const uncollidedstatename: String)', @DScriptSetGroupCollisionStateNamesByHandle);
  ScriptUnit.CreateFunction(' function GetGroupVarsCountByHandle(grhandle: Integer): Integer', @DScriptGetGroupVarsCountByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupVarsCountByHandle(grhandle: Integer; count: Integer)', @DScriptSetGroupVarsCountByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsCurrentPointByHandle(grhandle: Integer; index: Integer)', @DScriptSetGroupGameObjectsCurrentPointByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsExecuteStateByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupGameObjectsExecuteStateByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsExecuteStateByCollideTagByHandle(grhandle: Integer; atag: Integer; const statename: String)', @DScriptSetGroupGameObjectsExecuteStateByCollideTagByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsDelayExecuteStateByHandle(grhandle: Integer; const statename: String; aoffset, anoise, ainc: Float)', @DScriptSetGroupGameObjectsDelayExecuteStateByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsTrackPointClearByHandle(grhandle: Integer)', @DScriptSetGroupGameObjectsTrackPointClearByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsSwitchToStateByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupGameObjectsSwitchToStateByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsIntValueByHandle(grhandle: Integer; const key: String; value: Integer)', @DScriptSetGroupGameObjectsIntValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsFloatValueByHandle(grhandle: Integer; const key: String; value: Float)', @DScriptSetGroupGameObjectsFloatValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean)', @DScriptSetGroupGameObjectsBoolValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsValueByHandle(grhandle: Integer; const key: String; const value: String)', @DScriptSetGroupGameObjectsValueByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer)', @DScriptSetGroupGameObjectsIntValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float)', @DScriptSetGroupGameObjectsFloatValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsValueIndByHandle(grhandle: Integer; index: Integer; const value: String)', @DScriptSetGroupGameObjectsValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean)', @DScriptSetGroupGameObjectsBoolValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupGameObjectsExecuteStateResetTrackPointByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupGameObjectsExecuteStateResetTrackPointByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNameByHandle(grhandle: Integer): String', @DScriptGetGroupNameByHandle);
  ScriptUnit.CreateFunction(' function GetGroupStringTagByHandle(grhandle: Integer): String', @DScriptGetGroupStringTagByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupStringTagByHandle(grhandle: Integer; const tag: String)', @DScriptSetGroupStringTagByHandle);
  ScriptUnit.CreateFunction('procedure SetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer)', @DScriptSetMinMaxGridCols);
  ScriptUnit.CreateFunction('procedure GetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol: Integer)', @DScriptGetMinMaxGridCols);
  ScriptUnit.CreateFunction('procedure SetGroupNameByHandle(grhandle: Integer; const name: String)', @DScriptSetGroupNameByHandle);
  ScriptUnit.CreateFunction(' function GetGroupIndexByHandle(grhandle: Integer): Integer', @DScriptGetGroupIndexByHandle);
  ScriptUnit.CreateFunction(' function GetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer', @DScriptGetGroupEnemyGRHandleInAreaByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer', @DScriptGetGroupFriendGRHandleInAreaByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection: Boolean)', @DScriptSetGroupCollisionDetectionByHandle);
  ScriptUnit.CreateFunction(' function GroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Float', @DScriptGroupGetAngleViaCentralDirectionByHandle);
  ScriptUnit.CreateFunction(' function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Float', @DScriptGroupGetInvertAngleViaCentralDirectionByHandle);
  ScriptUnit.CreateFunction(' function GroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Float', @DScriptGroupGetAngleToGroup);
  ScriptUnit.CreateFunction('procedure GroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)', @DScriptGroupInvertTurnPositionToGroupByHandle);
  ScriptUnit.CreateFunction('procedure GroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)', @DScriptGroupTurnPositionToGroupByHandle);
  ScriptUnit.CreateFunction('procedure GroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Float)', @DScriptGroupCalcEnemyGroupDataByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupCountOfEnemyGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupEnemyGroupDataHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Float', @DScriptGetGroupEnemyGroupDataDistByHandle);
  ScriptUnit.CreateFunction(' function GetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupEnemyGroupDataMyRQByHandle);
  ScriptUnit.CreateFunction(' function GetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupEnemyGroupDataHisRQByHandle);
  ScriptUnit.CreateFunction('procedure GroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Float)', @DScriptGroupCalcFriendGroupDataByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupCountOfFriendGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupFriendGroupDataHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer): Float', @DScriptGetGroupFriendGroupDataDistByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupFriendGroupDataMyRQByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupFriendGroupDataHisRQByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupVisibleByHandle(grhandle: Integer; visible: Boolean)', @DScriptSetGroupVisibleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupVisibleByHandle(grhandle: Integer): Boolean', @DScriptGetGroupVisibleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean', @DScriptGetGroupDirectPathToGroup);
  ScriptUnit.CreateFunction(' function GetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer): Float', @DScriptGetGroupFastDistanceToGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer', @DScriptGetGroupFriendGroupBetweenGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer', @DScriptGetGroupFriendGroupBetweenGroupLineByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; aFOV: Float): Integer', @DScriptGetGroupFriendGroupBetweenGroupInMyFOVByHandle);
  ScriptUnit.CreateFunction(' function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupMinDistIndexToEnemyGroupByHandle);
  ScriptUnit.CreateFunction(' function GetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer', @DScriptGetEnemyGroupBetweenGroupByHandle);
  ScriptUnit.CreateFunction(' function GetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer', @DScriptGetEnemyGroupBetweenGroupLineByHandle);
  ScriptUnit.CreateFunction(' function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; afov: Float): Integer', @DScriptGetEnemyGroupBetweenGroupInMyFOVByHandle);
  ScriptUnit.CreateFunction(' function GetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz: Float): Integer', @DScriptGetGroupBetweenCoordsHandle);
  ScriptUnit.CreateFunction(' function GetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Float', @DScriptGetGroupMinDistToEnemyGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupMinDistHandleToEnemyGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupMinDistIndexToFriendGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Float', @DScriptGetGroupMinDistToFriendGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupMinDistHandleToFriendGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupGridChangedByHandle(grhandle: Integer): Boolean', @DScriptGetGroupGridChangedByHandle);
  ScriptUnit.CreateFunction('procedure GroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Float; var z: Float)', @DScriptGroupGetCenterFirstRowByHandle);
  ScriptUnit.CreateFunction('procedure GroupGetCenterLastRowByHandle(grhandle: Integer; var x: Float; var z: Float)', @DScriptGroupGetCenterLastRowByHandle);
  ScriptUnit.CreateFunction('procedure GroupGetCenterFirstColByHandle(grhandle: Integer; var x: Float; var z: Float)', @DScriptGroupGetCenterFirstColByHandle);
  ScriptUnit.CreateFunction('procedure GroupGetCenterLastColByHandle(grhandle: Integer; var x: Float; var z: Float)', @DScriptGroupGetCenterLastColByHandle);
  ScriptUnit.CreateFunction(' function GetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer): Boolean', @DScriptGetGroupInFrontOfGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer', @DScriptGetGroupFriendCountInQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer', @DScriptGetGroupEnemyCountInQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer', @DScriptGetGroupNearestFriendIndexInQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer', @DScriptGetGroupNearestEnemyIndexInQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Float): Integer', @DScriptGetGroupNearestFriendIndexInDistByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Float): Integer', @DScriptGetGroupNearestEnemyIndexInDistByHandle);
  ScriptUnit.CreateFunction(' function GetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Float): Boolean', @DScriptGetGroupExistFriendInDistByHandle);
  ScriptUnit.CreateFunction(' function GetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Float): Boolean', @DScriptGetGroupExistEnemyInDistByHandle);
  ScriptUnit.CreateFunction(' function GetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean', @DScriptGetGroupExistFriendInQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean', @DScriptGetGroupExistEnemyInQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Float): Integer', @DScriptGetGroupNearestEnemyIndexInFrontByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean)', @DScriptSetGroupHDefragHoleMode);
  ScriptUnit.CreateFunction('procedure SetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean)', @DScriptSetGroupVDefragHoleMode);
  ScriptUnit.CreateFunction('procedure SetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean)', @DScriptSetGroupHDefragBalanceMode);
  ScriptUnit.CreateFunction('procedure SetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean)', @DScriptSetGroupVDefragBalanceMode);
  ScriptUnit.CreateFunction('procedure GetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean)', @DScriptGetGroupDefragHoleModes);
  ScriptUnit.CreateFunction('procedure GetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v: Boolean)', @DScriptGetGroupDefragBalanceModes);
  ScriptUnit.CreateFunction(' function GetGroupMaxHoleHorizontal(grhandle: Integer): Integer', @DScriptGetGroupMaxHoleHorizontal);
  ScriptUnit.CreateFunction(' function GetGroupMaxHoleVertical(grhandle: Integer): Integer', @DScriptGetGroupMaxHoleVertical);
  ScriptUnit.CreateFunction(' function GetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer', @DScriptGetGroupMaxUnbalanceHorizontal);
  ScriptUnit.CreateFunction(' function GetGroupMaxUnbalanceVertical(grhandle: Integer): Integer', @DScriptGetGroupMaxUnbalanceVertical);
  ScriptUnit.CreateFunction('procedure GetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer; maxevadedist: Float; var x: Float; var z: Float)', @DScriptGetGroupEvadeFromGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupAdditingModeByHandle(grhandle: Integer): Boolean', @DScriptGetGroupAdditingModeByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean)', @DScriptSetGroupAdditingModeByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Float): Integer', @DScriptGetGroupNearestEnemyIndexInMyFrontByHandle);
  ScriptUnit.CreateFunction('procedure GetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)', @DScriptGetGroupComeToGroupByHandle);
  ScriptUnit.CreateFunction('procedure GetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)', @DScriptGetGroupComeToGroupNoTestByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCCDirToPosByHandle(grhandle: Integer): Boolean', @DScriptGetGroupCCDirToPosByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean)', @DScriptSetGroupCCDirToPosByHandle);
  ScriptUnit.CreateFunction(' function GetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer', @DScriptGetGroupMovementGameObjectsCountByHandle);
  ScriptUnit.CreateFunction(' function GetGroupPositionChangedByHandle(grhandle: Integer): Boolean', @DScriptGetGroupPositionChangedByHandle);
  ScriptUnit.CreateFunction('procedure GetGroupCenterDirectionByHandle(grhandle: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGroupCenterDirectionByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer)', @DScriptSetGroupTagControlByHandle);
  ScriptUnit.CreateFunction(' function GetGroupTagControlByHandle(grhandle: Integer): Integer', @DScriptGetGroupTagControlByHandle);
  ScriptUnit.CreateFunction(' function GetGroupArmyIndexByHandle(grhandle: Integer): Integer', @DScriptGetGroupArmyIndexByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupCancelCollectingByHandle(grhandle: Integer)', @DScriptSetGroupCancelCollectingByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const state: String)', @DScriptSetGroupOnStateCollectingPointReachedByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupStretchBrushMatName(grhandle: Integer; const matname: String)', @DScriptSetGroupStretchBrushMatName);
  ScriptUnit.CreateFunction(' function GetGroupStretchBrushMatName(grhandle: Integer): String', @DScriptGetGroupStretchBrushMatName);
  ScriptUnit.CreateFunction(' function GetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer; offset: Float; priority: integer): Boolean', @DScriptGetGroupDirectVisibleGroupByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority: integer): Boolean', @DScriptGetGroupCheckLineToGroup);
  ScriptUnit.CreateFunction('procedure SetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer)', @DScriptSetGroupFlagmanHandleByHandle);
  ScriptUnit.CreateFunction(' function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer', @DScriptGetGroupFlagmanHandleByHandle);
  ScriptUnit.CreateFunction('procedure GetGroupsListInArea(x: Float; y: Float; width: Float; height: Float)', @DScriptGetGroupsListInArea);
  ScriptUnit.CreateFunction(' function GetGroupsListCount: Integer', @DScriptGetGroupsListCount);
  ScriptUnit.CreateFunction(' function GetGroupsListGroupHandleByIndex(aindex: Integer): Integer', @DScriptGetGroupsListGroupHandleByIndex);
  ScriptUnit.CreateFunction(' function GetGroupIntersectionKoefByHandle(grhandle: Integer): Float', @DScriptGetGroupIntersectionKoefByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Float)', @DScriptSetGroupIntersectionKoefByHandle);
  ScriptUnit.CreateFunction('procedure GroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: String)', @DScriptGroupExecuteStateForCirclesByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean)', @DScriptSetGroupExtPointsBuild);
  ScriptUnit.CreateFunction('procedure SetGroupExtPointsMinDist(grhandle: Integer; avalue: Float)', @DScriptSetGroupExtPointsMinDist);
  ScriptUnit.CreateFunction('procedure SetGroupExtPointsMaxDist(grhandle: Integer; avalue: Float)', @DScriptSetGroupExtPointsMaxDist);
  ScriptUnit.CreateFunction('procedure SetGroupExtPointsAngle(grhandle: Integer; avalue: Float)', @DScriptSetGroupExtPointsAngle);
  ScriptUnit.CreateFunction('function GetGroupExtPointsBuild(grhandle: Integer): Boolean)', @DScriptGetGroupExtPointsBuild);
  ScriptUnit.CreateFunction('function GetGroupExtPointsMinDist(grhandle: Integer): Float)', @DScriptGetGroupExtPointsMinDist);
  ScriptUnit.CreateFunction('function GetGroupExtPointsMaxDist(grhandle: Integer): Float)', @DScriptGetGroupExtPointsMaxDist);
  ScriptUnit.CreateFunction('function GetGroupExtPointsAngle(grhandle: Integer): Float)', @DScriptGetGroupExtPointsAngle);
  ScriptUnit.CreateFunction(' function GetGroupStretchBrushTrackMode(grhandle: Integer): Boolean', @DScriptGetGroupStretchBrushTrackMode);
  ScriptUnit.CreateFunction('procedure GroupAddTrackPosition(grhandle: Integer)', @DScriptGroupAddTrackPosition);
  ScriptUnit.CreateFunction('procedure GroupClearTrackPosition(grhandle: Integer)', @DScriptGroupClearTrackPosition);
  ScriptUnit.CreateFunction(' function GroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az: Float): Boolean', @DScriptGroupGetTrackPositionByIndex);
  ScriptUnit.CreateFunction(' function GroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle: Float): Boolean', @DScriptGroupGetTrackAngleByIndex);
  ScriptUnit.CreateFunction(' function GroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols: Integer): Boolean', @DScriptGroupGetTrackColsByIndex);
  ScriptUnit.CreateFunction(' function GroupGetTrackPositionCount(grhandle: Integer): Integer', @DScriptGroupGetTrackPositionCount);
  ScriptUnit.CreateFunction('procedure GroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer)', @DScriptGroupDeleteTrackByIndex);
  ScriptUnit.CreateFunction(' function GetGroupIsTrackMode(grhandle: Integer): Boolean', @DScriptGetGroupIsTrackMode);
  ScriptUnit.CreateFunction('procedure GetGroupTrackTargetProp(grhandle: Integer; var ax, az: Float; var aangle: Float; var acols: Integer)', @DScriptGetGroupTrackTargetProp);
  ScriptUnit.CreateFunction('procedure GetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Float; var x,y,z: Float)', @DScriptGetGroupRetreatVector);
  ScriptUnit.CreateFunction('procedure GroupRebuildCmds(grhandle: Integer)', @DScriptGroupRebuildCmds);
  ScriptUnit.CreateFunction(' function GetGroupActionsCount(grhandle: Integer):Integer', @DScriptGetGroupActionsCount);
  ScriptUnit.CreateFunction('procedure GroupActionRemoveByIndex(grhandle: Integer; aaction: Integer)', @DScriptGroupActionRemoveByIndex);
  ScriptUnit.CreateFunction('procedure GroupActionsClear(grhandle: Integer)', @DScriptGroupActionsClear);
  ScriptUnit.CreateFunction(' function GetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String):String', @DScriptGetGroupActionValueByName);
  ScriptUnit.CreateFunction(' function GetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String):Integer', @DScriptGetGroupActionIntValueByName);
  ScriptUnit.CreateFunction(' function GetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String):Boolean', @DScriptGetGroupActionBoolValueByName);
  ScriptUnit.CreateFunction(' function GetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String):Float', @DScriptGetGroupActionFloatValueByName);
  ScriptUnit.CreateFunction('procedure SetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :String)', @DScriptSetGroupActionValueByName);
  ScriptUnit.CreateFunction('procedure SetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Integer)', @DScriptSetGroupActionIntValueByName);
  ScriptUnit.CreateFunction('procedure SetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Boolean)', @DScriptSetGroupActionBoolValueByName);
  ScriptUnit.CreateFunction('procedure SetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Float)', @DScriptSetGroupActionFloatValueByName);
  ScriptUnit.CreateFunction(' function GetGroupEndPointsCount(grhandle: Integer): Integer', @DScriptGetGroupEndPointsCount);
  ScriptUnit.CreateFunction('procedure SetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean)', @DScriptSetGroupAlignmentToFlagmanByHandle);
  ScriptUnit.CreateFunction(' function GetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean', @DScriptGetGroupAlignmentToFlagmanByHandle);
  ScriptUnit.CreateFunction(' function GetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float): Boolean', @DScriptGetGroupUnitsMinMaxDistanceByHandle);
  ScriptUnit.CreateFunction('procedure CalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float)', @DScriptCalcGroupUnitsMinMaxDistanceByHandle);
  ScriptUnit.CreateFunction('procedure SetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer)', @DScriptSetGroupCollectingIndexByHandle);
  ScriptUnit.CreateFunction(' function GetGroupCollectingIndexByHandle(grhandle: Integer): Integer', @DScriptGetGroupCollectingIndexByHandle);
  ScriptUnit.CreateFunction('procedure GroupResetLastTimeFastCalcCentralPosition(grhandle: Integer)', @DScriptGroupResetLastTimeFastCalcCentralPosition);
  ScriptUnit.CreateFunction('procedure GroupCalcCentralDirectionByHandle(grhandle: Integer)', @DScriptGroupCalcCentralDirectionByHandle);
  ScriptUnit.CreateFunction('procedure GroupCalcCentralPositionAndDirection(grhandle: Integer)', @DScriptGroupCalcCentralPositionAndDirection);
  ScriptUnit.CreateFunction(' function GetGroupControlModeIntByHandle(grhandle: Integer): Integer', @DScriptGetGroupControlModeIntByHandle);
  ScriptUnit.CreateFunction(' function GetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer', @DScriptGetGroupBVRayCastIntersectedByHandle);
  ScriptUnit.CreateFunction(' function GetGroupDelayExecuteStateNameByHandle(grhandle: Integer): String', @DScriptGetGroupDelayExecuteStateNameByHandle);
  ScriptUnit.CreateFunction('procedure GroupDelayExecuteStateByHandle(grhandle: Integer; const state: String; ftime: Float)', @DScriptGroupDelayExecuteStateByHandle);
  ScriptUnit.CreateFunction('procedure GroupCancelDelayExecuteStateByHandle(grhandle: Integer)', @DScriptGroupCancelDelayExecuteStateByHandle);
  ScriptUnit.CreateFunction('procedure DoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: String)', @DScriptDoGroupProcLogic0);
  ScriptUnit.CreateFunction('procedure GroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean)', @DScriptGroupSetStaticGridByHandle);
  ScriptUnit.CreateFunction(' function GroupGetStaticGridByHandle(grhandle: Integer): Boolean', @DScriptGroupGetStaticGridByHandle);
  ScriptUnit.CreateFunction('procedure GroupWidthReflectByHandle(grhandle: Integer)', @DScriptGroupWidthReflectByHandle);
  ScriptUnit.CreateFunction('procedure GroupHeightReflectByHandle(grhandle: Integer)', @DScriptGroupHeightReflectByHandle);
  ScriptUnit.CreateFunction(' function GetGroupIDByHandle(grhandle: Integer): Integer', @DScriptGetGroupIDByHandle);
  ScriptUnit.CreateFunction('procedure GroupGameObjectsGridInitialize(grhandle: Integer; rows, cols: Integer)', @DScriptGroupGameObjectsGridInitialize);
  ScriptUnit.CreateFunction('procedure SetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean)', @DScriptSetGroupNoRebuildCmdsByHandle);
  ScriptUnit.CreateFunction(' function GetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean', @DScriptGetGroupNoRebuildCmdsByHandle);
  Result := True;
end;
{ @end $65791C }

{ @routine $660BF0 DScriptGetGroupEnabledByHandle }
function DScriptGetGroupEnabledByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.Enabled
  else
    Result := False;
end;
{ @end $660BF0 }

{ @routine $660C10 DScriptSetGroupEnabledByHandle }
procedure DScriptSetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.Enabled := Enabled;
end;
{ @end $660C10 }

{ @routine $660C30 DScriptGetGroupCurrentStateByHandle }
function DScriptGetGroupCurrentStateByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetCurrentStateName
  else
    Result := '';
end;
{ @end $660C30 }

{ @routine $660C64 DScriptGroupSwitchToByHandle }
procedure DScriptGroupSwitchToByHandle(grhandle: Integer; const state: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SwitchToState(state);
end;
{ @end $660C64 }

{ @routine $660C88 DScriptCreateGroup }
function DScriptCreateGroup(const playername: AnsiString; const groupname: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
begin
  Result := 0;
  if DMScript.GetPlayers <> nil then Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername))
  else Player := nil;
  if Player <> nil then
  begin
    Group := Player.AddNewGroup;
    Group.GroupName := groupname;
    Result := GetScriptHandleByGroup(Group);
  end;
end;
{ @end $660C88 }

{ @routine $660CD8 DScriptCreateGroupByPlHandle }
function DScriptCreateGroupByPlHandle(const playerhandle: Integer; const groupname: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
begin
  Result := 0;
  Player := DMScript.GetPlayerByHandle(playerhandle);
  if Player <> nil then
  begin
    Group := Player.AddNewGroup;
    Group.GroupName := groupname;
    Result := GetScriptHandleByGroup(Group);
  end;
end;
{ @end $660CD8 }

{ @routine $660D14 DScriptGroupAddGameObjectByHandle }
procedure DScriptGroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer); stdcall;
var
  Group: TXGroup;
  GameObject: TXGameObject;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (Group <> nil) and (GameObject <> nil) then
    Group.AddGameObject(GameObject);
end;
{ @end $660D14 }

{ @routine $660D4C DScriptGroupRemoveGameObjectByHandle }
procedure DScriptGroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer); stdcall;
var
  Group: TXGroup;
  GameObject: TXGameObject;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if (Group <> nil) and (GameObject <> nil) then
    Group.RemoveGameObjectNoRebuildCmds(GameObject);
end;
{ @end $660D4C }

{ @routine $660D84 DScriptGroupClearGameObjectsByHandle }
procedure DScriptGroupClearGameObjectsByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.ClearGameObjects;
end;
{ @end $660D84 }

{ @routine $660DA4 DScriptGetGroupCountGameObjectsByHandle }
function DScriptGetGroupCountGameObjectsByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetCountGameObjects
  else
    Result := 0;
end;
{ @end $660DA4 }

{ @routine $660DC8 DScriptGetGroupGOHandleByGOIndexByHandle }
function DScriptGetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex: Integer): Integer; stdcall;
var
  Group: TXGroup;
  GameObject: TXGameObject;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    GameObject := Group.GetGameObject(gameobjectindex)
  else
    GameObject := nil;
  if GameObject <> nil then
    Result := GroupObjToScriptHandle(GameObject)
  else
    Result := 0;
end;
{ @end $660DC8 }

{ @routine $660DF4 DScriptRemoveGroupByHandle }
procedure DScriptRemoveGroupByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    ScriptUnregisterObj(Group.FStateMachine);
    ScriptUnregisterObj(Group);
    {$ENDIF}{$ENDIF}
    Group.Destroy;
  end;
end;
{ @end $660DF4 }

{ @routine $660E14 DScriptCountGroup }
function DScriptCountGroup(const playername: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
begin
  if DMScript.GetPlayers <> nil then Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername))
  else Player := nil;
  if Player <> nil then Result := Player.FGroups.Count else Result := 0;
end;
{ @end $660E14 }

{ @routine $660E50 DScriptCountGroupByHandle }
function DScriptCountGroupByHandle(playerhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  if DMScript.GetPlayers <> nil then
    Player := DMScript.GetPlayerByHandle(playerhandle)
  else
    Player := nil;
  if Player <> nil then
    Result := Player.FGroups.Count
  else
    Result := 0;
end;
{ @end $660E50 }

{ @routine $660E88 DScriptGetGroupNameByIndex }
function DScriptGetGroupNameByIndex(const playername: AnsiString; groupindex: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
begin
  if DMScript.GetPlayers <> nil then Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername))
  else Player := nil;
  if Player <> nil then Group := TXGroups(Player.FGroups).GetItems(groupindex)
  else Group := nil;
  if Group <> nil then Result := Group.GroupName else Result := '';
end;
{ @end $660E88 }

{ @routine $660EE8 DScriptGetGRHandleByIndex }
function DScriptGetGRHandleByIndex(const playername: AnsiString; groupindex: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
begin
  if DMScript.GetPlayers <> nil then Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername))
  else Player := nil;
  if Player <> nil then Group := TXGroups(Player.FGroups).GetItems(groupindex)
  else Group := nil;
  if Group <> nil then Result := GetScriptHandleByGroup(Group) else Result := 0;
end;
{ @end $660EE8 }

{ @routine $660F34 DScriptGetGRHandleByPlayerHandleByIndex }
function DScriptGetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
begin
  if DMScript.GetPlayers <> nil then
    Player := DMScript.GetPlayerByHandle(playerhandle)
  else
    Player := nil;
  if Player <> nil then
    Group := TXGroups(Player.FGroups).GetItems(groupindex)
  else
    Group := nil;
  if Group <> nil then
    Result := GetScriptHandleByGroup(Group)
  else
    Result := 0;
end;
{ @end $660F34 }

{ @routine $660F7C DScriptGroupSetMovementModeByHandle }
procedure DScriptGroupSetMovementModeByHandle(grhandle: Integer; const movementmode: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetMovementMode(StringToMovementMode(movementmode));
end;
{ @end $660F7C }

{ @routine $660FAC DScriptGroupGetMinXByHandle }
function DScriptGroupGetMinXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.MinX;
end;
{ @end $660FAC }

{ @routine $660FD4 DScriptGroupGetMinYByHandle }
function DScriptGroupGetMinYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.MinY;
end;
{ @end $660FD4 }

{ @routine $660FFC DScriptGroupGetOffsetXByHandle }
function DScriptGroupGetOffsetXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FOffsetX;
end;
{ @end $660FFC }

{ @routine $661024 DScriptGroupGetOffsetYByHandle }
function DScriptGroupGetOffsetYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FOffsetY;
end;
{ @end $661024 }

{ @routine $66104C DScriptGroupGetMovementModeByHandle }
function DScriptGroupGetMovementModeByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := MovementModeToString(Group.FMovementMode);
end;
{ @end $66104C }

{ @routine $661078 DScriptGetGroupCurrentPlayerName }
function DScriptGetGroupCurrentPlayerName: AnsiString; stdcall;
begin
  if DMScript.GetIsGroupObject then Result := TXPlayer(TXGroup(DMScript.GetTagObject).GetPlayer).FCurrentPlayerName
  else Result := '';
end;
{ @end $661078 }

{ @routine $6610B4 DScriptGetGroupCurrentGroupName }
function DScriptGetGroupCurrentGroupName: AnsiString; stdcall;
begin
  if DMScript.GetIsGroupObject then
    Result := TXGroup(DMScript.GetTagObject).GroupName
  else
    Result := '';
end;
{ @end $6610B4 }

{ @routine $6610EC DScriptGetGroupCurrentGRHandle }
function DScriptGetGroupCurrentGRHandle: Integer; stdcall;
begin
  if DMScript.GetIsGroupObject then
    Result := GetScriptHandleByGroup(TXGroup(DMScript.GetTagObject))
  else
    Result := 0;
end;
{ @end $6610EC }

{ @routine $661110 DScriptGetGroupStateTargetPositionXByHandle }
function DScriptGetGroupStateTargetPositionXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateTargetPosition.FCoords[0];
end;
{ @end $661110 }

{ @routine $661138 DScriptGetGroupStateTargetPositionYByHandle }
function DScriptGetGroupStateTargetPositionYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateTargetPosition.FCoords[1];
end;
{ @end $661138 }

{ @routine $661160 DScriptGetGroupStateTargetPositionZByHandle }
function DScriptGetGroupStateTargetPositionZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateTargetPosition.FCoords[2];
end;
{ @end $661160 }

{ @routine $661188 DScriptSetGroupValueByHandle }
procedure DScriptSetGroupValueByHandle(grhandle: Integer; const key: AnsiString; const value: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetValue(key, value);
end;
{ @end $661188 }

{ @routine $6611B0 DScriptGetGroupValueByHandle }
function DScriptGetGroupValueByHandle(grhandle: Integer; const key: AnsiString): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetValue(key)
  else
    Result := '';
end;
{ @end $6611B0 }

{ @routine $6611E8 DScriptGetGroupGameObjectExistsByHandle }
function DScriptGetGroupGameObjectExistsByHandle(grhandle: Integer; const basename: AnsiString): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetObjectExists(basename)
  else
    Result := False;
end;
{ @end $6611E8 }

{ @routine $66120C DScriptGetGroupNearestGameObjectByHandle }
function DScriptGetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
  Obj, Nearest: TXGameObject;
begin
  Obj := DMScript.GetGameObjectByHandle(gohandle);
  Group := DMScript.GetGroupByHandle(resgrhandle);
  if (Group <> nil) and (Obj <> nil) then Nearest := Group.GetNearestObjectDistance(Obj)
  else Nearest := nil;
  if Nearest <> nil then Result := GroupObjToScriptHandle(Nearest) else Result := 0;
end;
{ @end $66120C }

{ @routine $66124C DScriptGroupExecuteStateByHandle }
procedure DScriptGroupExecuteStateByHandle(grhandle: Integer; const state: AnsiString); stdcall;
var
  Group: TXGroup;
  Name: AnsiString;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Name := state;
  if Group <> nil then Group.ExecuteState(Name);
end;
{ @end $66124C }

{ @routine $6612AC DScriptGroupSetDesignTimeByHandle }
procedure DScriptGroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetDesignTime(designtime);
end;
{ @end $6612AC }

{ @routine $6612CC DScriptGroupGetDesignTimeByHandle }
function DScriptGroupGetDesignTimeByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FDesignTime;
end;
{ @end $6612CC }

{ @routine $6612EC DScriptGroupSetPositionByHandle }
procedure DScriptGroupSetPositionByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Group: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Point[0] := x;
      Point[1] := y;
      Point[2] := z;
      Group.SetPosition(Point);
    end;
end;
{ @end $6612EC }

{ @routine $661324 DScriptGroupSetPositionTrackNodesByHandle }
procedure DScriptGroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Group: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Point[0] := x;
    Point[1] := y;
    Point[2] := z;
    Group.SetPositionTrackPoints(Point, DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList);
  end;
end;
{ @end $661324 }

{ @routine $66137C DScriptGroupSetDirectionByHandle }
procedure DScriptGroupSetDirectionByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Group: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Point[0] := x;
      Point[1] := y;
      Point[2] := z;
      Group.TargetDirection := Point;
    end;
end;
{ @end $66137C }

{ @routine $6613C0 DScriptGroupSetDirectPosAndDirByHandle }
procedure DScriptGroupSetDirectPosAndDirByHandle(grhandle: Integer; x: Single; y: Single; z: Single; dirx: Single; diry: Single; dirz: Single); stdcall;
var
  Position: TAffineVector;
  Direction: TAffineVector;
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Position := AffineVectorMake(x, y, z);
    Direction := AffineVectorMake(dirx, diry, dirz);
    Group.SetDirectPosDir(Position, Direction);
    Exit;
  end;
end;
{ @end $6613C0 }

{ @routine $661410 DScriptGroupSetObjectsDirectionByHandle }
procedure DScriptGroupSetObjectsDirectionByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Group: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Point[0] := x;
      Point[1] := y;
      Point[2] := z;
      Group.SetObjectsDirection(Point);
    end;
end;
{ @end $661410 }

{ @routine $661448 DScriptGroupSetMinXByHandle }
procedure DScriptGroupSetMinXByHandle(grhandle: Integer; minx: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetMinX(minx);
end;
{ @end $661448 }

{ @routine $661468 DScriptGroupSetMinYByHandle }
procedure DScriptGroupSetMinYByHandle(grhandle: Integer; miny: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetMinY(miny);
end;
{ @end $661468 }

{ @routine $661488 DScriptGroupGetCentralPositionXByHandle }
function DScriptGroupGetCentralPositionXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.Position[0];
end;
{ @end $661488 }

{ @routine $6614AC DScriptGroupGetCentralPositionYByHandle }
function DScriptGroupGetCentralPositionYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.Position[1];
end;
{ @end $6614AC }

{ @routine $6614D0 DScriptGroupGetCentralPositionZByHandle }
function DScriptGroupGetCentralPositionZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.Position[2];
end;
{ @end $6614D0 }

{ @routine $6614F4 DScriptGroupSetRandomOffsetByHandle }
procedure DScriptGroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetRandomOffset(randomoffset);
end;
{ @end $6614F4 }

{ @routine $661514 DScriptGroupGetRandomOffsetByHandle }
function DScriptGroupGetRandomOffsetByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FRandomOffset;
end;
{ @end $661514 }

{ @routine $661538 DScriptGroupGameObjectsGridSetColumnsByHandle }
procedure DScriptGroupGameObjectsGridSetColumnsByHandle(grhandle: Integer; columns: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.SetGridColsChanged(columns);
end;
{ @end $661538 }

{ @routine $66155C DScriptGroupGameObjectsGridGetColumnsByHandle }
function DScriptGroupGameObjectsGridGetColumnsByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.Width
  else
    Result := 1;
end;
{ @end $66155C }

{ @routine $661584 DScriptGroupGameObjectsGridGetRowsByHandle }
function DScriptGroupGameObjectsGridGetRowsByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.Height
  else
    Result := 1;
end;
{ @end $661584 }

{ @routine $6615AC DScriptGroupGameObjectsGridSetGridFormatByHandle }
procedure DScriptGroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer; const gridformat: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Group.GameObjectsGrid.SetGridFormatChanged(StringToGridFormat(gridformat));
end;
{ @end $6615AC }

{ @routine $6615DC DScriptGroupGameObjectsGridGetGridFormatByHandle }
function DScriptGroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := GridFormatToString(Group.GameObjectsGrid.RequestedFormation);
end;
{ @end $6615DC }

{ @routine $661608 DScriptGroupApplyByHandle }
procedure DScriptGroupApplyByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.Apply;
end;
{ @end $661608 }

{ @routine $661628 DScriptGroupGameObjectsGridRebuildByHandle }
procedure DScriptGroupGameObjectsGridRebuildByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.Rebuild;
end;
{ @end $661628 }

{ @routine $661648 DScriptGroupGameObjectsGridRebuildExtByHandle }
procedure DScriptGroupGameObjectsGridRebuildExtByHandle(grhandle: Integer; x, y, dirx, diry: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.RebuildExt(x, y, dirx, diry);
end;
{ @end $661648 }

{ @routine $661674 DScriptGroupGameObjectsGridRebuildExtDefaultByHandle }
procedure DScriptGroupGameObjectsGridRebuildExtDefaultByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.RebuildExt(0, 0, 0, 0);
end;
{ @end $661674 }

{ @routine $66169C DScriptGroupSetOffsetXByHandle }
procedure DScriptGroupSetOffsetXByHandle(grhandle: Integer; offsetx: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetOffsetX(offsetx);
end;
{ @end $66169C }

{ @routine $6616BC DScriptGroupSetOffsetyByHandle }
procedure DScriptGroupSetOffsetyByHandle(grhandle: Integer; offsety: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetOffsety(offsety);
end;
{ @end $6616BC }

{ @routine $6616DC DScriptGroupSetAngleByHandle }
procedure DScriptGroupSetAngleByHandle(grhandle: Integer; angle: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetAngle(angle);
end;
{ @end $6616DC }

{ @routine $6616FC DScriptGroupGetAngleByHandle }
function DScriptGroupGetAngleByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FAngle;
end;
{ @end $6616FC }

{ @routine $661724 DScriptGroupSetNearestPointByHandle }
procedure DScriptGroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FNearestPoint := nearestpoint;
end;
{ @end $661724 }

{ @routine $661744 DScriptGroupGetNearestPointByHandle }
function DScriptGroupGetNearestPointByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FNearestPoint;
end;
{ @end $661744 }

{ @routine $661764 DScriptGroupGetDirectionXByHandle }
function DScriptGroupGetDirectionXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.TargetDirection[0];
end;
{ @end $661764 }

{ @routine $661788 DScriptGroupGetDirectionYByHandle }
function DScriptGroupGetDirectionYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.TargetDirection[1];
end;
{ @end $661788 }

{ @routine $6617AC DScriptGroupGetDirectionZByHandle }
function DScriptGroupGetDirectionZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.TargetDirection[2];
end;
{ @end $6617AC }

{ @routine $6617D0 DScriptGroupGetPermitWidthReflectionByHandle }
function DScriptGroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FPermitWidthReflection;
end;
{ @end $6617D0 }

{ @routine $6617F4 DScriptGroupGetPermitHeightReflectionByHandle }
function DScriptGroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FPermitHeightReflection;
end;
{ @end $6617F4 }

{ @routine $661818 DScriptGroupSetPermitWidthReflectionByHandle }
procedure DScriptGroupSetPermitWidthReflectionByHandle(grhandle: Integer; permitwidthreflection: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FPermitWidthReflection := permitwidthreflection;
end;
{ @end $661818 }

{ @routine $66183C DScriptGroupSetPermitHeightReflectionByHandle }
procedure DScriptGroupSetPermitHeightReflectionByHandle(grhandle: Integer; permitheightreflection: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FPermitHeightReflection := permitheightreflection;
end;
{ @end $66183C }

{ @routine $661860 DScriptGroupGetFindPathByHandle }
function DScriptGroupGetFindPathByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FFindPath
  else
    Result := False;
end;
{ @end $661860 }

{ @routine $661884 DScriptGroupGetDirectPathByHandle }
function DScriptGroupGetDirectPathByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FDirectPath
  else
    Result := False;
end;
{ @end $661884 }

{ @routine $6618A8 DScriptGroupGetDirectPathColPointCancel }
function DScriptGroupGetDirectPathColPointCancel(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FDirectPathColPointCancel
  else
    Result := False;
end;
{ @end $6618A8 }

{ @routine $6618CC DScriptGroupSetDirectPathColPointCancel }
procedure DScriptGroupSetDirectPathColPointCancel(grhandle: Integer; directpathcolpointcancel: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FDirectPathColPointCancel := directpathcolpointcancel;
end;
{ @end $6618CC }

{ @routine $6618F0 DScriptGroupGetTopLeftCoordXByHandle }
function DScriptGroupGetTopLeftCoordXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTopLeftCoord[0];
end;
{ @end $6618F0 }

{ @routine $661924 DScriptGroupGetTopLeftCoordYByHandle }
function DScriptGroupGetTopLeftCoordYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTopLeftCoord[1];
end;
{ @end $661924 }

{ @routine $661958 DScriptGroupGetTopLeftCoordZByHandle }
function DScriptGroupGetTopLeftCoordZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTopLeftCoord[2];
end;
{ @end $661958 }

{ @routine $66198C DScriptGroupGetTopRightCoordXByHandle }
function DScriptGroupGetTopRightCoordXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTopRightCoord[0];
end;
{ @end $66198C }

{ @routine $6619C0 DScriptGroupGetTopRightCoordYByHandle }
function DScriptGroupGetTopRightCoordYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTopRightCoord[1];
end;
{ @end $6619C0 }

{ @routine $6619F4 DScriptGroupGetTopRightCoordZByHandle }
function DScriptGroupGetTopRightCoordZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTopRightCoord[2];
end;
{ @end $6619F4 }

{ @routine $661A28 DScriptGroupGetBottomLeftCoordXByHandle }
function DScriptGroupGetBottomLeftCoordXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetBottomLeftCoord[0];
end;
{ @end $661A28 }

{ @routine $661A5C DScriptGroupGetBottomLeftCoordYByHandle }
function DScriptGroupGetBottomLeftCoordYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetBottomLeftCoord[1];
end;
{ @end $661A5C }

{ @routine $661A90 DScriptGroupGetBottomLeftCoordZByHandle }
function DScriptGroupGetBottomLeftCoordZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetBottomLeftCoord[2];
end;
{ @end $661A90 }

{ @routine $661AC4 DScriptGroupGetBottomRightCoordXByHandle }
function DScriptGroupGetBottomRightCoordXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetBottomRightCoord[0];
end;
{ @end $661AC4 }

{ @routine $661AF8 DScriptGroupGetBottomRightCoordYByHandle }
function DScriptGroupGetBottomRightCoordYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetBottomRightCoord[1];
end;
{ @end $661AF8 }

{ @routine $661B2C DScriptGroupGetBottomRightCoordZByHandle }
function DScriptGroupGetBottomRightCoordZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetBottomRightCoord[2];
end;
{ @end $661B2C }

{ @routine $661B60 DScriptGroupGetRadiusByHandle }
function DScriptGroupGetRadiusByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetRadius;
end;
{ @end $661B60 }

{ @routine $661B88 DScriptGroupGetPositionXByHandle }
function DScriptGroupGetPositionXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.TargetPosition[0]
  else
    Result := 0;
end;
{ @end $661B88 }

{ @routine $661BB4 DScriptGroupGetPositionYByHandle }
function DScriptGroupGetPositionYByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.TargetPosition[1]
  else
    Result := 0;
end;
{ @end $661BB4 }

{ @routine $661BE0 DScriptGroupGetPositionZByHandle }
function DScriptGroupGetPositionZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.TargetPosition[2]
  else
    Result := 0;
end;
{ @end $661BE0 }

{ @routine $661C0C DScriptGroupCalcCentralPositionByHandle }
procedure DScriptGroupCalcCentralPositionByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.CalcCentralPosition;
end;
{ @end $661C0C }

{ @routine $661C2C DScriptGroupGameObjectsGridSetNeedDefragmantationByHandle }
procedure DScriptGroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer; needdefragmentation: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.FNeedsDefragmentation := needdefragmentation;
end;
{ @end $661C2C }

{ @routine $661C50 DScriptGroupGameObjectsGridGetNeedDefragmantationByHandle }
function DScriptGroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.FNeedsDefragmentation;
end;
{ @end $661C50 }

{ @routine $661C74 DScriptGroupGetAbsoluteHeightByHandle }
function DScriptGroupGetAbsoluteHeightByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetAbsoluteHeight;
end;
{ @end $661C74 }

{ @routine $661C9C DScriptGroupGetAbsoluteWidthByHandle }
function DScriptGroupGetAbsoluteWidthByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetAbsoluteWidth;
end;
{ @end $661C9C }

{ @routine $661CC4 DScriptGroupGetDistanceByHandle }
function DScriptGroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Single; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(grhandletarget);
  if (Group <> nil) and (Other <> nil) then
    Result := Group.GetDistance(Other)
  else
    Result := 0;
end;
{ @end $661CC4 }

{ @routine $661D0C DScriptGroupTurnToGroupByHandle }
procedure DScriptGroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer); stdcall;
var
  Group, Target: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Target := DMScript.GetGroupByHandle(grhandletarget);
  if Group <> nil then Group.TurnToGroup(Target);
end;
{ @end $661D0C }

{ @routine $661D40 DScriptGroupSetPickedByHandle }
procedure DScriptGroupSetPickedByHandle(grhandle: Integer; picked: Boolean); stdcall;
var
  Group: TXGroup;
  IsPicked: Boolean;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  IsPicked := picked;
  if (Group <> nil) and (Group.FPicked <> IsPicked) then
  begin
    Group.SetPicked(IsPicked);
    if DMScript.FProject.FProjectMode = pmRun then
      if IsPicked then DMScript.FProject.FGameManager.FPickedObjects.PickObject(Group)
      else DMScript.FProject.FGameManager.FPickedObjects.UnpickObject(Group);
  end;
end;
{ @end $661D40 }

{ @routine $661DB8 DScriptGroupGetPickedByHandle }
function DScriptGroupGetPickedByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FPicked
  else
    Result := False;
end;
{ @end $661DB8 }

{ @routine $661DDC DScriptGetGroupGameObjectsGridIsGameObjectInRowByHandle }
function DScriptGetGroupGameObjectsGridIsGameObjectInRowByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean; stdcall;
var
  Group: TXGroup;
  GameObject: TXGameObject;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := False;
  if (Group <> nil) and (GameObject <> nil) then
    Result := Group.GameObjectsGrid.IsGameObjectInRow(GameObject, index);
end;
{ @end $661DDC }

{ @routine $661E1C DScriptGetGroupGameObjectsGridIsGameObjectInColByHandle }
function DScriptGetGroupGameObjectsGridIsGameObjectInColByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean; stdcall;
var
  Group: TXGroup;
  GameObject: TXGameObject;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  Result := False;
  if (Group <> nil) and (GameObject <> nil) then
    Result := Group.GameObjectsGrid.IsGameObjectInCol(GameObject, index);
end;
{ @end $661E1C }

{ @routine $661E5C DScriptGetGroupGameObjectHandleByGridColRow }
function DScriptGetGroupGameObjectHandleByGridColRow(grhandle: Integer; col: Integer; row: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := GroupObjToScriptHandle(Group.GameObjectsGrid.GetGameObject(row, col))
  else
    Result := 0;
end;
{ @end $661E5C }

{ @routine $661E8C DScriptGetGroupGameObjectHandleByGridColRowNearest }
function DScriptGetGroupGameObjectHandleByGridColRowNearest(grhandle: Integer; col: Integer; row: Integer; colnearest: Boolean; rownearest: Boolean): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := GroupObjToScriptHandle(Group.GameObjectsGrid.GetNearestGameObject(row, col, rownearest, colnearest))
  else Result := 0;
end;
{ @end $661E8C }

{ @routine $661EC4 DScriptGroupApplyExtByHandle }
procedure DScriptGroupApplyExtByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.ApplyExt;
end;
{ @end $661EC4 }

{ @routine $661EE4 DScriptGroupGameObjectsGridGetIsDefragmentationNeededByHandle }
function DScriptGroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.IsDefragmentationNeeded
  else
    Result := False;
end;
{ @end $661EE4 }

{ @routine $661F08 DScriptGroupGetCenterFirstRowXByHandle }
function DScriptGroupGetCenterFirstRowXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetCenterFirstRow[0]
  else
    Result := 0;
end;
{ @end $661F08 }

{ @routine $661F44 DScriptGroupGetCenterFirstRowZByHandle }
function DScriptGroupGetCenterFirstRowZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetCenterFirstRow[2]
  else
    Result := 0;
end;
{ @end $661F44 }

{ @routine $661F80 DScriptGroupGetCenterLastRowXByHandle }
function DScriptGroupGetCenterLastRowXByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetCenterLastRow[0]
  else
    Result := 0;
end;
{ @end $661F80 }

{ @routine $661FBC DScriptGroupGetCenterLastRowZByHandle }
function DScriptGroupGetCenterLastRowZByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetCenterLastRow[2]
  else
    Result := 0;
end;
{ @end $661FBC }

{ @routine $661FF8 DScriptGroupFastCalcCentralPositionByHandle }
procedure DScriptGroupFastCalcCentralPositionByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FastCalcCentralPosition;
end;
{ @end $661FF8 }

{ @routine $662018 DScriptGroupGetIsEnemyByHandle }
function DScriptGroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
begin
  Result := False;
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(enemygrhandle);
  if (Group <> nil) and (Other <> nil) then
    Result := TXPlayer(Group.GetPlayer).IsEnemyPlayer(TXPlayer(Other.GetPlayer));
end;
{ @end $662018 }

{ @routine $662068 DScriptGetGroupIntValueByHandle }
function DScriptGetGroupIntValueByHandle(grhandle: Integer; const key: AnsiString): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetIntValue(key)
  else
    Result := 0;
end;
{ @end $662068 }

{ @routine $662090 DScriptSetGroupIntValueByHandle }
procedure DScriptSetGroupIntValueByHandle(grhandle: Integer; const key: AnsiString; value: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetIntValue(key, value);
end;
{ @end $662090 }

{ @routine $6620B8 DScriptSetGroupStateTargetPositionByHandle }
procedure DScriptSetGroupStateTargetPositionByHandle(grhandle: Integer; x: Single; y: Single; z: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Group.FStateTargetPosition.SetCoordinate(0, x);
      Group.FStateTargetPosition.SetCoordinate(1, y);
      Group.FStateTargetPosition.SetCoordinate(2, z);
    end;
end;
{ @end $6620B8 }

{ @routine $662104 DScriptGetGroupFloatValueByHandle }
function DScriptGetGroupFloatValueByHandle(grhandle: Integer; const key: AnsiString): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetFloatValue(key)
  else
    Result := 0;
end;
{ @end $662104 }

{ @routine $662138 DScriptSetGroupFloatValueByHandle }
procedure DScriptSetGroupFloatValueByHandle(grhandle: Integer; const key: AnsiString; value: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetFloatValue(key, value);
end;
{ @end $662138 }

{ @routine $662160 DScriptGetGroupCountNearestObjectsByHandle }
function DScriptGetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.CountNearestObjects
  else
    Result := 0;
end;
{ @end $662160 }

{ @routine $662184 DScriptGroupClearNearestObjectsByHandle }
procedure DScriptGroupClearNearestObjectsByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.ClearNearestObjects;
end;
{ @end $662184 }

{ @routine $6621A4 DScriptGroupGetNearestObjectsInAreaByHandle }
procedure DScriptGroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Single; y: Single; width: Single; height: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GetNearestObjectsInArea(x, y, width, height);
end;
{ @end $6621A4 }

{ @routine $6621D0 DScriptGetGroupNearestObjectsByHandle }
function DScriptGetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := GroupObjToScriptHandle(Group.GetNearestObject(index))
  else Result := 0;
end;
{ @end $6621D0 }

{ @routine $6621FC DScriptGroupSetDirectionViaAngleByHandle }
procedure DScriptGroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Group.TargetDirection := GetDirectionViaAngle(angle);
end;
{ @end $6621FC }

{ @routine $66223C DScriptGetAngleViaDirectionByHandle }
function DScriptGetAngleViaDirectionByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetAngleViaDirection
  else
    Result := 0;
end;
{ @end $66223C }

{ @routine $66226C DScriptGetInvertAngleViaDirectionByHandle }
function DScriptGetInvertAngleViaDirectionByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetInvertAngleViaDirection
  else
    Result := 180.0;
end;
{ @end $66226C }

{ @routine $66229C DScriptGroupGameObjectsGridGetCountNullCellsHandle }
function DScriptGroupGameObjectsGridGetCountNullCellsHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := (Group.GetCountGameObjects - Group.GameObjectsGrid.Count)
  else
    Result := 0;
end;
{ @end $66229C }

{ @routine $6622CC DScriptGroupGameObjectsGridGetGameObjectHandlePosition }
function DScriptGroupGameObjectsGridGetGameObjectHandlePosition(gohandle: Integer; var col: Integer; var row: Integer): Boolean; stdcall;
var
  ObjectInGrid: TXGameObject;
  Position: TSmallPoint;
begin
  ObjectInGrid := DMScript.GetGameObjectByHandle(gohandle);
  if (ObjectInGrid <> nil) and (ObjectInGrid.FGroup <> nil) then
  begin
    Position := TXGroup(ObjectInGrid.FGroup).GameObjectsGrid.FindGameObject(ObjectInGrid);
    col := Position.X;
    row := Position.Y;
    Result := (Position.X >= 0) and (Position.Y >= 0);
  end
  else
  begin
    col := -1;
    row := -1;
    Result := False;
  end;
end;
{ @end $6622CC }

{ @routine $662340 DScriptGroupGameObjectsGridSetGameObjectHandlePosition }
procedure DScriptGroupGameObjectsGridSetGameObjectHandlePosition(gohandle: Integer; const col: Integer; const row: Integer); stdcall;
var
  ObjectInGrid: TXGameObject;
  Group: TXGroup;
begin
  ObjectInGrid := DMScript.GetGameObjectByHandle(gohandle);
  if (ObjectInGrid <> nil) and (ObjectInGrid.FGroup <> nil) then
  begin
    Group := TXGroup(ObjectInGrid.FGroup);
    if IsInRange(col, 0, Group.GameObjectsGrid.Width - 1) and
      IsInRange(row, 0, Group.GameObjectsGrid.Height - 1) then
      TXGroup(ObjectInGrid.FGroup).GameObjectsGrid.Cells[row, col] := ObjectInGrid;
  end;
end;
{ @end $662340 }

{ @routine $6623DC DScriptGroupGameObjectsGridDefragmantationByHandle }
procedure DScriptGroupGameObjectsGridDefragmantationByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.Defragmentation;
end;
{ @end $6623DC }

{ @routine $6623FC DScriptGroupGameObjectsGridGetIsDefragmentationNeededHByHandle }
function DScriptGroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.IsDefragmentationNeededH
  else
    Result := False;
end;
{ @end $6623FC }

{ @routine $662420 DScriptGroupGameObjectsGridDefragmantationHByHandle }
procedure DScriptGroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.DefragmentationH;
end;
{ @end $662420 }

{ @routine $662440 DScriptSetGroupMakeCollectingPointsByHandle }
procedure DScriptSetGroupMakeCollectingPointsByHandle(grhandle: Integer; makecollectingpoints: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FMakeCollectingPoints := makecollectingpoints;
end;
{ @end $662440 }

{ @routine $662464 DScriptGetGroupMakeCollectingPointsByHandle }
function DScriptGetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FMakeCollectingPoints;
end;
{ @end $662464 }

{ @routine $662488 DScriptSetGroupCollectingPointsMinAngleByHandle }
procedure DScriptSetGroupCollectingPointsMinAngleByHandle(grhandle: Integer; aminangle: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FCollectingPointsMinAngle := aminangle;
end;
{ @end $662488 }

{ @routine $6624AC DScriptGetGroupCollectingPointsMinAngleByHandle }
function DScriptGetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FCollectingPointsMinAngle;
end;
{ @end $6624AC }

{ @routine $6624D4 DScriptSetGroupSmoothPointsStartByHandle }
procedure DScriptSetGroupSmoothPointsStartByHandle(grhandle: Integer; smoothpointsstart: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FSmoothPointsStart := smoothpointsstart;
end;
{ @end $6624D4 }

{ @routine $6624F8 DScriptGetGroupSmoothPointsStartByHandle }
function DScriptGetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FSmoothPointsStart;
end;
{ @end $6624F8 }

{ @routine $66251C DScriptSetGroupSmoothPointsEndByHandle }
procedure DScriptSetGroupSmoothPointsEndByHandle(grhandle: Integer; smoothpointsend: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FSmoothPointsEnd := smoothpointsend;
end;
{ @end $66251C }

{ @routine $662540 DScriptGetGroupSmoothPointsEndByHandle }
function DScriptGetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FSmoothPointsEnd;
end;
{ @end $662540 }

{ @routine $662564 DScriptSetGroupUseArrowAngleByHandle }
procedure DScriptSetGroupUseArrowAngleByHandle(grhandle: Integer; usearrowangle: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FUseArrowAngle := usearrowangle;
end;
{ @end $662564 }

{ @routine $662588 DScriptGetGroupUseArrowAngleByHandle }
function DScriptGetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FUseArrowAngle;
end;
{ @end $662588 }

{ @routine $6625AC DScriptSetGroupStretchFactorByHandle }
procedure DScriptSetGroupStretchFactorByHandle(grhandle: Integer; stretchfactor: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStretchFactor := stretchfactor;
end;
{ @end $6625AC }

{ @routine $6625D0 DScriptGetGroupStretchFactorByHandle }
function DScriptGetGroupStretchFactorByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStretchFactor;
end;
{ @end $6625D0 }

{ @routine $6625F8 DScriptSetGroupCollisionPriorityByHandle }
procedure DScriptSetGroupCollisionPriorityByHandle(grhandle: Integer; collisionpriority: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.CollisionInterface.Priority := collisionpriority;
end;
{ @end $6625F8 }

{ @routine $66261C DScriptGetGroupCollisionPriorityByHandle }
function DScriptGetGroupCollisionPriorityByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.CollisionInterface.Priority;
end;
{ @end $66261C }

{ @routine $662644 DScriptSetGroupTestPriorityOptionByHandle }
procedure DScriptSetGroupTestPriorityOptionByHandle(grhandle: Integer; tpo: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FCollisionInterface.PriorityComparison := TXCollisionTestPriorityOption(GetEnumByName(cTXCollisionTestPriorityOption, tpo,
      Ord(Group.FCollisionInterface.PriorityComparison)));
end;
{ @end $662644 }

{ @routine $6626BC DScriptGetGroupTestPriorityOptionByHandle }
function DScriptGetGroupTestPriorityOptionByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := cTXCollisionTestPriorityOption[Group.FCollisionInterface.PriorityComparison]
  else Result := '';
end;
{ @end $6626BC }

{ @routine $662700 DScriptGetGroupUncollidedPositionByHandle }
function DScriptGetGroupUncollidedPositionByHandle(grhandle: Integer; x: Single; y: Single; rad: Integer; var resx: Single; var resy: Single): Boolean; stdcall;
var
  Group: TXGroup;
  Start, Position: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Start := AffineVectorMake(x, 0, y);
    Result := Group.FCollisionInterface.GetUncollidedPosition(Start, Position, rad);
    resx := Position[0];
    resy := Position[2];
  end
  else
  begin
    resx := x;
    resy := y;
    Result := False;
  end;
end;
{ @end $662700 }

{ @routine $662768 DScriptGetGroupSTOHandleByHandle }
function DScriptGetGroupSTOHandleByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    {$IFDEF LINUX}
    if IsValidObject(Group.FStateTargetObject, TXGroup) then
    {$ELSE}
    if Group.FStateTargetObject is TXGroup then
    {$ENDIF}
      Result := GetScriptHandleByGroup(TXGroup(Group.FStateTargetObject))
    else Result := GroupObjToScriptHandle(Group.FStateTargetObject);
  end
  else Result := 0;
end;
{ @end $662768 }

{ @routine $6627AC DScriptSetGroupSTOHandleByHandle }
procedure DScriptSetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer); stdcall;
var
  Group, Target: TXGroup;
  TargetHandle: Integer;
  TargetObj: TXGameObject;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    TargetHandle := stohandle;
    Target := DMScript.GetGroupByHandle(TargetHandle);
    if Target <> nil then Group.SetStateTargetObject(Target)
    else
    begin
      TargetObj := DMScript.GetGameObjectByHandle(TargetHandle);
      if TargetObj <> nil then Group.SetStateTargetObject(TargetObj)
      else Group.SetStateTargetObject(nil);
    end;
  end;
end;
{ @end $6627AC }

{ @routine $66280C DScriptGetGroupSTOTypeByHandle }
function DScriptGetGroupSTOTypeByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    {$IFDEF LINUX}
    if IsValidObject(Group.FStateTargetObject, TXGroup) then
    {$ELSE}
    if Group.FStateTargetObject is TXGroup then
    {$ENDIF}
      Result := 1
    {$IFDEF LINUX}
    else if IsValidObject(Group.FStateTargetObject, TXGameObject) then
    {$ELSE}
    else if Group.FStateTargetObject is TXGameObject then
    {$ENDIF}
      Result := 2
    else Result := 0
  else Result := 0;
end;
{ @end $66280C }

{ @routine $662864 DScriptGetGroupSTArrowAngleByHandle }
function DScriptGetGroupSTArrowAngleByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FSTArrowAngle
  else
    Result := 0;
end;
{ @end $662864 }

{ @routine $662894 DScriptSetGroupSTArrowAngleByHandle }
procedure DScriptSetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetStateTargetAngle(angle);
end;
{ @end $662894 }

{ @routine $6628B4 DScriptGetGroupStateCollectingCounterByHandle }
function DScriptGetGroupStateCollectingCounterByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateCollectingCounter
  else
    Result := -1;
end;
{ @end $6628B4 }

{ @routine $6628D8 DScriptSetGroupPriorityByHandle }
procedure DScriptSetGroupPriorityByHandle(priority: Integer; grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FPriority := priority;
end;
{ @end $6628D8 }

{ @routine $6628F8 DScriptGetGroupPriorityByHandle }
function DScriptGetGroupPriorityByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FPriority
  else
    Result := 0;
end;
{ @end $6628F8 }

{ @routine $662918 DScriptSetGroupCircularByHandle }
procedure DScriptSetGroupCircularByHandle(grhandle: Integer; circular: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FCircular := circular;
end;
{ @end $662918 }

{ @routine $66293C DScriptGetGroupCircularByHandle }
function DScriptGetGroupCircularByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FCircular
  else
    Result := False;
end;
{ @end $66293C }

{ @routine $662960 DScriptGetGroupCircularBuildedByHandle }
function DScriptGetGroupCircularBuildedByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.CircularBuilded
  else
    Result := False;
end;
{ @end $662960 }

{ @routine $662984 DScriptGetGroupBaseReflectedByHandle }
function DScriptGetGroupBaseReflectedByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FBaseReflected
  else
    Result := False;
end;
{ @end $662984 }

{ @routine $6629A8 DScriptGetGroupFinalReflectedByHandle }
function DScriptGetGroupFinalReflectedByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FFinalReflected
  else
    Result := False;
end;
{ @end $6629A8 }

{ @routine $6629CC DScriptGetGroupTagByHandle }
function DScriptGetGroupTagByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FTag
  else
    Result := -1;
end;
{ @end $6629CC }

{ @routine $6629F0 DScriptSetGroupTagByHandle }
procedure DScriptSetGroupTagByHandle(grhandle: Integer; tag: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FTag := tag;
end;
{ @end $6629F0 }

{ @routine $662A14 DScriptGetGroupRelativeQuarterExtByHandle }
function DScriptGetGroupRelativeQuarterExtByHandle(grhandle1: Integer; grhandle2: Integer; fov: Single): Integer; stdcall;
var
  Group, Other: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle1);
  Other := DMScript.GetGroupByHandle(grhandle2);
  if (Group <> nil) and (Other <> nil) then Result := Integer(Group.GetRelativeQuarterExt(Other, fov))
  else Result := 0;
end;
{ @end $662A14 }

{ @routine $662A58 DScriptGetGroupRelativeQuarterPointExtByHandle }
function DScriptGetGroupRelativeQuarterPointExtByHandle(grhandle: Integer; x: Single; y: Single; fov: Single): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := Integer(Group.GetRelativeQuarterPointExt(x, y, fov))
  else Result := 0;
end;
{ @end $662A58 }

{ @routine $662A8C DScriptGetGroupPlayerHandleByHandle }
function DScriptGetGroupPlayerHandleByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := GroupObjToScriptHandle(Group.GetPlayer)
  else
    Result := 0;
end;
{ @end $662A8C }

{ @routine $662AB4 DScriptGetGroupBoolValueByHandle }
function DScriptGetGroupBoolValueByHandle(grhandle: Integer; const key: AnsiString): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetBoolValue(key)
  else
    Result := False;
end;
{ @end $662AB4 }

{ @routine $662ADC DScriptSetGroupBoolValueByHandle }
procedure DScriptSetGroupBoolValueByHandle(grhandle: Integer; const key: AnsiString; value: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetBoolValue(key, value);
end;
{ @end $662ADC }

{ @routine $662B04 DScriptSetGroupValueIndByHandle }
procedure DScriptSetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetValueByInd(index, value);
end;
{ @end $662B04 }

{ @routine $662B2C DScriptGetGroupValueIndByHandle }
function DScriptGetGroupValueIndByHandle(grhandle: Integer; index: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetValueByInd(index);
end;
{ @end $662B2C }

{ @routine $662B58 DScriptGetGroupIntValueIndByHandle }
function DScriptGetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetIntValueByInd(index)
  else
    Result := 0;
end;
{ @end $662B58 }

{ @routine $662B80 DScriptSetGroupIntValueIndByHandle }
procedure DScriptSetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetIntValueByInd(index, value);
end;
{ @end $662B80 }

{ @routine $662BA8 DScriptGetGroupFloatValueIndByHandle }
function DScriptGetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetFloatValueByInd(index);
end;
{ @end $662BA8 }

{ @routine $662BD4 DScriptSetGroupFloatValueIndByHandle }
procedure DScriptSetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetFloatValueByInd(index, value);
end;
{ @end $662BD4 }

{ @routine $662BFC DScriptGetGroupBoolValueIndByHandle }
function DScriptGetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetBoolValueByInd(index);
end;
{ @end $662BFC }

{ @routine $662C28 DScriptSetGroupBoolValueIndByHandle }
procedure DScriptSetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetBoolValueByInd(index, value);
end;
{ @end $662C28 }

{ @routine $662C50 DScriptGetGroupKeyNameIndByHandle }
function DScriptGetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetNameByInd(index);
end;
{ @end $662C50 }

{ @routine $662C7C DScriptSetGroupKeyNameIndByHandle }
procedure DScriptSetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetNameByInd(index, name);
end;
{ @end $662C7C }

{ @routine $662CA4 DScriptSetGroupCollidedStateNameByHandle }
procedure DScriptSetGroupCollidedStateNameByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
  State: AnsiString;
begin
  State := statename;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).SetCollidedStateName(State);
end;
{ @end $662CA4 }

{ @routine $662D24 DScriptSetGroupUncollidedStateNameByHandle }
procedure DScriptSetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
  State: AnsiString;
begin
  State := statename;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).SetUncollidedStateName(State);
end;
{ @end $662D24 }

{ @routine $662DA4 DScriptSetGroupCollisionStateNamesByHandle }
procedure DScriptSetGroupCollisionStateNamesByHandle(grhandle: Integer; const collidedstatename: AnsiString; const uncollidedstatename: AnsiString); stdcall;
var
  Group: TXGroup;
  Index: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for Index := Group.GetCountGameObjects - 1 downto 0 do
    begin
      Group.GetGameObject(Index).SetCollidedStateName(collidedstatename);
      Group.GetGameObject(Index).SetUncollidedStateName(uncollidedstatename);
    end;
end;
{ @end $662DA4 }

{ @routine $662E00 DScriptGetGroupVarsCountByHandle }
function DScriptGetGroupVarsCountByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStateMachine.GetVariablesCount
  else
    Result := 0;
end;
{ @end $662E00 }

{ @routine $662E24 DScriptSetGroupVarsCountByHandle }
procedure DScriptSetGroupVarsCountByHandle(grhandle: Integer; count: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStateMachine.SetVariablesCount(count);
end;
{ @end $662E24 }

{ @routine $662E48 DScriptSetGroupGameObjectsCurrentPointByHandle }
procedure DScriptSetGroupGameObjectsCurrentPointByHandle(grhandle: Integer; index: Integer); stdcall;
var
  Group: TXGroup;
  I, PointIndex: Integer;
begin
  PointIndex := index;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).FMoveData.SetCurrentPointIndex(PointIndex);
end;
{ @end $662E48 }

{ @routine $662E98 DScriptSetGroupGameObjectsExecuteStateByHandle }
procedure DScriptSetGroupGameObjectsExecuteStateByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  I, StateIndex: Integer;
  State: AnsiString;
begin
  State := statename;
  StateIndex := -1;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      with Group.GetGameObject(I) do
        if SameText(FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), State) then
          ExecuteStateByIndex(StateIndex)
        else
        begin
          StateIndex := FObjectData.FStateMachine.FStateMachine.IndexOfState(State);
          ExecuteStateByIndex(StateIndex);
        end;
end;
{ @end $662E98 }

{ @routine $662F74 DScriptSetGroupGameObjectsExecuteStateByCollideTagByHandle }
procedure DScriptSetGroupGameObjectsExecuteStateByCollideTagByHandle(grhandle: Integer; atag: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  I, StateIndex: Integer;
  State: AnsiString;
begin
  State := statename;
  StateIndex := -1;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      with Group.GetGameObject(I) do
        if FCollidedTag = atag then
        begin
          if SameText(FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), State) then
            ExecuteStateByIndex(StateIndex)
          else
          begin
            StateIndex := FObjectData.FStateMachine.FStateMachine.IndexOfState(State);
            ExecuteStateByIndex(StateIndex);
          end;
        end;
end;
{ @end $662F74 }

{ @routine $66305C DScriptSetGroupGameObjectsDelayExecuteStateByHandle }
procedure DScriptSetGroupGameObjectsDelayExecuteStateByHandle(grhandle: Integer; const statename: AnsiString; aoffset, anoise, ainc: Single); stdcall;
var
  Group: TXGroup;
  Player: TXPlayer;
  StateIndex, Row, Col: Integer;
  Obj: TXGameObject;
  RowDelay, Delay: Single;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    StateIndex := -1;
    RowDelay := (Group.GameObjectsGrid.Height - 1) * ainc + aoffset;
    Player := TXPlayer(Group.GetPlayer);
    if Group.CircularBuilded then
    begin
      for Col := Group.GetCountGameObjects - 1 downto 0 do
      begin
        Player.RandomFunc;
        Delay := Player.GetRandomValue * anoise;
        with Group.GetGameObject(Col) do
        begin
          if not SameText(FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), statename) then
            StateIndex := FObjectData.FStateMachine.FStateMachine.IndexOfState(statename);
          if StateIndex <> FScheduledState - 1 then DelayExecuteStateByIndex(StateIndex, Delay);
        end;
      end;
    end
    else if Group.FFinalReflected then
    begin
      for Row := 0 to Group.GameObjectsGrid.Height - 1 do
      begin
        for Col := 0 to Group.GameObjectsGrid.Width - 1 do
        begin
          Obj := Group.GameObjectsGrid.GetGameObject(Row, Col);
          if Obj = nil then Continue;
          Player.RandomFunc;
          Delay := Player.GetRandomValue * anoise - anoise / 2 + RowDelay;
          if not SameText(Obj.FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), statename) then
            StateIndex := Obj.FObjectData.FStateMachine.FStateMachine.IndexOfState(statename);
          if StateIndex <> Obj.FScheduledState - 1 then Obj.DelayExecuteStateByIndex(StateIndex, Delay);
        end;
        RowDelay := RowDelay - ainc;
      end;
    end
    else
      for Row := Group.GameObjectsGrid.Height - 1 downto 0 do
      begin
        for Col := Group.GameObjectsGrid.Width - 1 downto 0 do
        begin
          Obj := Group.GameObjectsGrid.GetGameObject(Row, Col);
          if Obj = nil then Continue;
          Player.RandomFunc;
          Delay := Player.GetRandomValue * anoise - anoise / 2 + RowDelay;
          if not SameText(Obj.FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), statename) then
            StateIndex := Obj.FObjectData.FStateMachine.FStateMachine.IndexOfState(statename);
          if StateIndex <> Obj.FScheduledState - 1 then Obj.DelayExecuteStateByIndex(StateIndex, Delay);
        end;
        RowDelay := RowDelay - ainc;
      end;
  end;
end;
{ @end $66305C }

{ @routine $663368 DScriptSetGroupGameObjectsTrackPointClearByHandle }
procedure DScriptSetGroupGameObjectsTrackPointClearByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).FMoveData.ClearPoints;
end;
{ @end $663368 }

{ @routine $6633B0 DScriptSetGroupGameObjectsSwitchToStateByHandle }
procedure DScriptSetGroupGameObjectsSwitchToStateByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
  State: AnsiString;
begin
  State := statename;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).SwitchToState(State);
end;
{ @end $6633B0 }

{ @routine $663430 DScriptSetGroupGameObjectsIntValueByHandle }
procedure DScriptSetGroupGameObjectsIntValueByHandle(grhandle: Integer; const key: AnsiString; value: Integer); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).GetStateMachine.SetIntValue(key, value);
end;
{ @end $663430 }

{ @routine $663480 DScriptSetGroupGameObjectsFloatValueByHandle }
procedure DScriptSetGroupGameObjectsFloatValueByHandle(grhandle: Integer; const key: AnsiString; value: Single); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).GetStateMachine.SetFloatValue(key, value);
end;
{ @end $663480 }

{ @routine $6634D0 DScriptSetGroupGameObjectsBoolValueByHandle }
procedure DScriptSetGroupGameObjectsBoolValueByHandle(grhandle: Integer; const key: AnsiString; value: Boolean); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).GetStateMachine.SetBoolValue(key, value);
end;
{ @end $6634D0 }

{ @routine $663520 DScriptSetGroupGameObjectsValueByHandle }
procedure DScriptSetGroupGameObjectsValueByHandle(grhandle: Integer; const key: AnsiString; const value: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).GetStateMachine.SetValue(key, value);
end;
{ @end $663520 }

{ @routine $663570 DScriptSetGroupGameObjectsIntValueIndByHandle }
procedure DScriptSetGroupGameObjectsIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).GetStateMachine.SetIntValueByInd(index, value);
end;
{ @end $663570 }

{ @routine $6635C0 DScriptSetGroupGameObjectsFloatValueIndByHandle }
procedure DScriptSetGroupGameObjectsFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Single); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).GetStateMachine.SetFloatValueByInd(index, value);
end;
{ @end $6635C0 }

{ @routine $663610 DScriptSetGroupGameObjectsValueIndByHandle }
procedure DScriptSetGroupGameObjectsValueIndByHandle(grhandle: Integer; index: Integer; const value: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).GetStateMachine.SetValueByInd(index, value);
end;
{ @end $663610 }

{ @routine $663660 DScriptSetGroupGameObjectsBoolValueIndByHandle }
procedure DScriptSetGroupGameObjectsBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      Group.GetGameObject(I).GetStateMachine.SetBoolValueByInd(index, value);
end;
{ @end $663660 }

{ @routine $6636B0 DScriptSetGroupGameObjectsExecuteStateResetTrackPointByHandle }
procedure DScriptSetGroupGameObjectsExecuteStateResetTrackPointByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
    begin
      Group.GetGameObject(I).FMoveData.SetCurrentPointIndex(0);
      Group.GetGameObject(I).ExecuteState(statename);
      Group.GetGameObject(I).FMoveData.ClearPoints;
    end;
end;
{ @end $6636B0 }

{ @routine $663724 DScriptGetGroupNameByHandle }
function DScriptGetGroupNameByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GroupName
  else
    Result := '';
end;
{ @end $663724 }

{ @routine $663758 DScriptGetGroupStringTagByHandle }
function DScriptGetGroupStringTagByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStringTag
  else
    Result := '';
end;
{ @end $663758 }

{ @routine $663790 DScriptSetGroupStringTagByHandle }
procedure DScriptSetGroupStringTagByHandle(grhandle: Integer; const tag: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStringTag := tag;
end;
{ @end $663790 }

{ @routine $6637BC DScriptSetMinMaxGridCols }
procedure DScriptSetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Group.GameObjectsGrid.MinimumColumns := mincol;
    Group.GameObjectsGrid.MaximumColumns := maxcol;
  end;
end;
{ @end $6637BC }

{ @routine $6637E4 DScriptGetMinMaxGridCols }
procedure DScriptGetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    mincol := Group.GameObjectsGrid.MinimumColumns;
    maxcol := Group.GameObjectsGrid.MaximumColumns;
  end;
end;
{ @end $6637E4 }

{ @routine $663814 DScriptSetGroupNameByHandle }
procedure DScriptSetGroupNameByHandle(grhandle: Integer; const name: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GroupName := name;
end;
{ @end $663814 }

{ @routine $66383C DScriptGetGroupIndexByHandle }
function DScriptGetGroupIndexByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.Index
  else
    Result := 0;
end;
{ @end $66383C }

{ @routine $663860 DScriptGetGroupEnemyGRHandleInAreaByHandle }
function DScriptGetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Single; y: Single; width: Single; height: Single): Integer; stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Result := 0;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Group.GetNearestObjectsInArea(x, y, width, height);
    for I := 0 to Group.CountNearestObjects - 1 do
      {$IFDEF LINUX}
      if IsValidObject(Group.GetNearestObject(I), TXGameObject) and
      {$ELSE}
      if (Group.GetNearestObject(I) is TXGameObject) and
      {$ENDIF}
        (TXGameObject(Group.GetNearestObject(I)).FGroup <> nil) and
        TXGroup(TXGameObject(Group.GetNearestObject(I)).FGroup).Enabled and
        TXPlayer(Group.GetPlayer).IsEnemyPlayer(TXPlayer(TXGameObject(Group.GetNearestObject(I)).FOwnerPlayer)) then
      begin
        Result := GetScriptHandleByGroup(TXGroup(TXGameObject(Group.GetNearestObject(I)).FGroup));
        Break;
      end;
  end;
end;
{ @end $663860 }

{ @routine $663934 DScriptGetGroupFriendGRHandleInAreaByHandle }
function DScriptGetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Single; y: Single; width: Single; height: Single): Integer; stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Result := 0;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Group.GetNearestObjectsInArea(x, y, width, height);
    for I := 0 to Group.CountNearestObjects - 1 do
      {$IFDEF LINUX}
      if IsValidObject(Group.GetNearestObject(I), TXGameObject) and
      {$ELSE}
      if (Group.GetNearestObject(I) is TXGameObject) and
      {$ENDIF}
        (TXGameObject(Group.GetNearestObject(I)).FGroup <> nil) and
        ((TXPlayer(Group.GetPlayer) = TXGameObject(Group.GetNearestObject(I)).FOwnerPlayer) or
          TXPlayer(Group.GetPlayer).IsFriendPlayer(TXPlayer(TXGameObject(Group.GetNearestObject(I)).FOwnerPlayer))) then
      begin
        Result := GetScriptHandleByGroup(TXGroup(TXGameObject(Group.GetNearestObject(I)).FGroup));
        Break;
      end;
  end;
end;
{ @end $663934 }

{ @routine $663A14 DScriptSetGroupCollisionDetectionByHandle }
procedure DScriptSetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection: Boolean); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    for I := Group.GetCountGameObjects - 1 downto 0 do
      TXSpaceChild(Group.GetGameObject(I).FSpatialData).SetCollisionDetectionNoCollide(collisiondetection);
end;
{ @end $663A14 }

{ @routine $663A64 DScriptGroupGetAngleViaCentralDirectionByHandle }
function DScriptGroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetAngleViaCentralDirection
  else
    Result := 0;
end;
{ @end $663A64 }

{ @routine $663A94 DScriptGroupGetInvertAngleViaCentralDirectionByHandle }
function DScriptGroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetInvertAngleViaDirection
  else
    Result := 180.0;
end;
{ @end $663A94 }

{ @routine $663AC4 DScriptGroupGetAngleToGroup }
function DScriptGroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
    Result := Group.GetAngleToGroup(Other)
  else
    Result := 0;
end;
{ @end $663AC4 }

{ @routine $663B0C DScriptGroupInvertTurnPositionToGroupByHandle }
procedure DScriptGroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Single; time: Single; var posx: Single; var posz: Single); stdcall;
var
  Group, Target: TXGroup;
  Point, Opposite: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Target := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Target <> nil) then
  begin
    Target.FastCalcCentralPosition;
    Opposite := VectorNegate(VectorNormalize(Target.Direction));
    Point := Group.GetTurnPosition(Opposite, speed, time);
    posx := Point[0];
    posz := Point[2];
  end
  else
  begin
    posx := 0;
    posz := 0;
  end;
end;
{ @end $663B0C }

{ @routine $663B94 DScriptGroupTurnPositionToGroupByHandle }
procedure DScriptGroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Single; time: Single; var posx: Single; var posz: Single); stdcall;
var
  Group, Target: TXGroup;
  Point, Direction: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Target := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Target <> nil) then
  begin
    Target.FastCalcCentralPosition;
    Direction := VectorNormalize(Target.Direction);
    Point := Group.GetTurnPosition(Direction, speed, time);
    posx := Point[0];
    posz := Point[2];
  end
  else
  begin
    posx := 0;
    posz := 0;
  end;
end;
{ @end $663B94 }

{ @routine $663C10 DScriptGroupCalcEnemyGroupDataByHandle }
procedure DScriptGroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.CalcEnemyGroupData(maxdist);
end;
{ @end $663C10 }

{ @routine $663C30 DScriptGetGroupCountOfEnemyGroupByHandle }
function DScriptGetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.CountOfEnemyGroup
  else
    Result := 0;
end;
{ @end $663C30 }

{ @routine $663C54 DScriptGetGroupEnemyGroupDataHandleByHandle }
function DScriptGetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := GetScriptHandleByGroup(Group.GetEnemyGroupHandle(index))
  else
    Result := 0;
end;
{ @end $663C54 }

{ @routine $663C84 DScriptGetGroupEnemyGroupDataDistByHandle }
function DScriptGetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetEnemyGroupDist(index)
  else
    Result := 0;
end;
{ @end $663C84 }

{ @routine $663CB4 DScriptGetGroupEnemyGroupDataMyRQByHandle }
function DScriptGetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := Ord(Group.GetEnemyGroupMyRQ(index))
  else Result := 0;
end;
{ @end $663CB4 }

{ @routine $663CE4 DScriptGetGroupEnemyGroupDataHisRQByHandle }
function DScriptGetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := Ord(Group.GetEnemyGroupHisRQ(index))
  else Result := 0;
end;
{ @end $663CE4 }

{ @routine $663D14 DScriptGroupCalcFriendGroupDataByHandle }
procedure DScriptGroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.CalcFriendGroupData(maxdist);
end;
{ @end $663D14 }

{ @routine $663D34 DScriptGetGroupCountOfFriendGroupByHandle }
function DScriptGetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.CountOfFriendGroup
  else
    Result := 0;
end;
{ @end $663D34 }

{ @routine $663D58 DScriptGetGroupFriendGroupDataHandleByHandle }
function DScriptGetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := GetScriptHandleByGroup(Group.GetFriendGroupHandle(index))
  else
    Result := 0;
end;
{ @end $663D58 }

{ @routine $663D88 DScriptGetGroupFriendGroupDataDistByHandle }
function DScriptGetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetFriendGroupDist(index)
  else
    Result := 0;
end;
{ @end $663D88 }

{ @routine $663DB8 DScriptGetGroupFriendGroupDataMyRQByHandle }
function DScriptGetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := Ord(Group.GetFriendGroupMyRQ(index))
  else Result := 0;
end;
{ @end $663DB8 }

{ @routine $663DE8 DScriptGetGroupFriendGroupDataHisRQByHandle }
function DScriptGetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := Ord(Group.GetFriendGroupHisRQ(index))
  else Result := 0;
end;
{ @end $663DE8 }

{ @routine $663E18 DScriptSetGroupVisibleByHandle }
procedure DScriptSetGroupVisibleByHandle(grhandle: Integer; visible: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetVisible(visible);
end;
{ @end $663E18 }

{ @routine $663E38 DScriptGetGroupVisibleByHandle }
function DScriptGetGroupVisibleByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FVisible
  else
    Result := False;
end;
{ @end $663E38 }

{ @routine $663E5C DScriptGetGroupDirectPathToGroup }
function DScriptGetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
    Result := Group.GetDirectPathToGroup(Other)
  else
    Result := False;
end;
{ @end $663E5C }

{ @routine $663E98 DScriptGetGroupFastDistanceToGroupByHandle }
function DScriptGetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
  OtherGroup: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  OtherGroup := DMScript.GetGroupByHandle(togrhandle);
  if Group <> nil then
  begin
    if (OtherGroup <> nil) then
    begin
      Result := Group.GetFastDistance(OtherGroup);
      Exit;
    end;
  end;
  Result := 3.4e38;
end;
{ @end $663E98 }

{ @routine $663EE0 DScriptGetGroupFriendGroupBetweenGroupByHandle }
function DScriptGetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
  Found: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
    begin
      Found := Group.GetFriendGroupBetweenGroup(Other);
      if Found <> nil then
      Result := GetScriptHandleByGroup(Found)
    else
      Result := 0;
    end
  else
    Result := 0;
end;
{ @end $663EE0 }

{ @routine $663F28 DScriptGetGroupFriendGroupBetweenGroupLineByHandle }
function DScriptGetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
  Found: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
    begin
      Found := Group.GetFriendGroupBetweenGroupLine(Other);
      if Found <> nil then
      Result := GetScriptHandleByGroup(Found)
    else
      Result := 0;
    end
  else
    Result := 0;
end;
{ @end $663F28 }

{ @routine $663F70 DScriptGetGroupFriendGroupBetweenGroupInMyFOVByHandle }
function DScriptGetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; aFOV: Single): Integer; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
  Found: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
    begin
      Found := Group.GetFriendGroupBetweenGroupInMyFOV(Other, aFOV);
      if Found <> nil then
      Result := GetScriptHandleByGroup(Found)
    else
      Result := 0;
    end
  else
    Result := 0;
end;
{ @end $663F70 }

{ @routine $663FBC DScriptGetEnemyGroupBetweenGroupByHandle }
function DScriptGetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
  Found: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
    begin
      Found := Group.GetEnemyGroupBetweenGroup(Other);
      if Found <> nil then
      Result := GetScriptHandleByGroup(Found)
    else
      Result := 0;
    end
  else
    Result := 0;
end;
{ @end $663FBC }

{ @routine $664004 DScriptGetEnemyGroupBetweenGroupLineByHandle }
function DScriptGetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
  Found: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
    begin
      Found := Group.GetEnemyGroupBetweenGroupLine(Other);
      if Found <> nil then
      Result := GetScriptHandleByGroup(Found)
    else
      Result := 0;
    end
  else
    Result := 0;
end;
{ @end $664004 }

{ @routine $66404C DScriptGetEnemyGroupBetweenGroupInMyFOVByHandle }
function DScriptGetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; afov: Single): Integer; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
  Found: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
    begin
      Found := Group.GetEnemyGroupBetweenGroupInMyFOV(Other, afov);
      if Found <> nil then
      Result := GetScriptHandleByGroup(Found)
    else
      Result := 0;
    end
  else
    Result := 0;
end;
{ @end $66404C }

{ @routine $664098 DScriptGetGroupBetweenCoordsHandle }
function DScriptGetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz: Single): Integer; stdcall;
var
  Group: TXGroup;
  UnusedStart, UnusedFinish: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := GetScriptHandleByGroup(Group.GetGroupBetweenGroupCoord(AffineVectorMake(startx, 0, startz), AffineVectorMake(endx, 0, endz)))
  else Result := 0;
end;
{ @end $664098 }

{ @routine $6640F4 DScriptGetGroupMinDistIndexToEnemyGroupByHandle }
function DScriptGetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.MinDistIndexToEnemyGroup
  else
    Result := 0;
end;
{ @end $6640F4 }

{ @routine $664118 DScriptGetGroupMinDistToEnemyGroupByHandle }
function DScriptGetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetMinDistToEnemyGroup
  else
    Result := 0;
end;
{ @end $664118 }

{ @routine $664148 DScriptGetGroupMinDistHandleToEnemyGroupByHandle }
function DScriptGetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := GetScriptHandleByGroup(Group.GetMinDistHandleToEnemyGroup)
  else
    Result := 0;
end;
{ @end $664148 }

{ @routine $664174 DScriptGetGroupMinDistIndexToFriendGroupByHandle }
function DScriptGetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.MinDistIndexToFriendGroup
  else
    Result := 0;
end;
{ @end $664174 }

{ @routine $664198 DScriptGetGroupMinDistToFriendGroupByHandle }
function DScriptGetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetMinDistToFriendGroup
  else
    Result := 0;
end;
{ @end $664198 }

{ @routine $6641C8 DScriptGetGroupMinDistHandleToFriendGroupByHandle }
function DScriptGetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := GetScriptHandleByGroup(Group.GetMinDistHandleToFriendGroup)
  else
    Result := 0;
end;
{ @end $6641C8 }

{ @routine $6641F4 DScriptGetGroupGridChangedByHandle }
function DScriptGetGroupGridChangedByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.GetGridChanged
  else
    Result := False;
end;
{ @end $6641F4 }

{ @routine $664218 DScriptGroupGetCenterFirstRowByHandle }
procedure DScriptGroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall;
var
  Group: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Point := Group.GetCenterFirstRow;
      x := Point[0];
      z := Point[2];
    end
  else
    begin
      x := 0;
      z := 0;
    end;
end;
{ @end $664218 }

{ @routine $664264 DScriptGroupGetCenterLastRowByHandle }
procedure DScriptGroupGetCenterLastRowByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall;
var
  Group: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Point := Group.GetCenterLastRow;
      x := Point[0];
      z := Point[2];
    end
  else
    begin
      x := 0;
      z := 0;
    end;
end;
{ @end $664264 }

{ @routine $6642B0 DScriptGroupGetCenterFirstColByHandle }
procedure DScriptGroupGetCenterFirstColByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall;
var
  Group: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Point := Group.GetCenterFirstCol;
      x := Point[0];
      z := Point[2];
    end
  else
    begin
      x := 0;
      z := 0;
    end;
end;
{ @end $6642B0 }

{ @routine $6642FC DScriptGroupGetCenterLastColByHandle }
procedure DScriptGroupGetCenterLastColByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall;
var
  Group: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Point := Group.GetCenterLastCol;
      x := Point[0];
      z := Point[2];
    end
  else
    begin
      x := 0;
      z := 0;
    end;
end;
{ @end $6642FC }

{ @routine $664348 DScriptGetGroupInFrontOfGroupByHandle }
function DScriptGetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
  Other: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
    Result := Group.GetInFrontOfGroup(Other)
  else
    Result := False;
end;
{ @end $664348 }

{ @routine $664384 DScriptGetGroupFriendCountInQuarterByHandle }
function DScriptGetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetFriendCountInQuarter(dist, TXRelativeQuarter(rq))
  else
    Result := 0;
end;
{ @end $664384 }

{ @routine $6643AC DScriptGetGroupEnemyCountInQuarterByHandle }
function DScriptGetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetEnemyCountInQuarter(dist, TXRelativeQuarter(rq))
  else
    Result := 0;
end;
{ @end $6643AC }

{ @routine $6643D4 DScriptGetGroupNearestFriendIndexInQuarterByHandle }
function DScriptGetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetNearestFriendIndexInQuarter(dist, TXRelativeQuarter(rq))
  else
    Result := -1;
end;
{ @end $6643D4 }

{ @routine $6643FC DScriptGetGroupNearestEnemyIndexInQuarterByHandle }
function DScriptGetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetNearestEnemyIndexInQuarter(dist, TXRelativeQuarter(rq))
  else
    Result := -1;
end;
{ @end $6643FC }

{ @routine $664424 DScriptGetGroupNearestFriendIndexInDistByHandle }
function DScriptGetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Single): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetNearestFriendIndexInDist(dist)
  else
    Result := -1;
end;
{ @end $664424 }

{ @routine $66444C DScriptGetGroupNearestEnemyIndexInDistByHandle }
function DScriptGetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Single): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetNearestEnemyIndexInDist(dist)
  else
    Result := -1;
end;
{ @end $66444C }

{ @routine $664474 DScriptGetGroupExistFriendInDistByHandle }
function DScriptGetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Single): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetExistFriendInDist(dist)
  else
    Result := False;
end;
{ @end $664474 }

{ @routine $664498 DScriptGetGroupExistEnemyInDistByHandle }
function DScriptGetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Single): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetExistEnemyInDist(dist)
  else
    Result := False;
end;
{ @end $664498 }

{ @routine $6644BC DScriptGetGroupExistFriendInQuarterByHandle }
function DScriptGetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetExistFriendInQuarter(dist, TXRelativeQuarter(rq))
  else
    Result := False;
end;
{ @end $6644BC }

{ @routine $6644E4 DScriptGetGroupExistEnemyInQuarterByHandle }
function DScriptGetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Single; rq: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetExistEnemyInQuarter(dist, TXRelativeQuarter(rq))
  else
    Result := False;
end;
{ @end $6644E4 }

{ @routine $66450C DScriptGetGroupNearestEnemyIndexInFrontByHandle }
function DScriptGetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Single): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetNearestEnemyIndexInFront(dist)
  else
    Result := -1;
end;
{ @end $66450C }

{ @routine $664534 DScriptSetGroupHDefragHoleMode }
procedure DScriptSetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    if mode = True then
      Group.GameObjectsGrid.LayoutChanges := Group.GameObjectsGrid.LayoutChanges + [gdmHoleHorizontal]
    else
      Group.GameObjectsGrid.LayoutChanges := Group.GameObjectsGrid.LayoutChanges - [gdmHoleHorizontal];
end;
{ @end $664534 }

{ @routine $664580 DScriptSetGroupVDefragHoleMode }
procedure DScriptSetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    if mode = True then
      Group.GameObjectsGrid.LayoutChanges := Group.GameObjectsGrid.LayoutChanges + [gdmHoleVertical]
    else
      Group.GameObjectsGrid.LayoutChanges := Group.GameObjectsGrid.LayoutChanges - [gdmHoleVertical];
end;
{ @end $664580 }

{ @routine $6645CC DScriptSetGroupHDefragBalanceMode }
procedure DScriptSetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    if mode = True then
      Group.GameObjectsGrid.LayoutChanges := Group.GameObjectsGrid.LayoutChanges + [gdmBalanceHorizontal]
    else
      Group.GameObjectsGrid.LayoutChanges := Group.GameObjectsGrid.LayoutChanges - [gdmBalanceHorizontal];
end;
{ @end $6645CC }

{ @routine $664618 DScriptSetGroupVDefragBalanceMode }
procedure DScriptSetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    if mode = True then
      Group.GameObjectsGrid.LayoutChanges := Group.GameObjectsGrid.LayoutChanges + [gdmBalanceVertical]
    else
      Group.GameObjectsGrid.LayoutChanges := Group.GameObjectsGrid.LayoutChanges - [gdmBalanceVertical];
end;
{ @end $664618 }

{ @routine $664664 DScriptGetGroupDefragHoleModes }
procedure DScriptGetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    h := gdmHoleHorizontal in Group.GameObjectsGrid.LayoutChanges;
    v := gdmHoleVertical in Group.GameObjectsGrid.LayoutChanges;
  end
  else
  begin
    h := False;
    v := False;
  end;
end;
{ @end $664664 }

{ @routine $6646A8 DScriptGetGroupDefragBalanceModes }
procedure DScriptGetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    h := gdmBalanceHorizontal in Group.GameObjectsGrid.LayoutChanges;
    v := gdmBalanceVertical in Group.GameObjectsGrid.LayoutChanges;
  end
  else
  begin
    h := False;
    v := False;
  end;
end;
{ @end $6646A8 }

{ @routine $6646EC DScriptGetGroupMaxHoleHorizontal }
function DScriptGetGroupMaxHoleHorizontal(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.GetMaxHoleHorizontal
  else
    Result := 0;
end;
{ @end $6646EC }

{ @routine $664710 DScriptGetGroupMaxHoleVertical }
function DScriptGetGroupMaxHoleVertical(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.GetMaxHoleVertical
  else
    Result := 0;
end;
{ @end $664710 }

{ @routine $664734 DScriptGetGroupMaxUnbalanceHorizontal }
function DScriptGetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.GetMaxUnbalanceHorizontal
  else
    Result := 0;
end;
{ @end $664734 }

{ @routine $664758 DScriptGetGroupMaxUnbalanceVertical }
function DScriptGetGroupMaxUnbalanceVertical(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.GetMaxUnbalanceVertical
  else
    Result := 0;
end;
{ @end $664758 }

{ @routine $66477C DScriptGetGroupEvadeFromGroupByHandle }
procedure DScriptGetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer; maxevadedist: Single; var x: Single; var z: Single); stdcall;
var
  Group, Other: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(fromgrhandle);
  if (Group <> nil) and (Other <> nil) then
  begin
    Point := Group.GetEvadeFromGroup(Other, maxevadedist);
    x := Point[0];
    z := Point[2];
  end
  else
  begin
    x := 0;
    z := 0;
  end;
end;
{ @end $66477C }

{ @routine $6647E0 DScriptGetGroupAdditingModeByHandle }
function DScriptGetGroupAdditingModeByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FAdditingMode;
end;
{ @end $6647E0 }

{ @routine $664804 DScriptSetGroupAdditingModeByHandle }
procedure DScriptSetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FAdditingMode := additingmode;
end;
{ @end $664804 }

{ @routine $664828 DScriptGetGroupNearestEnemyIndexInMyFrontByHandle }
function DScriptGetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Single): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetNearestEnemyIndexInMyFront(dist)
  else
    Result := -1;
end;
{ @end $664828 }

{ @routine $664850 DScriptGetGroupComeToGroupByHandle }
procedure DScriptGetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Single; var x: Single; var z: Single); stdcall;
var
  Group, Other: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
  begin
    Point := Group.GetComeToGroup(Other, maxcomedist);
    x := Point[0];
    z := Point[2];
  end;
end;
{ @end $664850 }

{ @routine $6648A8 DScriptGetGroupComeToGroupNoTestByHandle }
procedure DScriptGetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Single; var x: Single; var z: Single); stdcall;
var
  Group, Other: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(togrhandle);
  if (Group <> nil) and (Other <> nil) then
  begin
    Point := Group.GetComeToGroupNoTest(Other, maxcomedist);
    x := Point[0];
    z := Point[2];
  end;
end;
{ @end $6648A8 }

{ @routine $664900 DScriptGetGroupCCDirToPosByHandle }
function DScriptGetGroupCCDirToPosByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FCCDirToPos
  else
    Result := True;
end;
{ @end $664900 }

{ @routine $664924 DScriptSetGroupCCDirToPosByHandle }
procedure DScriptSetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FCCDirToPos := ccdirtopos;
end;
{ @end $664924 }

{ @routine $664948 DScriptGetGroupMovementGameObjectsCountByHandle }
function DScriptGetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.MovementGameObjects
  else
    Result := 0;
end;
{ @end $664948 }

{ @routine $66496C DScriptGetGroupPositionChangedByHandle }
function DScriptGetGroupPositionChangedByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FPositionChanged
  else
    Result := True;
end;
{ @end $66496C }

{ @routine $664990 DScriptGetGroupCenterDirectionByHandle }
procedure DScriptGetGroupCenterDirectionByHandle(grhandle: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    x := Group.Direction[0];
    y := Group.Direction[1];
    z := Group.Direction[2];
  end
  else
  begin
    x := 1;
    y := 0;
    z := 0;
  end;
end;
{ @end $664990 }

{ @routine $6649D8 DScriptSetGroupTagControlByHandle }
procedure DScriptSetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.TagControl := tagcontrol;
end;
{ @end $6649D8 }

{ @routine $6649F8 DScriptGetGroupTagControlByHandle }
function DScriptGetGroupTagControlByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.TagControl;
end;
{ @end $6649F8 }

{ @routine $664A18 DScriptGetGroupArmyIndexByHandle }
function DScriptGetGroupArmyIndexByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.ArmyIndex
  else
    Result := -1;
end;
{ @end $664A18 }

{ @routine $664A3C DScriptSetGroupCancelCollectingByHandle }
procedure DScriptSetGroupCancelCollectingByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.CancelCollecting;
end;
{ @end $664A3C }

{ @routine $664A5C DScriptSetGroupOnStateCollectingPointReachedByHandle }
procedure DScriptSetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const state: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FOnStateCollectingPointReached := state;
end;
{ @end $664A5C }

{ @routine $664A88 DScriptSetGroupStretchBrushMatName }
procedure DScriptSetGroupStretchBrushMatName(grhandle: Integer; const matname: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    if DMScript.FProject.RenderTree.FStretchBrush.FMaterialLibrary = nil then
      Group.FStretchMatIndex := -1
    else
      Group.FStretchMatIndex := DMScript.FProject.RenderTree.FStretchBrush.FMaterialLibrary.GetLibMaterialIndex(matname);
end;
{ @end $664A88 }

{ @routine $664AF4 DScriptGetGroupStretchBrushMatName }
function DScriptGetGroupStretchBrushMatName(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    if DMScript.FProject.RenderTree.FStretchBrush.FMaterialLibrary = nil then
      Result := ''
    else
      Result := DMScript.FProject.RenderTree.FStretchBrush.FMaterialLibrary.GetLibMaterialName(Group.FStretchMatIndex)
  else Result := '';
end;
{ @end $664AF4 }

{ @routine $664B6C DScriptGetGroupDirectVisibleGroupByHandle }
function DScriptGetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer; offset: Single; priority: Integer): Boolean; stdcall;
var
  Group, Other: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle1);
  Other := DMScript.GetGroupByHandle(grhandle2);
  if (Group <> nil) and (Other <> nil) then Result := Group.DirectVisibleGroup(Other, offset, priority)
  else Result := False;
end;
{ @end $664B6C }

{ @routine $664BAC DScriptGetGroupCheckLineToGroup }
function DScriptGetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority: Integer): Boolean; stdcall;
var
  Group, Other: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle1);
  Other := DMScript.GetGroupByHandle(grhandle2);
  if (Group <> nil) and (Other <> nil) then Result := Group.CheckLineToGroup(Other, priority)
  else Result := False;
end;
{ @end $664BAC }

{ @routine $664BEC DScriptSetGroupFlagmanHandleByHandle }
procedure DScriptSetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer); stdcall;
var
  Group: TXGroup;
  GameObject: TXGameObject;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  GameObject := DMScript.GetGameObjectByHandle(gohandle);
  if Group <> nil then
    Group.SetFlagman(GameObject);
end;
{ @end $664BEC }

{ @routine $664C20 DScriptGetGroupFlagmanHandleByHandle }
function DScriptGetGroupFlagmanHandleByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := GroupObjToScriptHandle(Group.Flagman)
  else
    Result := 0;
end;
{ @end $664C20 }

{ @routine $664C44 DScriptGetGroupsListInArea }
procedure DScriptGetGroupsListInArea(x: Single; y: Single; width: Single; height: Single); stdcall;
begin
  DMScript.FGroupList.Clear;
  DMScript.FProject.GetSpacePartition.GetGroupInArea(x - width / 2.0, y - height / 2.0, width / 2.0 + x,
    height / 2.0 + y, DMScript.FGroupList, nil);
end;
{ @end $664C44 }

{ @routine $664CC8 DScriptGetGroupsListCount }
function DScriptGetGroupsListCount: Integer; stdcall;
begin
  Result := DMScript.FGroupList.Count;
end;
{ @end $664CC8 }

{ @routine $664CD4 DScriptGetGroupsListGroupHandleByIndex }
function DScriptGetGroupsListGroupHandleByIndex(aindex: Integer): Integer; stdcall;
begin
  if (aindex >= 0) and (aindex < DMScript.FGroupList.Count) then
    Result := GetScriptHandleByGroup(TXGroup(DMScript.FGroupList.Get(aindex)))
  else
    Result := 0;
end;
{ @end $664CD4 }

{ @routine $664D0C DScriptGetGroupIntersectionKoefByHandle }
function DScriptGetGroupIntersectionKoefByHandle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.IntersectionKoef
  else
    Result := 0;
end;
{ @end $664D0C }

{ @routine $664D3C DScriptSetGroupIntersectionKoefByHandle }
procedure DScriptSetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.IntersectionKoef := akoef;
end;
{ @end $664D3C }

{ @routine $664D60 DScriptGroupExecuteStateForCirclesByHandle }
procedure DScriptGroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: AnsiString); stdcall;
var
  CurrentRing, StateIndex: Integer;
  Radius, Distance: Single;
  Group: TXGroup;
  I: Integer;
begin
  StateIndex := -1;
  Group := DMScript.GetGroupByHandle(grhandle);
  if (Group <> nil) and Group.CircularBuilded then
  begin
    Radius := Group.GetCircularRadius;
    for I := Group.GetCountGameObjects - 1 downto 0 do
      with Group.GetGameObject(I) do
      begin
        Distance := VectorDistance2D(FPosition.AsAffineVector, Group.TargetPosition);
        Distance := Distance / Group.MinY;
        CurrentRing := OSWGeometry.Round(Distance);
        if OSWGeometry.Round(Radius / Group.MinY) - 1 <= CurrentRing then
        begin
          if SameText(FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), state) then
            ExecuteStateByIndex(StateIndex)
          else
          begin
            StateIndex := FObjectData.FStateMachine.FStateMachine.IndexOfState(state);
            ExecuteStateByIndex(StateIndex);
          end;
        end;
      end;
  end;
end;
{ @end $664D60 }

{ @routine $664EA0 DScriptSetGroupExtPointsBuild }
procedure DScriptSetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FExtPointsBuild := avalue;
end;
{ @end $664EA0 }

{ @routine $664EC4 DScriptSetGroupExtPointsMinDist }
procedure DScriptSetGroupExtPointsMinDist(grhandle: Integer; avalue: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FExtPointsMinDist := avalue;
end;
{ @end $664EC4 }

{ @routine $664EE8 DScriptSetGroupExtPointsMaxDist }
procedure DScriptSetGroupExtPointsMaxDist(grhandle: Integer; avalue: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FExtPointsMaxDist := avalue;
end;
{ @end $664EE8 }

{ @routine $664F0C DScriptSetGroupExtPointsAngle }
procedure DScriptSetGroupExtPointsAngle(grhandle: Integer; avalue: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FExtPointsAngle := avalue;
end;
{ @end $664F0C }

{ @routine $664F30 DScriptGetGroupExtPointsBuild }
function DScriptGetGroupExtPointsBuild(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FExtPointsBuild
  else
    Result := False;
end;
{ @end $664F30 }

{ @routine $664F54 DScriptGetGroupExtPointsMinDist }
function DScriptGetGroupExtPointsMinDist(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FExtPointsMinDist
  else
    Result := 0;
end;
{ @end $664F54 }

{ @routine $664F84 DScriptGetGroupExtPointsMaxDist }
function DScriptGetGroupExtPointsMaxDist(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FExtPointsMaxDist
  else
    Result := 0;
end;
{ @end $664F84 }

{ @routine $664FB4 DScriptGetGroupExtPointsAngle }
function DScriptGetGroupExtPointsAngle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FExtPointsAngle
  else
    Result := 0;
end;
{ @end $664FB4 }

{ @routine $664FE4 DScriptGetGroupStretchBrushTrackMode }
function DScriptGetGroupStretchBrushTrackMode(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStretchBrushTrackMode
  else
    Result := False;
end;
{ @end $664FE4 }

{ @routine $665008 DScriptGroupAddTrackPosition }
procedure DScriptGroupAddTrackPosition(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.AddTrackPosition;
end;
{ @end $665008 }

{ @routine $665028 DScriptGroupClearTrackPosition }
procedure DScriptGroupClearTrackPosition(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.ClearTrackPositions;
end;
{ @end $665028 }

{ @routine $665048 DScriptGroupGetTrackPositionByIndex }
function DScriptGroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az: Single): Boolean; stdcall;
var
  Group: TXGroup;
  Position: TAffineVector;
begin
  ax := 0;
  az := 0;
  Result := False;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Position := NullVector;
    Result := Group.GetTrackPositionByIndex(aindex, Position);
    ax := Position[0];
    az := Position[2];
  end;
end;
{ @end $665048 }

{ @routine $6650B0 DScriptGroupGetTrackAngleByIndex }
function DScriptGroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle: Single): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Result := False;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTrackAngleByIndex(aindex, aangle)
  else
    aangle := 0;
end;
{ @end $6650B0 }

{ @routine $6650E8 DScriptGroupGetTrackColsByIndex }
function DScriptGroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Result := False;
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTrackColsByIndex(aindex, acols)
  else
    acols := 0;
end;
{ @end $6650E8 }

{ @routine $665120 DScriptGroupGetTrackPositionCount }
function DScriptGroupGetTrackPositionCount(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTrackPositionsCount
  else
    Result := 0;
end;
{ @end $665120 }

{ @routine $665144 DScriptGroupDeleteTrackByIndex }
procedure DScriptGroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.DeleteTrackPositions(aindex);
end;
{ @end $665144 }

{ @routine $665164 DScriptGetGroupIsTrackMode }
function DScriptGetGroupIsTrackMode(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetTrackPositionsCount > 0
  else
    Result := False;
end;
{ @end $665164 }

{ @routine $665190 DScriptGetGroupTrackTargetProp }
procedure DScriptGetGroupTrackTargetProp(grhandle: Integer; var ax, az: Single; var aangle: Single; var acols: Integer); stdcall;
var
  Group: TXGroup;
  Position: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    if Group.GetTrackPositionsCount > 0 then
    begin
      Group.GetTrackPositionByIndex(Group.GetTrackPositionsCount - 1, Position);
      ax := Position[0];
      az := Position[2];
      Group.GetTrackAngleByIndex(Group.GetTrackPositionsCount - 1, aangle);
      Group.GetTrackColsByIndex(Group.GetTrackPositionsCount - 1, acols);
    end
    else
    begin
      ax := Group.TargetPosition[0];
      az := Group.TargetPosition[2];
      aangle := -GetAngleBetweenVectors(VectorNegate(ZVector), Group.TargetDirection);
      acols := Group.GameObjectsGrid.Width;
    end;
  end
  else
  begin
    ax := 0;
    az := 0;
    aangle := 0;
    acols := 0;
  end;
end;
{ @end $665190 }

{ @routine $665260 DScriptGetGroupRetreatVector }
procedure DScriptGetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Single; var x, y, z: Single); stdcall;
var
  Group: TXGroup;
  Point: TAffineVector;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Point := Group.GetRetreatVector(radius, retreatdistance);
    x := Point[0];
    y := Point[1];
    z := Point[2];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;
{ @end $665260 }

{ @routine $6652C0 DScriptGroupRebuildCmds }
procedure DScriptGroupRebuildCmds(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.RebuildCmds;
end;
{ @end $6652C0 }

{ @routine $6652E0 DScriptGetGroupActionsCount }
function DScriptGetGroupActionsCount(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.ActionsCount
  else
    Result := 0;
end;
{ @end $6652E0 }

{ @routine $665304 DScriptGroupActionRemoveByIndex }
procedure DScriptGroupActionRemoveByIndex(grhandle: Integer; aaction: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.DeleteActionByIndex(aaction);
end;
{ @end $665304 }

{ @routine $665324 DScriptGroupActionsClear }
procedure DScriptGroupActionsClear(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.ClearActions;
end;
{ @end $665324 }

{ @routine $665344 DScriptGetGroupActionValueByName }
function DScriptGetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): AnsiString; stdcall;
var
  Group: TXGroup;
  Action: TXStateMachineStack;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Action := Group.ActionByIndex(aaction);
      if Action <> nil then
      Result := Action.GetValueByName(aname)
    else
      Result := '';
    end
  else
    Result := '';
end;
{ @end $665344 }

{ @routine $665390 DScriptGetGroupActionIntValueByName }
function DScriptGetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): Integer; stdcall;
begin
  Result := StrToIntDef(DScriptGetGroupActionValueByName(grhandle, aaction, aname), 0);
end;
{ @end $665390 }

{ @routine $6653EC DScriptGetGroupActionBoolValueByName }
function DScriptGetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): Boolean; stdcall;
begin
  Result := StrToBoolDef(DScriptGetGroupActionValueByName(grhandle, aaction, aname), False);
end;
{ @end $6653EC }

{ @routine $665448 DScriptGetGroupActionFloatValueByName }
function DScriptGetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): Single; stdcall;
begin
  Result := OSWUtils.StrToFloatDef(DScriptGetGroupActionValueByName(grhandle, aaction, aname), 0);
end;
{ @end $665448 }

{ @routine $6654B0 DScriptSetGroupActionValueByName }
procedure DScriptSetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString; avalue: AnsiString); stdcall;
var
  Group: TXGroup;
  Action: TXStateMachineStack;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    begin
      Action := Group.ActionByIndex(aaction);
      if Action <> nil then
      Action.SetValueByName(aname, avalue);
    end;
end;
{ @end $6654B0 }

{ @routine $665514 DScriptSetGroupActionIntValueByName }
procedure DScriptSetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString; avalue: Integer); stdcall;
begin
  DScriptSetGroupActionValueByName(grhandle, aaction, aname, IntToStr(avalue));
end;
{ @end $665514 }

{ @routine $66556C DScriptSetGroupActionBoolValueByName }
procedure DScriptSetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString; avalue: Boolean); stdcall;
begin
  DScriptSetGroupActionValueByName(grhandle, aaction, aname, BoolToStr(avalue));
end;
{ @end $66556C }

{ @routine $6655C4 DScriptSetGroupActionFloatValueByName }
procedure DScriptSetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString; avalue: Single); stdcall;
begin
  DScriptSetGroupActionValueByName(grhandle, aaction, aname, FloatToStrDot(avalue));
end;
{ @end $6655C4 }

{ @routine $665620 DScriptGetGroupEndPointsCount }
function DScriptGetGroupEndPointsCount(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
  Obj: TXGameObject;
  I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Result := 0;
    for I := 0 to Group.GetCountGameObjects - 1 do
    begin
      Obj := Group.GetGameObject(I);
      if (Obj.FMoveData.GetMovementMode = mmNone) and Obj.FMoveData.IsEndPointIndex then Result := Result + 1;
    end;
  end
  else Result := 0;
end;
{ @end $665620 }

{ @routine $6656A0 DScriptSetGroupAlignmentToFlagmanByHandle }
procedure DScriptSetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FAlignmentToFlagman := aenabled;
end;
{ @end $6656A0 }

{ @routine $6656C4 DScriptGetGroupAlignmentToFlagmanByHandle }
function DScriptGetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FAlignmentToFlagman
  else
    Result := False;
end;
{ @end $6656C4 }

{ @routine $6656E8 DScriptSetGroupCollectingIndexByHandle }
procedure DScriptSetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.SetCollectingIndex(aindex);
end;
{ @end $6656E8 }

{ @routine $665708 DScriptGetGroupCollectingIndexByHandle }
function DScriptGetGroupCollectingIndexByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FCollectingIndex
  else
    Result := 1;
end;
{ @end $665708 }

{ @routine $665730 DScriptGetGroupUnitsMinMaxDistanceByHandle }
function DScriptGetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Single): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Result := False;
  Group := DMScript.GetGroupByHandle(grhandle);
  if (Group <> nil) and (Group.FUnitMinAlign <> nil) and (Group.FUnitMaxAlign <> nil) then
  begin
    amin := Group.FUnitMinAlign.FMoveData.FGroupDistance;
    amax := Group.FUnitMaxAlign.FMoveData.FGroupDistance;
    Result := True;
  end
  else
  begin
    amin := 0;
    amax := 0;
  end;
end;
{ @end $665730 }

{ @routine $6657A0 DScriptCalcGroupUnitsMinMaxDistanceByHandle }
procedure DScriptCalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Single); stdcall;
var
  Group: TXGroup;
  I: Integer;
  MoveData: TXTrackPoint;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    for I := Group.GetCountGameObjects - 1 downto 0 do
    begin
      MoveData := Group.GetGameObject(I).FMoveData;
      if (Group.FUnitMinAlign = nil) or (Group.FUnitMinAlign.FMoveData.FGroupDistance > MoveData.FGroupDistance) then
        Group.FUnitMinAlign := Group.GetGameObject(I);
      if (Group.FUnitMaxAlign = nil) or (Group.FUnitMaxAlign.FMoveData.FGroupDistance < MoveData.FGroupDistance) then
        Group.FUnitMaxAlign := Group.GetGameObject(I);
    end;
    if Group.FUnitMinAlign = nil then
      amin := 0
    else
      amin := Group.FUnitMinAlign.FMoveData.FGroupDistance;
    if Group.FUnitMaxAlign = nil then
      amax := 0
    else
      amax := Group.FUnitMaxAlign.FMoveData.FGroupDistance;
  end
  else
  begin
    amin := 0;
    amax := 0;
  end;
end;
{ @end $6657A0 }

{ @routine $6658A0 DScriptGroupResetLastTimeFastCalcCentralPosition }
procedure DScriptGroupResetLastTimeFastCalcCentralPosition(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.ResetLastTimeFastCalcCentralPosition;
end;
{ @end $6658A0 }

{ @routine $6658C0 DScriptGroupCalcCentralDirectionByHandle }
procedure DScriptGroupCalcCentralDirectionByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.CalcCentralDirection;
end;
{ @end $6658C0 }

{ @routine $6658E0 DScriptGroupCalcCentralPositionAndDirection }
procedure DScriptGroupCalcCentralPositionAndDirection(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.CalcCentralPositionAndDirection;
end;
{ @end $6658E0 }

{ @routine $665900 DScriptGetGroupControlModeIntByHandle }
function DScriptGetGroupControlModeIntByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := Ord(TXPlayer(Group.GetPlayer).FControlModeInt) else Result := 0;
end;
{ @end $665900 }

{ @routine $66592C DScriptDoGroupProcLogic0 }
procedure DScriptDoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: AnsiString); stdcall;
var
  Group, Other: TXGroup;
  UnitObject: TXGameObject;
  StateIndex, TargetCount: Integer;
  TargetHandle, I: Integer;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  Other := DMScript.GetGroupByHandle(grattackhandle);
  if (Group <> nil) and (Other <> nil) then
  begin
    TargetCount := Other.GetCountGameObjects;
    StateIndex := -1;
    for I := 0 to Group.GetCountGameObjects - 1 do
    begin
      UnitObject := Group.GetGameObject(I);
      TargetHandle := GroupObjToScriptHandle(Other.GetGameObject(I mod TargetCount));
      if TargetHandle <> 0 then
      begin
        gIntRegister0 := TargetHandle;
        if SameText(UnitObject.FObjectData.FStateMachine.FStateMachine.StateNameByIndex(StateIndex), state) then
          UnitObject.ExecuteStateByIndex(StateIndex)
        else
        begin
          StateIndex := UnitObject.FObjectData.FStateMachine.FStateMachine.IndexOfState(state);
          UnitObject.ExecuteStateByIndex(StateIndex);
        end;
      end;
    end;
  end;
end;
{ @end $66592C }

{ @routine $665A54 DScriptGetGroupBVRayCastIntersectedByHandle }
function DScriptGetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FBVRayCastIntersected
  else
    Result := 0;
end;
{ @end $665A54 }

{ @routine $665A78 DScriptGetGroupDelayExecuteStateNameByHandle }
function DScriptGetGroupDelayExecuteStateNameByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if (Group <> nil) and (Group.FDirectDelayExecuteState >= 0) then
    Result := Group.FStateMachine.StateNameByIndex(Group.FDirectDelayExecuteState)
  else
    Result := '';
end;
{ @end $665A78 }

{ @routine $665ABC DScriptGroupDelayExecuteStateByHandle }
procedure DScriptGroupDelayExecuteStateByHandle(grhandle: Integer; const state: AnsiString; ftime: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    if Group.FDirectDelayExecuteTime >= 0 then
    begin
      if not SameText(Group.FStateMachine.StateNameByIndex(Group.FDirectDelayExecuteState), state) then
        Group.DelayExecuteState(state, ftime);
    end
    else
      Group.DelayExecuteState(state, ftime);
end;
{ @end $665ABC }

{ @routine $665B58 DScriptGroupCancelDelayExecuteStateByHandle }
procedure DScriptGroupCancelDelayExecuteStateByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.CancelDelayExecuteState;
end;
{ @end $665B58 }

{ @routine $665B78 DScriptGroupSetStaticGridByHandle }
procedure DScriptGroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.FStaticGrid := staticgrid;
end;
{ @end $665B78 }

{ @routine $665B9C DScriptGroupGetStaticGridByHandle }
function DScriptGroupGetStaticGridByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GameObjectsGrid.FStaticGrid
  else
    Result := False;
end;
{ @end $665B9C }

{ @routine $665BC0 DScriptGroupWidthReflectByHandle }
procedure DScriptGroupWidthReflectByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.WidthReflect;
end;
{ @end $665BC0 }

{ @routine $665BE0 DScriptGroupHeightReflectByHandle }
procedure DScriptGroupHeightReflectByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.HeightReflect;
end;
{ @end $665BE0 }

{ @routine $665C00 DScriptGetGroupIDByHandle }
function DScriptGetGroupIDByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Result := Group.ID else Result := 0;
end;
{ @end $665C00 }

{ @routine $665C20 DScriptGroupGameObjectsGridInitialize }
procedure DScriptGroupGameObjectsGridInitialize(grhandle: Integer; rows, cols: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.GameObjectsGrid.Initialize(rows, cols);
end;
{ @end $665C20 }

{ @routine $665C48 DScriptSetGroupNoRebuildCmdsByHandle }
procedure DScriptSetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FNoRebuildCmds := val;
end;
{ @end $665C48 }

{ @routine $665C6C DScriptGetGroupNoRebuildCmdsByHandle }
function DScriptGetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FNoRebuildCmds
  else
    Result := False;
end;
{ @end $665C6C }

// @unit-initialization $665CC0
// @unit-finalization $665C90
initialization
finalization
end.
