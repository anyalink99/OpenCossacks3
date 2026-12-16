unit XDScriptMap;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XMap, XTrackNode, OSWVectorLists, XProject, XStateMachine, XWorld, OSWGeometry, XCollisionTags;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $686CBC

procedure DScriptSetMapValue(const key: AnsiString; const value: AnsiString); stdcall; // @addr $689994
function DScriptGetMapValue(const key: AnsiString): AnsiString; stdcall; // @addr $6899B4 @ida "void __stdcall $name(char **a_Result, char * a_key);"
procedure DScriptSetMapIntValue(const key: AnsiString; value: Integer); stdcall; // @addr $6899D4
function DScriptGetMapIntValue(const key: AnsiString): Integer; stdcall; // @addr $6899F4
procedure DScriptSetMapFloatValue(const key: AnsiString; value: Single); stdcall; // @addr $689A14
function DScriptGetMapFloatValue(const key: AnsiString): Single; stdcall; // @addr $689A34
function DScriptGetMapBoolValue(const key: AnsiString): Boolean; stdcall; // @addr $689A5C
procedure DScriptSetMapBoolValue(const key: AnsiString; value: Boolean); stdcall; // @addr $689A7C
procedure DScriptSetMapValueInd(index: Integer; const value: AnsiString); stdcall; // @addr $689A9C
function DScriptGetMapValueInd(index: Integer): AnsiString; stdcall; // @addr $689ABC @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetMapIntValueInd(index: Integer): Integer; stdcall; // @addr $689ADC
procedure DScriptSetMapIntValueInd(index: Integer; value: Integer); stdcall; // @addr $689AFC
function DScriptGetMapFloatValueInd(index: Integer): Single; stdcall; // @addr $689B1C
procedure DScriptSetMapFloatValueInd(index: Integer; value: Single); stdcall; // @addr $689B44
function DScriptGetMapBoolValueInd(index: Integer): Boolean; stdcall; // @addr $689B64
procedure DScriptSetMapBoolValueInd(index: Integer; value: Boolean); stdcall; // @addr $689B84
procedure DScriptMapExecuteState(const state: AnsiString); stdcall; // @addr $689BA4
procedure DScriptMapClearStateMachine; stdcall; // @addr $689BFC
procedure DScriptMapClearStates; stdcall; // @addr $689C10
procedure DScriptMapStateAdd(const state: AnsiString); stdcall; // @addr $68A2F8
procedure DScriptMapStateAddCodeLine(const state, codeline: AnsiString); stdcall; // @addr $68A330
procedure DScriptMapSetInitState(const state: AnsiString); stdcall; // @addr $68A394
function DScriptMapGetInitState: AnsiString; stdcall; // @addr $68A3B4 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptMapSetSaveState(const state: AnsiString); stdcall; // @addr $68A3D4
function DScriptMapGetSaveState: AnsiString; stdcall; // @addr $68A3F4 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptMapSetLoadState(const state: AnsiString); stdcall; // @addr $68A414
function DScriptMapGetLoadState: AnsiString; stdcall; // @addr $68A434 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptMapSetLoadFullState(const state: AnsiString); stdcall; // @addr $68A454
function DScriptMapGetLoadFullState: AnsiString; stdcall; // @addr $68A474 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptMapSetStateMachineStore(const val: Boolean); stdcall; // @addr $68A494
function DScriptMapGetStateMachineStore: Boolean; stdcall; // @addr $68A4AC
procedure DScriptMapSetStackStore(const val: Boolean); stdcall; // @addr $68A4BC
function DScriptMapGetStackStore: Boolean; stdcall; // @addr $68A4D4
procedure DScriptMapSetStateMachineReset(const val: Boolean); stdcall; // @addr $68A4E4
function DScriptMapGetStateMachineReset: Boolean; stdcall; // @addr $68A4FC
procedure DScriptMapSetInfoStructStore(const val: Boolean); stdcall; // @addr $68A50C
function DScriptMapGetInfoStructStore: Boolean; stdcall; // @addr $68A528
procedure DScriptMapSetInfoStructReset(const val: Boolean); stdcall; // @addr $68A53C
function DScriptMapGetInfoStructReset: Boolean; stdcall; // @addr $68A558
function DScriptMapGetInitMachineFileName: AnsiString; stdcall; // @addr $68A56C @ida "void __stdcall $name(char **a_Result);"
procedure DScriptMapGenerateUniqueId; stdcall; // @addr $68A58C
function DScriptGetMapUniqueId: AnsiString; stdcall; // @addr $68A5A0 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetMapCollisionTag(x, y: Single; buselayers: Boolean): Integer; stdcall; // @addr $689C24
function DScriptGetMapCollisionTagInRadius(x, y: Single; rad: Integer; buselayers: Boolean): Integer; stdcall; // @addr $689D58
procedure DScriptMapDrawCollision(x, y: Single; tag: Integer; radius: Single; round: Boolean); stdcall; // @addr $689F04
procedure DScriptMapDrawCustomMaskCollision(x, y, angle: Single; tag: Integer); stdcall; // @addr $68A0D8
procedure DScriptMapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag: Integer); stdcall; // @addr $68A144
procedure DScriptMapSetCustomMaskSize(w, h: Integer); stdcall; // @addr $68A288
procedure DScriptMapSetCustomMaskItem(x, y: Integer; val: Boolean); stdcall; // @addr $68A2AC
procedure DScriptClearTrackNodeList(const group: AnsiString); stdcall; // @addr $68A5C0
function DScriptAddTrackNode(const group: AnsiString; const x, y, z: Single; const alayer: Integer): Integer; stdcall; // @addr $68A5E8
function DScriptAddTrackNodeCheckPos(const group: AnsiString; const x, y, z: Single; const alayer: Integer; const checkpos: Boolean): Integer; stdcall; // @addr $68A61C
function DScriptGetTrackNodeCount: Integer; stdcall; // @addr $68A654
function DScriptGetTrackNodeHandleByIndex(const index: Integer): Integer; stdcall; // @addr $68A670
function DScriptGetTrackNodeHandleByPosition(const x, y, z: Single): Integer; stdcall; // @addr $68A6B0
procedure DScriptGetTrackNodePositionByIndex(const index: Integer; var x, y, z: Single); stdcall; // @addr $68A6F0
function DScriptGetTrackNodeHandleByGOHandle(const gohandle: Integer): Integer; stdcall; // @addr $68A76C
procedure DScriptConnectTrackNodesByHandle(const tnhandle1, tnhandle2: Integer); stdcall; // @addr $68A7BC
procedure DScriptOneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2: Integer); stdcall; // @addr $68A810
procedure DScriptReflectTrackNodeConnections; stdcall; // @addr $68A864
procedure DScriptBreakConnectionsByTrackNodes(dist: Single); stdcall; // @addr $68A880
function DScriptGetTrackNodeNeighboursCountByHandle(const tnhandle: Integer): Integer; stdcall; // @addr $68A8A8
function DScriptGetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle, index: Integer): Integer; stdcall; // @addr $68A8CC
procedure DScriptGetTrackNodePositionByHandle(const tnhandle: Integer; var x, y, z: Single); stdcall; // @addr $68A8F8
function DScriptGetLayerTrackNodesCount(const layer: Integer): Integer; stdcall; // @addr $68A93C
function DScriptGetTrackNodeHandleByLayerByIndex(const layer, index: Integer): Integer; stdcall; // @addr $68A964
function DScriptGetTrackNodePathByHandle(const tnhandle1, tnhandle2: Integer): Boolean; stdcall; // @addr $68A98C
function DScriptGetTrackNodeLayerByHandle(const tnhandle: Integer): Integer; stdcall; // @addr $68A9E4
procedure DScriptSetTrackNodePositionByHandle(const tnhandle: Integer; x, y, z: Single); stdcall; // @addr $68AA04
function DScriptTrackNodePathExistByHandle(const tnhandle1, tnhandle2: Integer): Boolean; stdcall; // @addr $68AA40
function DScriptGetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2: Integer): Boolean; stdcall; // @addr $68AA98
function DScriptGetTrackNodesCountByGroup(const agroup: AnsiString): Integer; stdcall; // @addr $68AB04
procedure DScriptSetTrackNodeBoundedByHandle(const tnhandle: Integer; const cbounded: Boolean); stdcall; // @addr $68AB2C
procedure DScriptSetTrackNodeBoundingPositionByHandle(const tnhandle: Integer; const posx, posy, posz: Single); stdcall; // @addr $68AB60
procedure DScriptSetTrackNodeBoundingDirectionByHandle(const tnhandle: Integer; const dirx, diry, dirz: Single); stdcall; // @addr $68ABBC
procedure DScriptSetTrackNodeFOVByHandle(const tnhandle: Integer; const fov: Single); stdcall; // @addr $68AC18
function DScriptGetTrackNodeNameByHandle(const tnhandle: Integer): AnsiString; stdcall; // @addr $68AC4C @ida "void __stdcall $name(char **a_Result, int a_tnhandle);"
procedure DScriptSetTrackNodeNameByHandle(const tnhandle: Integer; const aname: AnsiString); stdcall; // @addr $68AC98
function DScriptGetTrackNodeTPCount: Integer; stdcall; // @addr $68ACD8
procedure DScriptGetTrackNodeTPByIndex(const tpIndex: Integer; var x, y: Single); stdcall; // @addr $68ACF8
function DScriptGetNearestTrackNodeHandle(const x, y: Single; layer: Integer): Integer; stdcall; // @addr $68AD64
function DScriptGetTrackNodeEnabledByHandle(const tnhandle: Integer): Boolean; stdcall; // @addr $68AD90
procedure DScriptSetTrackNodeEnabledByHandle(const tnhandle: Integer; const aenabled: Boolean); stdcall; // @addr $68ADC8
function DScriptGetTrackNodeDistFactorByHandle(const tnhandle: Integer): Single; stdcall; // @addr $68ADFC
procedure DScriptSetTrackNodeDistFactorByHandle(const tnhandle: Integer; const adistfactor: Single); stdcall; // @addr $68AE40
function DScriptGetTrackNodePathLength: Single; stdcall; // @addr $68AE74
procedure DScriptDeleteTrackNodeByIndex(const index: Integer); stdcall; // @addr $68AE98
function DScriptGetTrackNodeIndexByHandle(const tnhandle: Integer): Integer; stdcall; // @addr $68AEC0
function DScriptGetTrackNodeIndexByName(const name: AnsiString): Integer; stdcall; // @addr $68AEF8
function DScriptGetTrackNodeNameByIndex(const index: Integer): AnsiString; stdcall; // @addr $68AF2C @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetTrackNodeNameByIndex(const index: Integer; const name: AnsiString); stdcall; // @addr $68AF74
function DScriptGetOrCreateTrackNodeList(index: Integer): Integer; stdcall; // @addr $68AFAC
procedure DScriptSetActiveTrackNodeList(index: Integer); stdcall; // @addr $68AFEC
function DScriptGetActiveTrackNodeListIndex: Integer; stdcall; // @addr $68B018
function DScriptGetMapInitMachineHandle: Integer; stdcall; // @addr $68B030
procedure DScriptMapInitMachineLoadFromFile(const val: AnsiString); stdcall; // @addr $68B040
procedure DScriptPathDataThreadTerminate; stdcall; // @addr $68B060
procedure DScriptPathDataThreadResume; stdcall; // @addr $68B074
procedure DScriptPathDataThreadSuspend; stdcall; // @addr $68B088
function DScriptPathDataThreadSuspended: Boolean; stdcall; // @addr $68B09C
procedure DScriptPathDataThreadSafeClean; stdcall; // @addr $68B0B0
procedure DScriptPathDataThreadDeltaPriority(const val: Integer); stdcall; // @addr $68B0C4
procedure DScriptPathDataThreadDynamicPriority(const val: Boolean); stdcall; // @addr $68B0E4
procedure DScriptPathDataThreadStaticPriority(const val: Integer); stdcall; // @addr $68B104
procedure DScriptPathDataThreadMinPriority(const val: Integer); stdcall; // @addr $68B124
procedure DScriptPathDataThreadMaxPriority(const val: Integer); stdcall; // @addr $68B144
procedure DScriptPathDataThreadSleepLength(const val: Integer); stdcall; // @addr $68B164
procedure DScriptPathDataThreadSleepStep(const val: Integer); stdcall; // @addr $68B184
function DScriptPathDataThreadCount: Integer; stdcall; // @addr $68B1A4
function DScriptMapUniqIdCounter: Integer; stdcall; // @addr $68B1B8
function DScriptMapUniqNullIndex: Integer; stdcall; // @addr $68B1CC
function DScriptMapUniqueGOListCount: Integer; stdcall; // @addr $68B1E0
function DScriptMapUniqueGOListByIndex(index: Integer): Integer; stdcall; // @addr $68B1F8
function DScriptGetMapNextUniqId: Integer; stdcall; // @addr $68B240
function DScriptGetMapUseUniqNullIndex: Boolean; stdcall; // @addr $68B2E0
procedure DScriptSetMapUseUniqNullIndex(const val: Boolean); stdcall; // @addr $68B2F4
procedure DScriptMapAngleCollisionTagClear; stdcall; // @addr $68B310
function DScriptMapAngleCollisionTagCount: Integer; stdcall; // @addr $68B32C
function DScriptMapAngleCollisionTagAdd(startangle, endangle: Single; tag: Integer): Integer; stdcall; // @addr $68B348
procedure DScriptMapAngleCollisionTagDelete(index: Integer); stdcall; // @addr $68B384
procedure DScriptGetMapAngleCollisionTagByIndex(index: Integer; var startangle: Single; var endangle: Single; var tag: Integer); stdcall; // @addr $68B3AC
function DScriptGetMapAngleCollisionTagExists(tag: Integer): Boolean; stdcall; // @addr $68B3F0
function DScriptGetMapAngleCollisionTagByAngle(angle: Single): Integer; stdcall; // @addr $68B418
procedure DScriptMapAngleCollisionTagLoadFromFile(const filename: AnsiString); stdcall; // @addr $68B444
procedure DScriptMapAngleCollisionTagSaveToFile(const filename: AnsiString); stdcall; // @addr $68B46C
function DScriptMapReplaceTiles(const oldtileind, newtileind: Integer; const swap: Boolean): Integer; stdcall; // @addr $68B494
function DScriptMapGetTileBlockByTileIndex(const index: Integer): AnsiString; stdcall; // @addr $68B5FC @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptMapGetTileIndexByTileBlock(const tile: AnsiString): Integer; stdcall; // @addr $68B65C
function DScriptMapGetAngleByAxisX(const x, z, dx: Single): Single; stdcall; // @addr $68B6CC
function DScriptMapGetAngleByAxisZ(const x, z, dz: Single): Single; stdcall; // @addr $68B6FC
procedure DScriptNewMap(const awidth, aheight, atilebrush: Integer); stdcall; // @addr $68B72C

implementation

uses XTile, XTerrain, XTerrainData, XHeightField, XPathTypes, SysUtils, Math, XGameObject, XMath, XCollisionMask, XPath{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

type
  PTXCell = ^TXCell;

  TTileBlockCacheSlot = record
    Season: Pointer;
    Count: Integer;
    TileIndex: Integer;
  end;

const
  TILE_BLOCK_CACHE_SIZE = 64;
  TILE_BLOCK_CACHE_MASK = TILE_BLOCK_CACHE_SIZE - 1;

var
  gTileBlockCache: array[0..TILE_BLOCK_CACHE_SIZE - 1] of TTileBlockCacheSlot;

function FastAsciiSameText(const A, B: AnsiString): Boolean; {$IFDEF FPC}inline;{$ENDIF}
var
  Len, I: Integer;
  PA, PB: PByte;
  CA, CB: Byte;
begin
  Len := Length(A);
  if Len <> Length(B) then
  begin
    Result := False;
    Exit;
  end;
  if Len = 0 then
  begin
    Result := True;
    Exit;
  end;
  PA := PByte(Pointer(A));
  PB := PByte(Pointer(B));
  if PA = PB then
  begin
    Result := True;
    Exit;
  end;
  for I := 0 to Len - 1 do
  begin
    CA := PA^;
    CB := PB^;
    if CA <> CB then
    begin
      if (CA >= 128) or (CB >= 128) then
      begin
        Result := SameText(A, B);
        Exit;
      end;
      if (CA >= Ord('A')) and (CA <= Ord('Z')) then Inc(CA, 32);
      if (CB >= Ord('A')) and (CB <= Ord('Z')) then Inc(CB, 32);
      if CA <> CB then
      begin
        Result := False;
        Exit;
      end;
    end;
    Inc(PA);
    Inc(PB);
  end;
  Result := True;
end;

function HashAsciiLower(const S: AnsiString): Cardinal; {$IFDEF FPC}inline;{$ENDIF}
var
  Len, I: Integer;
  P: PByte;
  C: Byte;
begin
  Result := 5381;
  Len := Length(S);
  if Len = 0 then Exit;
  P := PByte(Pointer(S));
  for I := 0 to Len - 1 do
  begin
    C := P^;
    if (C >= Ord('A')) and (C <= Ord('Z')) then Inc(C, 32);
    Result := ((Result shl 5) xor Result) xor C;
    Inc(P);
  end;
end;

function MapObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

var
  MaskObject: TXCollisionMask; // @addr $904900

{ @routine $686CBC RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction('procedure SetMapValue(const key: String; const value: String)', @DScriptSetMapValue);
  ScriptUnit.CreateFunction(' function GetMapValue(const key: String): String', @DScriptGetMapValue);
  ScriptUnit.CreateFunction('procedure SetMapIntValue(const key: String; value: Integer)', @DScriptSetMapIntValue);
  ScriptUnit.CreateFunction(' function GetMapIntValue(const key: String): Integer', @DScriptGetMapIntValue);
  ScriptUnit.CreateFunction('procedure SetMapFloatValue(const key: String; value: Float)', @DScriptSetMapFloatValue);
  ScriptUnit.CreateFunction(' function GetMapFloatValue(const key: String): Float', @DScriptGetMapFloatValue);
  ScriptUnit.CreateFunction(' function GetMapBoolValue(const key: String): Boolean', @DScriptGetMapBoolValue);
  ScriptUnit.CreateFunction('procedure SetMapBoolValue(const key: String; value: Boolean)', @DScriptSetMapBoolValue);
  ScriptUnit.CreateFunction('procedure SetMapValueInd(index: Integer; const value: String)', @DScriptSetMapValueInd);
  ScriptUnit.CreateFunction(' function GetMapValueInd(index: Integer): String', @DScriptGetMapValueInd);
  ScriptUnit.CreateFunction(' function GetMapIntValueInd(index: Integer): Integer', @DScriptGetMapIntValueInd);
  ScriptUnit.CreateFunction('procedure SetMapIntValueInd(index: Integer; value: Integer)', @DScriptSetMapIntValueInd);
  ScriptUnit.CreateFunction(' function GetMapFloatValueInd(index: Integer): Float', @DScriptGetMapFloatValueInd);
  ScriptUnit.CreateFunction('procedure SetMapFloatValueInd(index: Integer; value: Float)', @DScriptSetMapFloatValueInd);
  ScriptUnit.CreateFunction(' function GetMapBoolValueInd(index: Integer): Boolean', @DScriptGetMapBoolValueInd);
  ScriptUnit.CreateFunction('procedure SetMapBoolValueInd(index: Integer; value: Boolean)', @DScriptSetMapBoolValueInd);
  ScriptUnit.CreateFunction('procedure MapExecuteState(const state: String)', @DScriptMapExecuteState);
  ScriptUnit.CreateFunction('procedure MapClearStateMachine', @DScriptMapClearStateMachine);
  ScriptUnit.CreateFunction('procedure MapClearStates', @DScriptMapClearStates);
  ScriptUnit.CreateFunction('procedure MapStateAdd(const state: String)', @DScriptMapStateAdd);
  ScriptUnit.CreateFunction('procedure MapStateAddCodeLine(const state, codeline : String)', @DScriptMapStateAddCodeLine);
  ScriptUnit.CreateFunction('procedure MapSetInitState(const state: String)', @DScriptMapSetInitState);
  ScriptUnit.CreateFunction(' function MapGetInitState : String', @DScriptMapGetInitState);
  ScriptUnit.CreateFunction('procedure MapSetSaveState(const state : String)', @DScriptMapSetSaveState);
  ScriptUnit.CreateFunction(' function MapGetSaveState : String', @DScriptMapGetSaveState);
  ScriptUnit.CreateFunction('procedure MapSetLoadState(const state : String)', @DScriptMapSetLoadState);
  ScriptUnit.CreateFunction(' function MapGetLoadState : String', @DScriptMapGetLoadState);
  ScriptUnit.CreateFunction('procedure MapSetLoadFullState(const state : String)', @DScriptMapSetLoadFullState);
  ScriptUnit.CreateFunction(' function MapGetLoadFullState : String', @DScriptMapGetLoadFullState);
  ScriptUnit.CreateFunction('procedure MapSetStateMachineStore(const val : Boolean)', @DScriptMapSetStateMachineStore);
  ScriptUnit.CreateFunction(' function MapGetStateMachineStore : Boolean', @DScriptMapGetStateMachineStore);
  ScriptUnit.CreateFunction('procedure MapSetStackStore(const val : Boolean)', @DScriptMapSetStackStore);
  ScriptUnit.CreateFunction(' function MapGetStackStore : Boolean', @DScriptMapGetStackStore);
  ScriptUnit.CreateFunction('procedure MapSetStateMachineReset(const val : Boolean)', @DScriptMapSetStateMachineReset);
  ScriptUnit.CreateFunction(' function MapGetStateMachineReset : Boolean', @DScriptMapGetStateMachineReset);
  ScriptUnit.CreateFunction('procedure MapSetInfoStructStore(const val : Boolean)', @DScriptMapSetInfoStructStore);
  ScriptUnit.CreateFunction(' function MapGetInfoStructStore : Boolean', @DScriptMapGetInfoStructStore);
  ScriptUnit.CreateFunction('procedure MapSetInfoStructReset(const val : Boolean)', @DScriptMapSetInfoStructReset);
  ScriptUnit.CreateFunction(' function MapGetInfoStructReset : Boolean', @DScriptMapGetInfoStructReset);
  ScriptUnit.CreateFunction(' function MapGetInitMachineFileName : String', @DScriptMapGetInitMachineFileName);
  ScriptUnit.CreateFunction('procedure MapGenerateUniqueId', @DScriptMapGenerateUniqueId);
  ScriptUnit.CreateFunction(' function GetMapUniqueId : String', @DScriptGetMapUniqueId);
  ScriptUnit.CreateFunction(' function GetMapCollisionTag(x, y : Float; buselayers: Boolean): Integer', @DScriptGetMapCollisionTag);
  ScriptUnit.CreateFunction(' function GetMapCollisionTagInRadius(x, y : Float; rad : Integer; buselayers: Boolean): Integer', @DScriptGetMapCollisionTagInRadius);
  ScriptUnit.CreateFunction('procedure MapDrawCollision(x, y : Float; tag : Integer; radius : Float; round : Boolean)', @DScriptMapDrawCollision);
  ScriptUnit.CreateFunction('procedure MapDrawCustomMaskCollision(x, y, angle : Float; tag : Integer)', @DScriptMapDrawCustomMaskCollision);
  ScriptUnit.CreateFunction('procedure MapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag : Integer)', @DScriptMapDrawCustomMaskCollisionInGameObject);
  ScriptUnit.CreateFunction('procedure MapSetCustomMaskSize(w, h : Integer)', @DScriptMapSetCustomMaskSize);
  ScriptUnit.CreateFunction('procedure MapSetCustomMaskItem(x, y : Integer; val: Boolean)', @DScriptMapSetCustomMaskItem);
  ScriptUnit.CreateFunction('procedure ClearTrackNodeList(const group: String)', @DScriptClearTrackNodeList);
  ScriptUnit.CreateFunction(' function AddTrackNode(const group: String; const x, y, z : Float; const alayer : Integer) : Integer', @DScriptAddTrackNode);
  ScriptUnit.CreateFunction(' function AddTrackNodeCheckPos(const group: String; const x, y, z : Float; const alayer : Integer; const checkpos : Boolean) : Integer', @DScriptAddTrackNodeCheckPos);
  ScriptUnit.CreateFunction(' function GetTrackNodeCount : Integer', @DScriptGetTrackNodeCount);
  ScriptUnit.CreateFunction(' function GetTrackNodeHandleByIndex(const index : Integer) : Integer', @DScriptGetTrackNodeHandleByIndex);
  ScriptUnit.CreateFunction(' function GetTrackNodeHandleByPosition(const x, y, z : Float) : Integer', @DScriptGetTrackNodeHandleByPosition);
  ScriptUnit.CreateFunction('procedure GetTrackNodePositionByIndex(const index : Integer; var x, y, z : Float)', @DScriptGetTrackNodePositionByIndex);
  ScriptUnit.CreateFunction(' function GetTrackNodeHandleByGOHandle(const gohandle : Integer) : Integer', @DScriptGetTrackNodeHandleByGOHandle);
  ScriptUnit.CreateFunction('procedure ConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)', @DScriptConnectTrackNodesByHandle);
  ScriptUnit.CreateFunction('procedure OneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)', @DScriptOneSideConnectTrackNodesByHandle);
  ScriptUnit.CreateFunction('procedure ReflectTrackNodeConnections', @DScriptReflectTrackNodeConnections);
  ScriptUnit.CreateFunction('procedure BreakConnectionsByTrackNodes(dist: Float)', @DScriptBreakConnectionsByTrackNodes);
  ScriptUnit.CreateFunction(' function GetTrackNodeNeighboursCountByHandle(const tnhandle : Integer) : Integer', @DScriptGetTrackNodeNeighboursCountByHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle, index : Integer) : Integer', @DScriptGetTrackNodeNeighbourHandleByHandleByIndex);
  ScriptUnit.CreateFunction('procedure GetTrackNodePositionByHandle(const tnhandle : Integer; var x, y, z : Float)', @DScriptGetTrackNodePositionByHandle);
  ScriptUnit.CreateFunction(' function GetLayerTrackNodesCount(const layer : Integer) : Integer', @DScriptGetLayerTrackNodesCount);
  ScriptUnit.CreateFunction(' function GetTrackNodeHandleByLayerByIndex(const layer, index : Integer) : Integer', @DScriptGetTrackNodeHandleByLayerByIndex);
  ScriptUnit.CreateFunction(' function GetTrackNodePathByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean', @DScriptGetTrackNodePathByHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodeLayerByHandle(const tnhandle: Integer) : Integer', @DScriptGetTrackNodeLayerByHandle);
  ScriptUnit.CreateFunction('procedure SetTrackNodePositionByHandle(const tnhandle : Integer; x, y, z : Float)', @DScriptSetTrackNodePositionByHandle);
  ScriptUnit.CreateFunction(' function TrackNodePathExistByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean', @DScriptTrackNodePathExistByHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean', @DScriptGetTrackNodesConnectedByHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodesCountByGroup(const agroup : String) : Integer', @DScriptGetTrackNodesCountByGroup);
  ScriptUnit.CreateFunction('procedure SetTrackNodeBoundedByHandle(const tnhandle : Integer; const cbounded : Boolean)', @DScriptSetTrackNodeBoundedByHandle);
  ScriptUnit.CreateFunction('procedure SetTrackNodeBoundingPositionByHandle(const tnhandle : Integer; const posx, posy, posz : Float)', @DScriptSetTrackNodeBoundingPositionByHandle);
  ScriptUnit.CreateFunction('procedure SetTrackNodeBoundingDirectionByHandle(const tnhandle : Integer; const dirx, diry, dirz : Float)', @DScriptSetTrackNodeBoundingDirectionByHandle);
  ScriptUnit.CreateFunction('procedure SetTrackNodeFOVByHandle(const tnhandle : Integer; const fov : Float)', @DScriptSetTrackNodeFOVByHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodeNameByHandle(const tnhandle : Integer) : String', @DScriptGetTrackNodeNameByHandle);
  ScriptUnit.CreateFunction('procedure SetTrackNodeNameByHandle(const tnhandle : Integer; const aname : String)', @DScriptSetTrackNodeNameByHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodeTPCount : Integer', @DScriptGetTrackNodeTPCount);
  ScriptUnit.CreateFunction('procedure GetTrackNodeTPByIndex(const tpIndex : Integer; var x, y : Float)', @DScriptGetTrackNodeTPByIndex);
  ScriptUnit.CreateFunction(' function GetNearestTrackNodeHandle(const x, y : Float; layer : Integer) : Integer', @DScriptGetNearestTrackNodeHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodeEnabledByHandle(const tnhandle : Integer) : Boolean', @DScriptGetTrackNodeEnabledByHandle);
  ScriptUnit.CreateFunction('procedure SetTrackNodeEnabledByHandle(const tnhandle : Integer; const aenabled : Boolean)', @DScriptSetTrackNodeEnabledByHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodeDistFactorByHandle(const tnhandle : Integer) : Float', @DScriptGetTrackNodeDistFactorByHandle);
  ScriptUnit.CreateFunction('procedure SetTrackNodeDistFactorByHandle(const tnhandle : Integer; const adistfactor : Float)', @DScriptSetTrackNodeDistFactorByHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodePathLength : Float', @DScriptGetTrackNodePathLength);
  ScriptUnit.CreateFunction('procedure DeleteTrackNodeByIndex(const index : Integer)', @DScriptDeleteTrackNodeByIndex);
  ScriptUnit.CreateFunction(' function GetTrackNodeIndexByHandle(const tnhandle : Integer) : Integer', @DScriptGetTrackNodeIndexByHandle);
  ScriptUnit.CreateFunction(' function GetTrackNodeIndexByName(const name : String) : Integer', @DScriptGetTrackNodeIndexByName);
  ScriptUnit.CreateFunction(' function GetTrackNodeNameByIndex(const index : Integer) : String', @DScriptGetTrackNodeNameByIndex);
  ScriptUnit.CreateFunction('procedure SetTrackNodeNameByIndex(const index : Integer; const name : String)', @DScriptSetTrackNodeNameByIndex);
  ScriptUnit.CreateFunction(' function GetOrCreateTrackNodeList(index : Integer) : Integer', @DScriptGetOrCreateTrackNodeList);
  ScriptUnit.CreateFunction('procedure SetActiveTrackNodeList(index : Integer)', @DScriptSetActiveTrackNodeList);
  ScriptUnit.CreateFunction(' function GetActiveTrackNodeListIndex : Integer', @DScriptGetActiveTrackNodeListIndex);
  ScriptUnit.CreateFunction(' function GetMapInitMachineHandle : Integer', @DScriptGetMapInitMachineHandle);
  ScriptUnit.CreateFunction('procedure MapInitMachineLoadFromFile(const val : String)', @DScriptMapInitMachineLoadFromFile);
  ScriptUnit.CreateFunction('procedure PathDataThreadTerminate', @DScriptPathDataThreadTerminate);
  ScriptUnit.CreateFunction('procedure PathDataThreadResume', @DScriptPathDataThreadResume);
  ScriptUnit.CreateFunction('procedure PathDataThreadSuspend', @DScriptPathDataThreadSuspend);
  ScriptUnit.CreateFunction(' function PathDataThreadSuspended : Boolean', @DScriptPathDataThreadSuspended);
  ScriptUnit.CreateFunction('procedure PathDataThreadSafeClean', @DScriptPathDataThreadSafeClean);
  ScriptUnit.CreateFunction('procedure PathDataThreadDeltaPriority(const val : Integer)', @DScriptPathDataThreadDeltaPriority);
  ScriptUnit.CreateFunction('procedure PathDataThreadDynamicPriority(const val : Boolean)', @DScriptPathDataThreadDynamicPriority);
  ScriptUnit.CreateFunction('procedure PathDataThreadStaticPriority(const val : Integer)', @DScriptPathDataThreadStaticPriority);
  ScriptUnit.CreateFunction('procedure PathDataThreadMinPriority(const val : Integer)', @DScriptPathDataThreadMinPriority);
  ScriptUnit.CreateFunction('procedure PathDataThreadMaxPriority(const val : Integer)', @DScriptPathDataThreadMaxPriority);
  ScriptUnit.CreateFunction('procedure PathDataThreadSleepLength(const val : Integer)', @DScriptPathDataThreadSleepLength);
  ScriptUnit.CreateFunction('procedure PathDataThreadSleepStep(const val : Integer)', @DScriptPathDataThreadSleepStep);
  ScriptUnit.CreateFunction(' function PathDataThreadCount : Integer', @DScriptPathDataThreadCount);
  ScriptUnit.CreateFunction(' function MapUniqIdCounter : Integer', @DScriptMapUniqIdCounter);
  ScriptUnit.CreateFunction(' function MapUniqNullIndex : Integer', @DScriptMapUniqNullIndex);
  ScriptUnit.CreateFunction(' function MapUniqueGOListCount : Integer', @DScriptMapUniqueGOListCount);
  ScriptUnit.CreateFunction(' function MapUniqueGOListByIndex(index : Integer) : Integer', @DScriptMapUniqueGOListByIndex);
  ScriptUnit.CreateFunction(' function GetMapNextUniqId: Integer', @DScriptGetMapNextUniqId);
  ScriptUnit.CreateFunction(' function GetMapUseUniqNullIndex: Boolean', @DScriptGetMapUseUniqNullIndex);
  ScriptUnit.CreateFunction('procedure SetMapUseUniqNullIndex(const val: Boolean)', @DScriptSetMapUseUniqNullIndex);
  ScriptUnit.CreateFunction('procedure MapAngleCollisionTagClear', @DScriptMapAngleCollisionTagClear);
  ScriptUnit.CreateFunction(' function MapAngleCollisionTagCount : Integer', @DScriptMapAngleCollisionTagCount);
  ScriptUnit.CreateFunction(' function MapAngleCollisionTagAdd(startangle, endangle : Float; tag : Integer) : Integer', @DScriptMapAngleCollisionTagAdd);
  ScriptUnit.CreateFunction('procedure MapAngleCollisionTagDelete(index : Integer)', @DScriptMapAngleCollisionTagDelete);
  ScriptUnit.CreateFunction('procedure GetMapAngleCollisionTagByIndex(index : Integer; var startangle : Float; var endangle : Float; var tag : Integer)', @DScriptGetMapAngleCollisionTagByIndex);
  ScriptUnit.CreateFunction(' function GetMapAngleCollisionTagExists(tag : Integer) : Boolean', @DScriptGetMapAngleCollisionTagExists);
  ScriptUnit.CreateFunction(' function GetMapAngleCollisionTagByAngle(angle : Float) : Integer', @DScriptGetMapAngleCollisionTagByAngle);
  ScriptUnit.CreateFunction('procedure MapAngleCollisionTagLoadFromFile(const filename : String)', @DScriptMapAngleCollisionTagLoadFromFile);
  ScriptUnit.CreateFunction('procedure MapAngleCollisionTagSaveToFile(const filename : String)', @DScriptMapAngleCollisionTagSaveToFile);
  ScriptUnit.CreateFunction(' function MapReplaceTiles(const oldtileind, newtileind : Integer; const swap : Boolean) : Integer', @DScriptMapReplaceTiles);
  ScriptUnit.CreateFunction(' function MapGetTileBlockByTileIndex(const index : Integer) : String', @DScriptMapGetTileBlockByTileIndex);
  ScriptUnit.CreateFunction(' function MapGetTileIndexByTileBlock(const tile : String): Integer', @DScriptMapGetTileIndexByTileBlock);
  ScriptUnit.CreateFunction(' function MapGetAngleByAxisX(const x, z, dx : Float) : Float', @DScriptMapGetAngleByAxisX);
  ScriptUnit.CreateFunction(' function MapGetAngleByAxisZ(const x, z, dz : Float) : Float', @DScriptMapGetAngleByAxisZ);
  ScriptUnit.CreateFunction('procedure NewMap(const awidth, aheight, atilebrush: Integer)', @DScriptNewMap);
  Result := True;
end;
{ @end $686CBC }

{ @routine $689994 DScriptSetMapValue }
procedure DScriptSetMapValue(const key: AnsiString; const value: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.StateMachine.SetValue(key, value);
end;
{ @end $689994 }

{ @routine $6899B4 DScriptGetMapValue }
function DScriptGetMapValue(const key: AnsiString): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FMap.StateMachine.GetValue(key);
end;
{ @end $6899B4 }

{ @routine $6899D4 DScriptSetMapIntValue }
procedure DScriptSetMapIntValue(const key: AnsiString; value: Integer); stdcall;
begin
  DMScript.FProject.FMap.StateMachine.SetIntValue(key, value);
end;
{ @end $6899D4 }

{ @routine $6899F4 DScriptGetMapIntValue }
function DScriptGetMapIntValue(const key: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.StateMachine.GetIntValue(key);
end;
{ @end $6899F4 }

{ @routine $689A14 DScriptSetMapFloatValue }
procedure DScriptSetMapFloatValue(const key: AnsiString; value: Single); stdcall;
begin
  DMScript.FProject.FMap.StateMachine.SetFloatValue(key, value);
end;
{ @end $689A14 }

{ @routine $689A34 DScriptGetMapFloatValue }
function DScriptGetMapFloatValue(const key: AnsiString): Single; stdcall;
begin
  Result := DMScript.FProject.FMap.StateMachine.GetFloatValue(key);
end;
{ @end $689A34 }

{ @routine $689A5C DScriptGetMapBoolValue }
function DScriptGetMapBoolValue(const key: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.FMap.StateMachine.GetBoolValue(key);
end;
{ @end $689A5C }

{ @routine $689A7C DScriptSetMapBoolValue }
procedure DScriptSetMapBoolValue(const key: AnsiString; value: Boolean); stdcall;
begin
  DMScript.FProject.FMap.StateMachine.SetBoolValue(key, value);
end;
{ @end $689A7C }

{ @routine $689A9C DScriptSetMapValueInd }
procedure DScriptSetMapValueInd(index: Integer; const value: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.StateMachine.SetValueByInd(index, value);
end;
{ @end $689A9C }

{ @routine $689ABC DScriptGetMapValueInd }
function DScriptGetMapValueInd(index: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FMap.StateMachine.GetValueByInd(index);
end;
{ @end $689ABC }

{ @routine $689ADC DScriptGetMapIntValueInd }
function DScriptGetMapIntValueInd(index: Integer): Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.StateMachine.GetIntValueByInd(index);
end;
{ @end $689ADC }

{ @routine $689AFC DScriptSetMapIntValueInd }
procedure DScriptSetMapIntValueInd(index: Integer; value: Integer); stdcall;
begin
  DMScript.FProject.FMap.StateMachine.SetIntValueByInd(index, value);
end;
{ @end $689AFC }

{ @routine $689B1C DScriptGetMapFloatValueInd }
function DScriptGetMapFloatValueInd(index: Integer): Single; stdcall;
begin
  Result := DMScript.FProject.FMap.StateMachine.GetFloatValueByInd(index);
end;
{ @end $689B1C }

{ @routine $689B44 DScriptSetMapFloatValueInd }
procedure DScriptSetMapFloatValueInd(index: Integer; value: Single); stdcall;
begin
  DMScript.FProject.FMap.StateMachine.SetFloatValueByInd(index, value);
end;
{ @end $689B44 }

{ @routine $689B64 DScriptGetMapBoolValueInd }
function DScriptGetMapBoolValueInd(index: Integer): Boolean; stdcall;
begin
  Result := DMScript.FProject.FMap.StateMachine.GetBoolValueByInd(index);
end;
{ @end $689B64 }

{ @routine $689B84 DScriptSetMapBoolValueInd }
procedure DScriptSetMapBoolValueInd(index: Integer; value: Boolean); stdcall;
begin
  DMScript.FProject.FMap.StateMachine.SetBoolValueByInd(index, value);
end;
{ @end $689B84 }

{ @routine $689BA4 DScriptMapExecuteState }
procedure DScriptMapExecuteState(const state: AnsiString); stdcall;
var
  StateName: AnsiString;
begin
  StateName := state;
  DMScript.FProject.FMap.StateMachine.ExecuteState(StateName);
end;
{ @end $689BA4 }

{ @routine $689BFC DScriptMapClearStateMachine }
procedure DScriptMapClearStateMachine; stdcall;
begin
  DMScript.FProject.FMap.StateMachine.Clear;
end;
{ @end $689BFC }

{ @routine $689C10 DScriptMapClearStates }
procedure DScriptMapClearStates; stdcall;
begin
  DMScript.FProject.FMap.StateMachine.ClearStates;
end;
{ @end $689C10 }

{ @routine $689C24 DScriptGetMapCollisionTag }
function DScriptGetMapCollisionTag(x, y: Single; buselayers: Boolean): Integer; stdcall;
var
  World: TXWorld;
  CellX, CellY, I, Cnt, Prio: Integer;
  SX, SY: Single;
  Cell: TXCell;
  Item: TObject;
begin
  World := DMScript.FProject.FMap.FWorld;
  SX := 2.0 * x;
  CellX := System.Trunc(SX);
  if SX < CellX then Dec(CellX);
  Inc(CellX, World.Width shr 1);
  if Cardinal(CellX) >= Cardinal(World.Width) then
  begin
    Result := 0;
    Exit;
  end;
  SY := 2.0 * y;
  CellY := System.Trunc(SY);
  if SY < CellY then Dec(CellY);
  Inc(CellY, World.Height shr 1);
  if Cardinal(CellY) >= Cardinal(World.Height) then
  begin
    Result := 0;
    Exit;
  end;
  Cell := World.Cells[CellY, CellX];
  Result := Cell.Priority;
  if buselayers then
  begin
    Cnt := Cell.Count;
    for I := 0 to Cnt - 1 do
    begin
      Item := Cell.List^[I];
      if Item <> nil then
      begin
        Prio := TXCollisionInterface(Item).Priority;
        if Prio > Result then Result := Prio;
      end;
    end;
  end;
end;
{ @end $689C24 }

{ @routine $689D58 DScriptGetMapCollisionTagInRadius }
function DScriptGetMapCollisionTagInRadius(x, y: Single; rad: Integer; buselayers: Boolean): Integer; stdcall;
var
  World: TXWorld;
  W, H, CellX, CellY, MinX, MaxX, MinY, MaxY, CX, CY, I, Cnt, Prio: Integer;
  SX, SY: Single;
  Cell: TXCell;
  CellPtr: PTXCell;
  Item: TObject;
begin
  World := DMScript.FProject.FMap.FWorld;
  W := World.Width;
  H := World.Height;
  SX := 2.0 * x;
  CellX := System.Trunc(SX);
  if SX < CellX then Dec(CellX);
  Inc(CellX, W shr 1);
  SY := 2.0 * y;
  CellY := System.Trunc(SY);
  if SY < CellY then Dec(CellY);
  Inc(CellY, H shr 1);
  Result := 0;
  if rad = 0 then
  begin
    if (Cardinal(CellX) < Cardinal(W)) and (Cardinal(CellY) < Cardinal(H)) then
    begin
      Cell := World.Cells[CellY, CellX];
      Result := Cell.Priority;
      if buselayers then
      begin
        Cnt := Cell.Count;
        for I := 0 to Cnt - 1 do
        begin
          Item := Cell.List^[I];
          if Item <> nil then
          begin
            Prio := TXCollisionInterface(Item).Priority;
            if Prio > Result then Result := Prio;
          end;
        end;
      end;
    end;
    Exit;
  end;
  if rad < 0 then Exit;
  MinY := CellY - rad;
  if MinY < 0 then MinY := 0;
  MaxY := CellY + rad;
  if MaxY >= H then MaxY := H - 1;
  MinX := CellX - rad;
  if MinX < 0 then MinX := 0;
  MaxX := CellX + rad;
  if MaxX >= W then MaxX := W - 1;
  if (MinY > MaxY) or (MinX > MaxX) then Exit;
  for CY := MinY to MaxY do
  begin
    CellPtr := @World.Cells[CY, MinX];
    for CX := MinX to MaxX do
    begin
      Cell := CellPtr^;
      Prio := Cell.Priority;
      if Prio > Result then Result := Prio;
      if buselayers then
      begin
        Cnt := Cell.Count;
        for I := 0 to Cnt - 1 do
        begin
          Item := Cell.List^[I];
          if Item <> nil then
          begin
            Prio := TXCollisionInterface(Item).Priority;
            if Prio > Result then Result := Prio;
          end;
        end;
      end;
      Inc(CellPtr);
    end;
  end;
end;
{ @end $689D58 }

{ @routine $689F04 DScriptMapDrawCollision }
procedure DScriptMapDrawCollision(x, y: Single; tag: Integer; radius: Single; round: Boolean); stdcall;
const
  cFullQuadTreeThreshold = 16384;
var
  World: TXWorld;
  W, H, CellX, CellY, R, MinX, MaxX, MinY, MaxY, CX, CY, DX, DY, DYSq: Integer;
  BlockSz, BlockX, BlockY, MaxDirtyX, MaxDirtyY, NewPathCost, ChangedCount: Integer;
  DirtyMinX, DirtyMaxX, DirtyMinY, DirtyMaxY: Integer;
  SX, SY, RadiusSq: Single;
  TrackChanges, NeedFullQuadTree, NeedCheckDirty: Boolean;
  Cell: TXCell;
  CellPtr: PTXCell;
  PathPtr: PXAStarCell;
begin
  World := DMScript.FProject.FMap.FWorld;
  W := World.Width;
  H := World.Height;
  SX := 2.0 * x;
  CellX := System.Trunc(SX);
  if SX < CellX then Dec(CellX);
  Inc(CellX, W shr 1);
  SY := 2.0 * y;
  CellY := System.Trunc(SY);
  if SY < CellY then Dec(CellY);
  Inc(CellY, H shr 1);
  R := System.Round(radius);
  if R < 0 then Exit;
  MinY := CellY - R;
  if MinY < 0 then MinY := 0;
  MaxY := CellY + R;
  if MaxY >= H then MaxY := H - 1;
  MinX := CellX - R;
  if MinX < 0 then MinX := 0;
  MaxX := CellX + R;
  if MaxX >= W then MaxX := W - 1;
  if (MinY > MaxY) or (MinX > MaxX) then Exit;

  TrackChanges := World.FTrackPriorityChanges and (Length(World.FPriorityLevels) > 0);
  BlockSz := World.BlockSize;
  MaxDirtyY := High(World.FDirtyGrid);
  if MaxDirtyY >= 0 then MaxDirtyX := High(World.FDirtyGrid[0])
  else MaxDirtyX := -1;

  if round then
  begin
    if radius <= 1.0 then
    begin
      if (radius > 0.0) and (Cardinal(CellY) < Cardinal(H)) and (Cardinal(CellX) < Cardinal(W)) then
      begin
        Cell := World.Cells[CellY, CellX];
        if Cell.Priority <> tag then
        begin
          if TrackChanges then
            World.RecalcCellQuadTreesByTag(CellY, CellX, tag);
          Cell.Priority := tag;
          if BlockSz > 0 then
          begin
            BlockY := CellY div BlockSz;
            BlockX := CellX div BlockSz;
            if (BlockY <= MaxDirtyY) and (BlockX <= MaxDirtyX) then
            begin
              if tag > 1 then
                World.FDirtyGrid[BlockY, BlockX].HasDetail := True
              else if (tag = 1) or World.FDirtyGrid[BlockY, BlockX].HasDetail then
                World.FDirtyGrid[BlockY, BlockX].HasDetail := World.CheckCollisionInPathCellChanged(BlockY, BlockX);
            end;
          end;
        end;
      end;
      for CY := MinY to MaxY do
      begin
        CellPtr := @World.Cells[CY, MinX];
        PathPtr := @World.FPathGrid[CY, MinX];
        for CX := MinX to MaxX do
        begin
          if CellPtr^.Priority > 1 then PathPtr^.Cost := -2
          else PathPtr^.Cost := 32767;
          Inc(CellPtr);
          Inc(PathPtr);
        end;
      end;
      Exit;
    end;

    RadiusSq := radius * radius;
    ChangedCount := 0;
    NeedFullQuadTree := False;
    NeedCheckDirty := False;
    DirtyMinX := MaxX;
    DirtyMaxX := MinX;
    DirtyMinY := MaxY;
    DirtyMaxY := MinY;
    for CY := MinY to MaxY do
    begin
      DY := CY - CellY;
      DYSq := DY * DY;
      if BlockSz > 0 then BlockY := CY div BlockSz else BlockY := MaxDirtyY + 1;
      CellPtr := @World.Cells[CY, MinX];
      PathPtr := @World.FPathGrid[CY, MinX];
      for CX := MinX to MaxX do
      begin
        Cell := CellPtr^;
        DX := CX - CellX;
        if DYSq + DX * DX < RadiusSq then
        begin
          if Cell.Priority <> tag then
          begin
            if TrackChanges then
            begin
              Inc(ChangedCount);
              if not NeedFullQuadTree then
              begin
                if ChangedCount <= cFullQuadTreeThreshold then
                  World.RecalcCellQuadTreesByTag(CY, CX, tag)
                else
                  NeedFullQuadTree := True;
              end;
            end;
            Cell.Priority := tag;
            if BlockY <= MaxDirtyY then
            begin
              BlockX := CX div BlockSz;
              if BlockX <= MaxDirtyX then
              begin
                if tag > 1 then
                  World.FDirtyGrid[BlockY, BlockX].HasDetail := True
                else if (tag = 1) or World.FDirtyGrid[BlockY, BlockX].HasDetail then
                begin
                  NeedCheckDirty := True;
                  if CX < DirtyMinX then DirtyMinX := CX;
                  if CX > DirtyMaxX then DirtyMaxX := CX;
                  if CY < DirtyMinY then DirtyMinY := CY;
                  if CY > DirtyMaxY then DirtyMaxY := CY;
                end;
              end;
            end;
          end;
        end;
        if Cell.Priority > 1 then PathPtr^.Cost := -2
        else PathPtr^.Cost := 32767;
        Inc(CellPtr);
        Inc(PathPtr);
      end;
    end;
    if NeedFullQuadTree then World.RecalcAllQuadTrees;
    if NeedCheckDirty then World.UpdateRectPathCellChanged(DirtyMinY, DirtyMaxY, DirtyMinX, DirtyMaxX);
  end
  else
  begin
    if tag > 1 then NewPathCost := -2
    else NewPathCost := 32767;
    ChangedCount := 0;
    NeedFullQuadTree := False;
    NeedCheckDirty := False;
    DirtyMinX := MaxX;
    DirtyMaxX := MinX;
    DirtyMinY := MaxY;
    DirtyMaxY := MinY;
    for CY := MinY to MaxY do
    begin
      if BlockSz > 0 then BlockY := CY div BlockSz else BlockY := MaxDirtyY + 1;
      CellPtr := @World.Cells[CY, MinX];
      PathPtr := @World.FPathGrid[CY, MinX];
      for CX := MinX to MaxX do
      begin
        Cell := CellPtr^;
        if Cell.Priority <> tag then
        begin
          if TrackChanges then
          begin
            Inc(ChangedCount);
            if not NeedFullQuadTree then
            begin
              if ChangedCount <= cFullQuadTreeThreshold then
                World.RecalcCellQuadTreesByTag(CY, CX, tag)
              else
                NeedFullQuadTree := True;
            end;
          end;
          Cell.Priority := tag;
          if BlockY <= MaxDirtyY then
          begin
            BlockX := CX div BlockSz;
            if BlockX <= MaxDirtyX then
            begin
              if tag > 1 then
                World.FDirtyGrid[BlockY, BlockX].HasDetail := True
              else if (tag = 1) or World.FDirtyGrid[BlockY, BlockX].HasDetail then
              begin
                NeedCheckDirty := True;
                if CX < DirtyMinX then DirtyMinX := CX;
                if CX > DirtyMaxX then DirtyMaxX := CX;
                if CY < DirtyMinY then DirtyMinY := CY;
                if CY > DirtyMaxY then DirtyMaxY := CY;
              end;
            end;
          end;
        end;
        PathPtr^.Cost := NewPathCost;
        Inc(CellPtr);
        Inc(PathPtr);
      end;
    end;
    if NeedFullQuadTree then World.RecalcAllQuadTrees;
    if NeedCheckDirty then World.UpdateRectPathCellChanged(DirtyMinY, DirtyMaxY, DirtyMinX, DirtyMaxX);
  end;
end;
{ @end $689F04 }

{ @routine $68A0D8 DScriptMapDrawCustomMaskCollision }
procedure DScriptMapDrawCustomMaskCollision(x, y, angle: Single; tag: Integer); stdcall;
var
  Cell: TCellPoint;
begin
  Cell := DMScript.FProject.FMap.FWorld.PositionToWorld(AffineVectorMake(x, 0, y));
  DMScript.FProject.FMap.FWorld.DrawMask(MaskObject, Cell.X, Cell.Y, OSWGeometry.DegToRad(angle), tag);
end;
{ @end $68A0D8 }

{ @routine $68A144 DScriptMapDrawCustomMaskCollisionInGameObject }
procedure DScriptMapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag: Integer); stdcall;
var
  Target: TXGameObject;
  Cell: TCellPoint;
  World: TXWorld;
  Direction: TAffineVector;
  Angle, Radius: Integer;
begin
  Target := DMScript.GetGameObjectByHandle(gohandle);
  if Target <> nil then
  begin
    Cell := DMScript.FProject.FMap.FWorld.PositionToWorld(Target.FPosition.GetAsAffineVector);
    Direction := Target.GetVirtualDirectionTransformed;
    Angle := OSWGeometry.Round(OSWGeometry.RadToDeg(OSWGeometry.ArcCos(VectorAngleCosine(Direction, XVector))));
    if VectorCrossProduct(Direction, XVector)[1] < 0 then Angle := 360 - Angle;
    DMScript.FProject.FMap.FWorld.DrawMask(MaskObject, Cell.X, Cell.Y, OSWGeometry.DegToRad(Angle), tag);
    Radius := OSWGeometry.MaxInteger(MaskObject.Width, MaskObject.Height);
    Radius := Radius div 2 + 1;
    World := DMScript.FProject.FMap.FWorld;
    World.FPriorityProbe.Path.ClearMapCells(Cell.Y - Radius, Cell.X - Radius,
      Cell.Y + Radius, Cell.X + Radius);
  end;
end;
{ @end $68A144 }

{ @routine $68A288 DScriptMapSetCustomMaskSize }
procedure DScriptMapSetCustomMaskSize(w, h: Integer); stdcall;
begin
  MaskObject.SetSize(h, w);
  MaskObject.Clear;
end;
{ @end $68A288 }

{ @routine $68A2AC DScriptMapSetCustomMaskItem }
procedure DScriptMapSetCustomMaskItem(x, y: Integer; val: Boolean); stdcall;
begin
  if IsInRangeI(x, 0, MaskObject.Width - 1) then
    if IsInRangeI(y, 0, MaskObject.Height - 1) then
      MaskObject.SetItem(y, x, val);
end;
{ @end $68A2AC }

{ @routine $68A2F8 DScriptMapStateAdd }
procedure DScriptMapStateAdd(const state: AnsiString); stdcall;
var
  NewState: TXDWSState;
begin
  NewState := TXDWSState.Create;
  NewState.FName := state;
  DMScript.FProject.FMap.StateMachine.AddState(NewState);
end;
{ @end $68A2F8 }

{ @routine $68A330 DScriptMapStateAddCodeLine }
procedure DScriptMapStateAddCodeLine(const state, codeline: AnsiString); stdcall;
var
  ScriptState: TXDWSState;
begin
  ScriptState := TXDWSState(DMScript.FProject.FMap.StateMachine.StateByName(state));
  if ScriptState = nil then
  begin
    ScriptState := TXDWSState.Create;
    ScriptState.FName := state;
    DMScript.FProject.FMap.StateMachine.AddState(ScriptState);
  end;
  ScriptState.FCode.Add(codeline);
end;
{ @end $68A330 }

{ @routine $68A394 DScriptMapSetInitState }
procedure DScriptMapSetInitState(const state: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.FInitState := state;
end;
{ @end $68A394 }

{ @routine $68A3B4 DScriptMapGetInitState }
function DScriptMapGetInitState: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FMap.FInitState;
end;
{ @end $68A3B4 }

{ @routine $68A3D4 DScriptMapSetSaveState }
procedure DScriptMapSetSaveState(const state: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.FSaveState := state;
end;
{ @end $68A3D4 }

{ @routine $68A3F4 DScriptMapGetSaveState }
function DScriptMapGetSaveState: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FMap.FSaveState;
end;
{ @end $68A3F4 }

{ @routine $68A414 DScriptMapSetLoadState }
procedure DScriptMapSetLoadState(const state: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.FLoadState := state;
end;
{ @end $68A414 }

{ @routine $68A434 DScriptMapGetLoadState }
function DScriptMapGetLoadState: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FMap.FLoadState;
end;
{ @end $68A434 }

{ @routine $68A454 DScriptMapSetLoadFullState }
procedure DScriptMapSetLoadFullState(const state: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.FLoadFullState := state;
end;
{ @end $68A454 }

{ @routine $68A474 DScriptMapGetLoadFullState }
function DScriptMapGetLoadFullState: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FMap.FLoadFullState;
end;
{ @end $68A474 }

{ @routine $68A494 DScriptMapSetStateMachineStore }
procedure DScriptMapSetStateMachineStore(const val: Boolean); stdcall;
begin
  DMScript.FProject.FMap.FStateMachineStore := val;
end;
{ @end $68A494 }

{ @routine $68A4AC DScriptMapGetStateMachineStore }
function DScriptMapGetStateMachineStore: Boolean; stdcall;
begin
  Result := DMScript.FProject.FMap.FStateMachineStore;
end;
{ @end $68A4AC }

{ @routine $68A4BC DScriptMapSetStackStore }
procedure DScriptMapSetStackStore(const val: Boolean); stdcall;
begin
  DMScript.FProject.FMap.FStackStore := val;
end;
{ @end $68A4BC }

{ @routine $68A4D4 DScriptMapGetStackStore }
function DScriptMapGetStackStore: Boolean; stdcall;
begin
  Result := DMScript.FProject.FMap.FStackStore;
end;
{ @end $68A4D4 }

{ @routine $68A4E4 DScriptMapSetStateMachineReset }
procedure DScriptMapSetStateMachineReset(const val: Boolean); stdcall;
begin
  DMScript.FProject.FMap.FStateMachineReset := val;
end;
{ @end $68A4E4 }

{ @routine $68A4FC DScriptMapGetStateMachineReset }
function DScriptMapGetStateMachineReset: Boolean; stdcall;
begin
  Result := DMScript.FProject.FMap.FStateMachineReset;
end;
{ @end $68A4FC }

{ @routine $68A50C DScriptMapSetInfoStructStore }
procedure DScriptMapSetInfoStructStore(const val: Boolean); stdcall;
begin
  DMScript.FProject.FMap.FInfoStructStore := val;
end;
{ @end $68A50C }

{ @routine $68A528 DScriptMapGetInfoStructStore }
function DScriptMapGetInfoStructStore: Boolean; stdcall;
begin
  Result := DMScript.FProject.FMap.FInfoStructStore;
end;
{ @end $68A528 }

{ @routine $68A53C DScriptMapSetInfoStructReset }
procedure DScriptMapSetInfoStructReset(const val: Boolean); stdcall;
begin
  DMScript.FProject.FMap.FInfoStructReset := val;
end;
{ @end $68A53C }

{ @routine $68A558 DScriptMapGetInfoStructReset }
function DScriptMapGetInfoStructReset: Boolean; stdcall;
begin
  Result := DMScript.FProject.FMap.FInfoStructReset;
end;
{ @end $68A558 }

{ @routine $68A56C DScriptMapGetInitMachineFileName }
function DScriptMapGetInitMachineFileName: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FMap.StateMachine.FFileScript;
end;
{ @end $68A56C }

{ @routine $68A58C DScriptMapGenerateUniqueId }
procedure DScriptMapGenerateUniqueId; stdcall;
begin
  DMScript.FProject.FMap.GenerateUniqueId;
end;
{ @end $68A58C }

{ @routine $68A5A0 DScriptGetMapUniqueId }
function DScriptGetMapUniqueId: AnsiString; stdcall;
begin
  Result := AnsiString(DMScript.FProject.FMap.FMapId);
end;
{ @end $68A5A0 }

{ @routine $68A5C0 DScriptClearTrackNodeList }
procedure DScriptClearTrackNodeList(const group: AnsiString); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  TrackNodeList: TXTrackNodeList;
  I: Integer;
  Node: TXTrackNode;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  TrackNodeList := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList;
  if TrackNodeList <> nil then
    for I := TrackNodeList.Count - 1 downto 0 do
    begin
      Node := TrackNodeList.GetTrackNode(I);
      if (Node <> nil) and ((group = '') or SameText(Node.GroupName, group)) then
        ScriptUnregisterObj(Node);
    end;
  {$ENDIF}{$ENDIF}
  DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.ClearByGroup(group);
end;
{ @end $68A5C0 }

{ @routine $68A5E8 DScriptAddTrackNode }
function DScriptAddTrackNode(const group: AnsiString; const x, y, z: Single; const alayer: Integer): Integer; stdcall;
begin
  Result := MapObjToScriptHandle(DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.AddTrackNode(group, x, y, z, alayer, True));
end;
{ @end $68A5E8 }

{ @routine $68A61C DScriptAddTrackNodeCheckPos }
function DScriptAddTrackNodeCheckPos(const group: AnsiString; const x, y, z: Single; const alayer: Integer; const checkpos: Boolean): Integer; stdcall;
begin
  Result := MapObjToScriptHandle(DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.AddTrackNode(group, x, y, z, alayer, checkpos));
end;
{ @end $68A61C }

{ @routine $68A654 DScriptGetTrackNodeCount }
function DScriptGetTrackNodeCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.Count;
end;
{ @end $68A654 }

{ @routine $68A670 DScriptGetTrackNodeHandleByIndex }
function DScriptGetTrackNodeHandleByIndex(const index: Integer): Integer; stdcall;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    if (index > -1) and (index < Count) then
      Result := MapObjToScriptHandle(GetTrackNode(index))
    else
      Result := 0;
  end;
end;
{ @end $68A670 }

{ @routine $68A6B0 DScriptGetTrackNodeHandleByPosition }
function DScriptGetTrackNodeHandleByPosition(const x, y, z: Single): Integer; stdcall;
begin
  Result := MapObjToScriptHandle(DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.GetTrackNodeByPosition(AffineVectorMake(x, y, z)));
end;
{ @end $68A6B0 }

{ @routine $68A6F0 DScriptGetTrackNodePositionByIndex }
procedure DScriptGetTrackNodePositionByIndex(const index: Integer; var x, y, z: Single); stdcall;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    if (index > -1) and (index < Count) then
    begin
      x := GetTrackNode(index).Position[0];
      y := GetTrackNode(index).Position[1];
      z := GetTrackNode(index).Position[2];
    end
    else
    begin
      x := 0;
      y := 0;
      z := 0;
    end;
  end;
end;
{ @end $68A6F0 }

{ @routine $68A76C DScriptGetTrackNodeHandleByGOHandle }
function DScriptGetTrackNodeHandleByGOHandle(const gohandle: Integer): Integer; stdcall;
var
  Target: TXGameObject;
  Position: TAffineVector;
begin
  Target := DMScript.GetGameObjectByHandle(gohandle);
  if Target <> nil then
  begin
    Position := Target.FPosition.GetAsAffineVector;
    Result := MapObjToScriptHandle(DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.GetTrackNodeByPosition(Position));
  end;
end;
{ @end $68A76C }

{ @routine $68A7BC DScriptConnectTrackNodesByHandle }
procedure DScriptConnectTrackNodesByHandle(const tnhandle1, tnhandle2: Integer); stdcall;
var
  TrackNodeList: TXTrackNodeList;
  TrackNode: TXTrackNode;
  OtherTrackNode: TXTrackNode;
begin
  TrackNodeList := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList;
  TrackNode := DMScript.GetTrackNodeByHandle(tnhandle1);
  OtherTrackNode := DMScript.GetTrackNodeByHandle(tnhandle2);
  if (TrackNode <> nil) and (OtherTrackNode <> nil) then
    TrackNodeList.AddConnection(TrackNode, OtherTrackNode);
end;
{ @end $68A7BC }

{ @routine $68A810 DScriptOneSideConnectTrackNodesByHandle }
procedure DScriptOneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2: Integer); stdcall;
var
  TrackNodeList: TXTrackNodeList;
  TrackNode: TXTrackNode;
  OtherTrackNode: TXTrackNode;
begin
  TrackNodeList := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList;
  TrackNode := DMScript.GetTrackNodeByHandle(tnhandle1);
  OtherTrackNode := DMScript.GetTrackNodeByHandle(tnhandle2);
  if (TrackNode <> nil) and (OtherTrackNode <> nil) then
    TrackNodeList.AddOneSideConnection(TrackNode, OtherTrackNode);
end;
{ @end $68A810 }

{ @routine $68A864 DScriptReflectTrackNodeConnections }
procedure DScriptReflectTrackNodeConnections; stdcall;
begin
  DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.ReflectTrackNodeConnections;
end;
{ @end $68A864 }

{ @routine $68A880 DScriptBreakConnectionsByTrackNodes }
procedure DScriptBreakConnectionsByTrackNodes(dist: Single); stdcall;
begin
  DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.BreakConnectionsByTrackNodes(dist);
end;
{ @end $68A880 }

{ @routine $68A8A8 DScriptGetTrackNodeNeighboursCountByHandle }
function DScriptGetTrackNodeNeighboursCountByHandle(const tnhandle: Integer): Integer; stdcall;
var
  TrackNode: TXTrackNode;
begin
  TrackNode := DMScript.GetTrackNodeByHandle(tnhandle);
  if TrackNode <> nil then
    Result := TrackNode.Links.Count
  else
    Result := 0;
end;
{ @end $68A8A8 }

{ @routine $68A8CC DScriptGetTrackNodeNeighbourHandleByHandleByIndex }
function DScriptGetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle: Integer; const index: Integer): Integer; stdcall;
var
  Node: TXTrackNode;
begin
  Node := DMScript.GetTrackNodeByHandle(tnhandle);
  if Node <> nil then Result := MapObjToScriptHandle(TObject(Node.Links.Items[index]))
  else Result := 0;
end;
{ @end $68A8CC }

{ @routine $68A8F8 DScriptGetTrackNodePositionByHandle }
procedure DScriptGetTrackNodePositionByHandle(const tnhandle: Integer; var x, y, z: Single); stdcall;
var
  TrackNode: TXTrackNode;
begin
  TrackNode := DMScript.GetTrackNodeByHandle(tnhandle);
  if TrackNode <> nil then
  begin
    x := TrackNode.Position[0];
    y := TrackNode.Position[1];
    z := TrackNode.Position[2];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;
{ @end $68A8F8 }

{ @routine $68A93C DScriptGetLayerTrackNodesCount }
function DScriptGetLayerTrackNodesCount(const layer: Integer): Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.GetLayerTrackNodesCount(layer);
end;
{ @end $68A93C }

{ @routine $68A964 DScriptGetTrackNodeHandleByLayerByIndex }
function DScriptGetTrackNodeHandleByLayerByIndex(const layer, index: Integer): Integer; stdcall;
begin
  Result := MapObjToScriptHandle(DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.GetTrackNodeByLayerByIndex(layer, index));
end;
{ @end $68A964 }

{ @routine $68A98C DScriptGetTrackNodePathByHandle }
function DScriptGetTrackNodePathByHandle(const tnhandle1, tnhandle2: Integer): Boolean; stdcall;
var
  TrackNodeList: TXTrackNodeList;
  TrackNode: TXTrackNode;
  OtherTrackNode: TXTrackNode;
begin
  TrackNodeList := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList;
  TrackNode := DMScript.GetTrackNodeByHandle(tnhandle1);
  OtherTrackNode := DMScript.GetTrackNodeByHandle(tnhandle2);
  if (TrackNode <> nil) and (OtherTrackNode <> nil) then
    Result := TrackNodeList.GetTrackNodePath(TrackNode, OtherTrackNode, True)
  else
    Result := False;
end;
{ @end $68A98C }

{ @routine $68A9E4 DScriptGetTrackNodeLayerByHandle }
function DScriptGetTrackNodeLayerByHandle(const tnhandle: Integer): Integer; stdcall;
var
  TrackNode: TXTrackNode;
begin
  TrackNode := DMScript.GetTrackNodeByHandle(tnhandle);
  if TrackNode <> nil then
    Result := TrackNode.Kind
  else
    Result := 0;
end;
{ @end $68A9E4 }

{ @routine $68AA04 DScriptSetTrackNodePositionByHandle }
procedure DScriptSetTrackNodePositionByHandle(const tnhandle: Integer; x, y, z: Single); stdcall;
var
  TrackNode: TXTrackNode;
begin
  TrackNode := DMScript.GetTrackNodeByHandle(tnhandle);
  if TrackNode <> nil then
    TrackNode.SetPosition(AffineVectorMake(x, y, z));
end;
{ @end $68AA04 }

{ @routine $68AA40 DScriptTrackNodePathExistByHandle }
function DScriptTrackNodePathExistByHandle(const tnhandle1, tnhandle2: Integer): Boolean; stdcall;
var
  TrackNodeList: TXTrackNodeList;
  TrackNode: TXTrackNode;
  OtherTrackNode: TXTrackNode;
begin
  TrackNodeList := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList;
  TrackNode := DMScript.GetTrackNodeByHandle(tnhandle1);
  OtherTrackNode := DMScript.GetTrackNodeByHandle(tnhandle2);
  if (TrackNode <> nil) and (OtherTrackNode <> nil) then
    Result := TrackNodeList.PathExist(TrackNode, OtherTrackNode)
  else
    Result := False;
end;
{ @end $68AA40 }

{ @routine $68AA98 DScriptGetTrackNodesConnectedByHandle }
function DScriptGetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2: Integer): Boolean; stdcall;
var
  FirstNode, SecondNode: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    FirstNode := DMScript.GetTrackNodeByHandle(tnhandle1);
    SecondNode := DMScript.GetTrackNodeByHandle(tnhandle2);
    if (FirstNode <> nil) and (SecondNode <> nil) then
    begin
      if (FirstNode.Links.IndexOf(SecondNode) > -1) or (SecondNode.Links.IndexOf(FirstNode) > -1) then
        Result := True
      else Result := False;
    end
    else
      Result := False;
  end;
end;
{ @end $68AA98 }

{ @routine $68AB04 DScriptGetTrackNodesCountByGroup }
function DScriptGetTrackNodesCountByGroup(const agroup: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.GetTrackNodesCountByGroup(agroup);
end;
{ @end $68AB04 }

{ @routine $68AB2C DScriptSetTrackNodeBoundedByHandle }
procedure DScriptSetTrackNodeBoundedByHandle(const tnhandle: Integer; const cbounded: Boolean); stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then
      Node.DirectionLimited := cbounded;
  end;
end;
{ @end $68AB2C }

{ @routine $68AB60 DScriptSetTrackNodeBoundingPositionByHandle }
procedure DScriptSetTrackNodeBoundingPositionByHandle(const tnhandle: Integer; const posx: Single; const posy: Single; const posz: Single); stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then Node.DirectionOrigin := AffineVectorMake(posx, posy, posz);
  end;
end;
{ @end $68AB60 }

{ @routine $68ABBC DScriptSetTrackNodeBoundingDirectionByHandle }
procedure DScriptSetTrackNodeBoundingDirectionByHandle(const tnhandle: Integer; const dirx: Single; const diry: Single; const dirz: Single); stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then Node.Direction := AffineVectorMake(dirx, diry, dirz);
  end;
end;
{ @end $68ABBC }

{ @routine $68AC18 DScriptSetTrackNodeFOVByHandle }
procedure DScriptSetTrackNodeFOVByHandle(const tnhandle: Integer; const fov: Single); stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then
      Node.DirectionAngle := fov;
  end;
end;
{ @end $68AC18 }

{ @routine $68AC4C DScriptGetTrackNodeNameByHandle }
function DScriptGetTrackNodeNameByHandle(const tnhandle: Integer): AnsiString; stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then
      Result := Node.Name
    else
      Result := '';
  end;
end;
{ @end $68AC4C }

{ @routine $68AC98 DScriptSetTrackNodeNameByHandle }
procedure DScriptSetTrackNodeNameByHandle(const tnhandle: Integer; const aname: AnsiString); stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then
      Node.Name := aname;
  end;
end;
{ @end $68AC98 }

{ @routine $68ACD8 DScriptGetTrackNodeTPCount }
function DScriptGetTrackNodeTPCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.Path.Count;
end;
{ @end $68ACD8 }

{ @routine $68ACF8 DScriptGetTrackNodeTPByIndex }
procedure DScriptGetTrackNodeTPByIndex(const tpIndex: Integer; var x, y: Single); stdcall;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    if tpIndex < Path.Count then
    begin
      x := Path.Get(tpIndex)[0];
      y := Path.Get(tpIndex)[2];
    end
    else
    begin
      x := 0;
      y := 0;
    end;
  end;
end;
{ @end $68ACF8 }

{ @routine $68AD64 DScriptGetNearestTrackNodeHandle }
function DScriptGetNearestTrackNodeHandle(const x, y: Single; layer: Integer): Integer; stdcall;
begin
  Result := MapObjToScriptHandle(DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.GetNearestTrackNode(x, y, layer));
end;
{ @end $68AD64 }

{ @routine $68AD90 DScriptGetTrackNodeEnabledByHandle }
function DScriptGetTrackNodeEnabledByHandle(const tnhandle: Integer): Boolean; stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then
    begin
      Result := Node.Enabled;
      Exit;
    end
    else
      Result := False;
  end;
end;
{ @end $68AD90 }

{ @routine $68ADC8 DScriptSetTrackNodeEnabledByHandle }
procedure DScriptSetTrackNodeEnabledByHandle(const tnhandle: Integer; const aenabled: Boolean); stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then
      Node.Enabled := aenabled;
  end;
end;
{ @end $68ADC8 }

{ @routine $68ADFC DScriptGetTrackNodeDistFactorByHandle }
function DScriptGetTrackNodeDistFactorByHandle(const tnhandle: Integer): Single; stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then
    begin
      Result := Node.Weight;
      Exit;
    end
    else
      Result := 1.0;
  end;
end;
{ @end $68ADFC }

{ @routine $68AE40 DScriptSetTrackNodeDistFactorByHandle }
procedure DScriptSetTrackNodeDistFactorByHandle(const tnhandle: Integer; const adistfactor: Single); stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then
      Node.Weight := adistfactor;
  end;
end;
{ @end $68AE40 }

{ @routine $68AE74 DScriptGetTrackNodePathLength }
function DScriptGetTrackNodePathLength: Single; stdcall;
begin
  Result := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.PathCost;
end;
{ @end $68AE74 }

{ @routine $68AE98 DScriptDeleteTrackNodeByIndex }
procedure DScriptDeleteTrackNodeByIndex(const index: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  TrackNodeList: TXTrackNodeList;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  TrackNodeList := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList;
  if (TrackNodeList <> nil) and (index >= 0) and (index < TrackNodeList.Count) then
    ScriptUnregisterObj(TrackNodeList.GetTrackNode(index));
  {$ENDIF}{$ENDIF}
  DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.DeleteTrackNode(index);
end;
{ @end $68AE98 }

{ @routine $68AEC0 DScriptGetTrackNodeIndexByHandle }
function DScriptGetTrackNodeIndexByHandle(const tnhandle: Integer): Integer; stdcall;
var
  Node: TXTrackNode;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList do
  begin
    Node := DMScript.GetTrackNodeByHandle(tnhandle);
    if Node <> nil then
    begin
      Result := Node.ID;
      Exit;
    end
    else
      Result := -1;
  end;
end;
{ @end $68AEC0 }

{ @routine $68AEF8 DScriptGetTrackNodeIndexByName }
function DScriptGetTrackNodeIndexByName(const name: AnsiString): Integer; stdcall;
var
  TrackNode: TXTrackNode;
begin
  TrackNode := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.GetTrackNodeByName(name);
  if TrackNode <> nil then
    Result := TrackNode.ID
  else
    Result := -1;
end;
{ @end $68AEF8 }

{ @routine $68AF2C DScriptGetTrackNodeNameByIndex }
function DScriptGetTrackNodeNameByIndex(const index: Integer): AnsiString; stdcall;
var
  TrackNode: TXTrackNode;
begin
  TrackNode := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.GetTrackNode(index);
  if TrackNode <> nil then
    Result := TrackNode.Name
  else
    Result := '';
end;
{ @end $68AF2C }

{ @routine $68AF74 DScriptSetTrackNodeNameByIndex }
procedure DScriptSetTrackNodeNameByIndex(const index: Integer; const name: AnsiString); stdcall;
var
  TrackNode: TXTrackNode;
begin
  TrackNode := DMScript.FProject.FMap.FWorld.FTrackNodes.GetActiveTrackNodeList.GetTrackNode(index);
  if TrackNode <> nil then
    TrackNode.Name := name;
end;
{ @end $68AF74 }

{ @routine $68AFAC DScriptGetOrCreateTrackNodeList }
function DScriptGetOrCreateTrackNodeList(index: Integer): Integer; stdcall;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes do
  begin
    if (index > -1) and (index < Count) then
    begin
      Result := MapObjToScriptHandle(GetTrackNodeList(index));
      SelectedIndex := index;
    end
    else Result := MapObjToScriptHandle(AddTrackNodeList);
  end;
end;
{ @end $68AFAC }

{ @routine $68AFEC DScriptSetActiveTrackNodeList }
procedure DScriptSetActiveTrackNodeList(index: Integer); stdcall;
begin
  with DMScript.FProject.FMap.FWorld.FTrackNodes do
    if (index > -1) and (index < Count) then SelectedIndex := index;
end;
{ @end $68AFEC }

{ @routine $68B018 DScriptGetActiveTrackNodeListIndex }
function DScriptGetActiveTrackNodeListIndex: Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.FWorld.FTrackNodes.SelectedIndex;
end;
{ @end $68B018 }

{ @routine $68B030 DScriptGetMapInitMachineHandle }
function DScriptGetMapInitMachineHandle: Integer; stdcall;
begin
  Result := MapObjToScriptHandle(DMScript.FProject.FMap.StateMachine);
end;
{ @end $68B030 }

{ @routine $68B040 DScriptMapInitMachineLoadFromFile }
procedure DScriptMapInitMachineLoadFromFile(const val: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.StateMachine.LoadFromTextFile(val);
end;
{ @end $68B040 }

{ @routine $68B060 DScriptPathDataThreadTerminate }
procedure DScriptPathDataThreadTerminate; stdcall;
begin
  DMScript.FProject.FMap.FWorld.PathDataThreadTerminate;
end;
{ @end $68B060 }

{ @routine $68B074 DScriptPathDataThreadResume }
procedure DScriptPathDataThreadResume; stdcall;
begin
  DMScript.FProject.FMap.FWorld.PathDataThreadResume;
end;
{ @end $68B074 }

{ @routine $68B088 DScriptPathDataThreadSuspend }
procedure DScriptPathDataThreadSuspend; stdcall;
begin
  DMScript.FProject.FMap.FWorld.PathDataThreadSuspend;
end;
{ @end $68B088 }

{ @routine $68B09C DScriptPathDataThreadSuspended }
function DScriptPathDataThreadSuspended: Boolean; stdcall;
begin
  Result := DMScript.FProject.FMap.FWorld.PathDataThreadSuspended;
end;
{ @end $68B09C }

{ @routine $68B0B0 DScriptPathDataThreadSafeClean }
procedure DScriptPathDataThreadSafeClean; stdcall;
begin
  DMScript.FProject.FMap.FWorld.PathDataThreadClean;
end;
{ @end $68B0B0 }

{ @routine $68B0C4 DScriptPathDataThreadDeltaPriority }
procedure DScriptPathDataThreadDeltaPriority(const val: Integer); stdcall;
begin
  DMScript.FProject.FMap.FWorld.SetPathDataThreadDeltaPriority(val);
end;
{ @end $68B0C4 }

{ @routine $68B0E4 DScriptPathDataThreadDynamicPriority }
procedure DScriptPathDataThreadDynamicPriority(const val: Boolean); stdcall;
begin
  DMScript.FProject.FMap.FWorld.SetPathDataThreadDynamicPriority(val);
end;
{ @end $68B0E4 }

{ @routine $68B104 DScriptPathDataThreadStaticPriority }
procedure DScriptPathDataThreadStaticPriority(const val: Integer); stdcall;
begin
  DMScript.FProject.FMap.FWorld.SetPathDataThreadStaticPriority(val);
end;
{ @end $68B104 }

{ @routine $68B124 DScriptPathDataThreadMinPriority }
procedure DScriptPathDataThreadMinPriority(const val: Integer); stdcall;
begin
  DMScript.FProject.FMap.FWorld.SetPathDataThreadMinPriority(val);
end;
{ @end $68B124 }

{ @routine $68B144 DScriptPathDataThreadMaxPriority }
procedure DScriptPathDataThreadMaxPriority(const val: Integer); stdcall;
begin
  DMScript.FProject.FMap.FWorld.SetPathDataThreadMaxPriority(val);
end;
{ @end $68B144 }

{ @routine $68B164 DScriptPathDataThreadSleepLength }
procedure DScriptPathDataThreadSleepLength(const val: Integer); stdcall;
begin
  DMScript.FProject.FMap.FWorld.SetPathDataThreadSleepLength(val);
end;
{ @end $68B164 }

{ @routine $68B184 DScriptPathDataThreadSleepStep }
procedure DScriptPathDataThreadSleepStep(const val: Integer); stdcall;
begin
  DMScript.FProject.FMap.FWorld.SetPathDataThreadSleepStep(val);
end;
{ @end $68B184 }

{ @routine $68B1A4 DScriptPathDataThreadCount }
function DScriptPathDataThreadCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.FWorld.PathDataThreadCount;
end;
{ @end $68B1A4 }

{ @routine $68B1B8 DScriptMapUniqIdCounter }
function DScriptMapUniqIdCounter: Integer; stdcall;
begin
  Result := DMScript.FProject.GetSpacePartition.FUniqIdCounter;
end;
{ @end $68B1B8 }

{ @routine $68B1CC DScriptMapUniqNullIndex }
function DScriptMapUniqNullIndex: Integer; stdcall;
begin
  Result := DMScript.FProject.GetSpacePartition.FUniqNullIndex;
end;
{ @end $68B1CC }

{ @routine $68B1E0 DScriptMapUniqueGOListCount }
function DScriptMapUniqueGOListCount: Integer; stdcall;
begin
  Result := DMScript.FProject.GetSpacePartition.FUniqueObjects.Count;
end;
{ @end $68B1E0 }

{ @routine $68B1F8 DScriptMapUniqueGOListByIndex }
function DScriptMapUniqueGOListByIndex(index: Integer): Integer; stdcall;
begin
  if (index > 0) and (index < DMScript.FProject.GetSpacePartition.FUniqueObjects.Count) then
    Result := MapObjToScriptHandle(TObject(DMScript.FProject.GetSpacePartition.FUniqueObjects.Get(index)))
  else
    Result := 0;
end;
{ @end $68B1F8 }

{ @routine $68B240 DScriptGetMapNextUniqId }
function DScriptGetMapNextUniqId: Integer; stdcall;
begin
  if (DMScript.FProject.GetSpacePartition.FUniqNullIndex > 0) and
    (DMScript.FProject.GetSpacePartition.FUniqNullIndex < DMScript.FProject.GetSpacePartition.FUniqueObjects.Count) and
    (DMScript.FProject.GetSpacePartition.FUniqueObjects.Get(DMScript.FProject.GetSpacePartition.FUniqNullIndex) = nil) then
    Result := DMScript.FProject.GetSpacePartition.FUniqNullIndex
  else Result := DMScript.FProject.GetSpacePartition.FUniqueObjects.Count;
end;
{ @end $68B240 }

{ @routine $68B2E0 DScriptGetMapUseUniqNullIndex }
function DScriptGetMapUseUniqNullIndex: Boolean; stdcall;
begin
  Result := DMScript.FProject.GetSpacePartition.FUseUniqNullIndex;
end;
{ @end $68B2E0 }

{ @routine $68B2F4 DScriptSetMapUseUniqNullIndex }
procedure DScriptSetMapUseUniqNullIndex(const val: Boolean); stdcall;
begin
  DMScript.FProject.GetSpacePartition.SetUseUniqNullIndex(val);
end;
{ @end $68B2F4 }

{ @routine $68B310 DScriptMapAngleCollisionTagClear }
procedure DScriptMapAngleCollisionTagClear; stdcall;
begin
  DMScript.FProject.FMap.GetResource.FAngleCollisionTagCollection.Clear;
end;
{ @end $68B310 }

{ @routine $68B32C DScriptMapAngleCollisionTagCount }
function DScriptMapAngleCollisionTagCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FMap.GetResource.FAngleCollisionTagCollection.Count;
end;
{ @end $68B32C }

{ @routine $68B348 DScriptMapAngleCollisionTagAdd }
function DScriptMapAngleCollisionTagAdd(startangle, endangle: Single; tag: Integer): Integer; stdcall;
var
  Entry: TXAngleCollisionTag;
begin
  Entry := DMScript.FProject.FMap.GetResource.FAngleCollisionTagCollection.AddAngleCollisionTag;
  if Entry <> nil then
  begin
    Entry.FTag := tag;
    Entry.FStartAngle := startangle;
    Entry.FEndAngle := endangle;
  end;
end;
{ @end $68B348 }

{ @routine $68B384 DScriptMapAngleCollisionTagDelete }
procedure DScriptMapAngleCollisionTagDelete(index: Integer); stdcall;
begin
  DMScript.FProject.FMap.GetResource.FAngleCollisionTagCollection.DeleteAngleCollisionTag(index);
end;
{ @end $68B384 }

{ @routine $68B3AC DScriptGetMapAngleCollisionTagByIndex }
procedure DScriptGetMapAngleCollisionTagByIndex(index: Integer; var startangle: Single; var endangle: Single; var tag: Integer); stdcall;
var
  AngleCollisionTag: TXAngleCollisionTag;
begin
  AngleCollisionTag := DMScript.FProject.FMap.GetResource.FAngleCollisionTagCollection.GetAngleCollisionTag(index);
  if AngleCollisionTag <> nil then
  begin
    startangle := AngleCollisionTag.FStartAngle;
    endangle := AngleCollisionTag.FEndAngle;
    tag := AngleCollisionTag.FTag;
  end;
end;
{ @end $68B3AC }

{ @routine $68B3F0 DScriptGetMapAngleCollisionTagExists }
function DScriptGetMapAngleCollisionTagExists(tag: Integer): Boolean; stdcall;
begin
  Result := DMScript.FProject.FMap.GetResource.FAngleCollisionTagCollection.TagExists(tag);
end;
{ @end $68B3F0 }

{ @routine $68B418 DScriptGetMapAngleCollisionTagByAngle }
function DScriptGetMapAngleCollisionTagByAngle(angle: Single): Integer; stdcall;
begin
  DMScript.FProject.FMap.GetResource.FAngleCollisionTagCollection.GetTagByAngle(angle);
end;
{ @end $68B418 }

{ @routine $68B444 DScriptMapAngleCollisionTagLoadFromFile }
procedure DScriptMapAngleCollisionTagLoadFromFile(const filename: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.GetResource.FAngleCollisionTagCollection.LoadFromFile(filename);
end;
{ @end $68B444 }

{ @routine $68B46C DScriptMapAngleCollisionTagSaveToFile }
procedure DScriptMapAngleCollisionTagSaveToFile(const filename: AnsiString); stdcall;
begin
  DMScript.FProject.FMap.GetResource.FAngleCollisionTagCollection.SaveToFile(filename);
end;
{ @end $68B46C }

{ @routine $68B494 DScriptMapReplaceTiles }
function DScriptMapReplaceTiles(const oldtileind, newtileind: Integer; const swap: Boolean): Integer; stdcall;
var
  X, Y, I, J, W, H, SeasonCount: Integer;
  Terrain: TXTerrain;
  TD: TXTerrainData;
  AnyChanged: Boolean;
begin
  Result := 0;
  SeasonCount := DMScript.FProject.FMap.FSeasonSet.GetDefaultSeason.Count;
  if (oldtileind >= 0) and (oldtileind < SeasonCount) and
    (newtileind >= 0) and (newtileind < SeasonCount) then
  begin
    Terrain := DMScript.FProject.FMap.GetTerrain;
    TD := Terrain.TerrainData;
    W := TD.Width;
    H := TD.Height;
    AnyChanged := False;
    for X := 0 to W - 1 do
      for Y := 0 to H - 1 do
        for I := 0 to 1 do
          for J := 0 to 1 do
            if TD.Surfaces[X, Y].Corners[I, J] = oldtileind then
            begin
              TD.Surfaces[X, Y].Corners[I, J] := newtileind;
              AnyChanged := True;
            end
            else if swap and (TD.Surfaces[X, Y].Corners[I, J] = newtileind) then
            begin
              TD.Surfaces[X, Y].Corners[I, J] := oldtileind;
              AnyChanged := True;
            end;
    if AnyChanged and (Terrain.FHeightField <> nil) then
      Terrain.FHeightField.DoChangeSectors;
  end;
end;
{ @end $68B494 }

{ @routine $68B5FC DScriptMapGetTileBlockByTileIndex }
function DScriptMapGetTileBlockByTileIndex(const index: Integer): AnsiString; stdcall;
var
  Season: TXTerrainSet;
  Block: TXTileBlock;
begin
  Season := DMScript.FProject.FMap.FSeasonSet.GetDefaultSeason;
  if Cardinal(index) < Cardinal(Season.Tiles.Count) then
  begin
    Block := TXTileBlock(Season.Tiles.List^[index]);
    if Block = nil then Block := Season.NullTile;
    Result := Block.FTileBlockName;
  end
  else
    Result := '';
end;
{ @end $68B5FC }

{ @routine $68B65C DScriptMapGetTileIndexByTileBlock }
function DScriptMapGetTileIndexByTileBlock(const tile: AnsiString): Integer; stdcall;
var
  Season: TXTerrainSet;
  I, Cnt, Slot, CachedIdx: Integer;
  Block: TXTileBlock;
begin
  Result := -1;
  Season := DMScript.FProject.FMap.FSeasonSet.GetDefaultSeason;
  Cnt := Season.Tiles.Count;
  if Cnt <= 0 then Exit;
  Slot := Integer(HashAsciiLower(tile) and TILE_BLOCK_CACHE_MASK);
  if (gTileBlockCache[Slot].Season = Pointer(Season)) and
     (gTileBlockCache[Slot].Count = Cnt) then
  begin
    CachedIdx := gTileBlockCache[Slot].TileIndex;
    if Cardinal(CachedIdx) < Cardinal(Cnt) then
    begin
      Block := TXTileBlock(Season.Tiles.List^[CachedIdx]);
      if Block = nil then Block := Season.NullTile;
      if FastAsciiSameText(tile, Block.FTileBlockName) then
      begin
        Result := CachedIdx;
        Exit;
      end;
    end;
  end;
  for I := 0 to Cnt - 1 do
  begin
    Block := TXTileBlock(Season.Tiles.List^[I]);
    if Block = nil then Block := Season.NullTile;
    if FastAsciiSameText(tile, Block.FTileBlockName) then
    begin
      Result := I;
      gTileBlockCache[Slot].Season := Pointer(Season);
      gTileBlockCache[Slot].Count := Cnt;
      gTileBlockCache[Slot].TileIndex := I;
      Exit;
    end;
  end;
end;
{ @end $68B65C }

{ @routine $68B6CC DScriptMapGetAngleByAxisX }
function DScriptMapGetAngleByAxisX(const x, z, dx: Single): Single; stdcall;
begin
  Result := DMScript.FProject.FMap.GetTerrain.GetOnAngleByAxisX(x, z, dx);
end;
{ @end $68B6CC }

{ @routine $68B6FC DScriptMapGetAngleByAxisZ }
function DScriptMapGetAngleByAxisZ(const x, z, dz: Single): Single; stdcall;
begin
  Result := DMScript.FProject.FMap.GetTerrain.GetOnAngleByAxisZ(x, z, dz);
end;
{ @end $68B6FC }

{ @routine $68B72C DScriptNewMap }
procedure DScriptNewMap(const awidth, aheight, atilebrush: Integer); stdcall;
begin
  DMScript.FProject.FResetMapNeeded := True;
  DMScript.FProject.FResetMapWidth := awidth;
  DMScript.FProject.FResetMapHeight := aheight;
  DMScript.FProject.FResetMapSurface := atilebrush;
end;
{ @end $68B72C }

// @unit-initialization $68B7B4
// @unit-finalization $68B778
initialization
  MaskObject := TXCollisionMask.Create(1, 1);
finalization
  MaskObject.Free;
end.
