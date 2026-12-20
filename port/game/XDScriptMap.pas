unit XDScriptMap;
{$I oc3.inc}

{ Script API of the map: map state machine and values, collision tags, custom collision mask, track nodes, path
  thread, unique ids, angle collision tags, tiles: the native unit XDScriptMap (code 0x00686CBC..0x0068B7D6).
  RegisterUnit (0x00686CBC) registers 131 native functions with the script unit through TDSUnit slot $30
  (Sub_0051A78C) with the original declaration strings in the original order; the script engine calls each
  DScript* function (stdcall). The unit initialization creates the 1 x 1 custom collision mask G_00904900, the
  finalization frees it. Translated from this repository's decomp/ recovery and the disassembly of the game binary.
  PORT: script handles are object references kept in a script Integer, exactly as in the 32-bit original. }

interface

uses Classes, SysUtils, dsUnit, XCollisionMask;

var
  G_00904900: TXCollisionMask = nil;            { 0x904900 the custom collision mask of the map scripts }

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_00686CBC(AUnit: TDSUnit): Boolean; inline;

implementation

uses Types, Math, OSWVectorTypes, OSWGeometry, OSWMisc, OSWScene, OSWPersistentClasses, OSWVectorLists, XMath,
  XDMScript, XProject, XResource, XMap, XWorld, XStateMachine, XTrackNode, XGameObject, XPath, XSpacePartition,
  XSeason, XTerrain, XTerrainData, XCollisionTags;

function HandleOf(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

function Obj(H: Integer): TObject; inline;
begin
  Result := TObject(PtrInt(H));
end;

function Script: TXDMScript; inline;
begin
  Result := XDMScript.Sub_00705944;
end;

function Map: TXMap; inline;
begin
  Result := Script.F4C.FMap;
end;

function World: TXWorld; inline;
begin
  Result := Script.F4C.FMap.FWorld;
end;

{ the active track node list of the map world }
function TN: TXTrackNodeList; inline;
begin
  Result := Script.F4C.FMap.FWorld.FTrackNodes.Sub_007E5FA8;
end;

{ track node by script handle (validated, nil if not a track node) }
function NodeOf(H: Integer): TXTrackNode; inline;
begin
  Result := TXTrackNode(Script.Sub_007063AC(Obj(H)));
end;

{ the angle collision tags of the map resource (TXResource +$118) }
function Tags: TXAngleCollisionTagCollection; inline;
begin
  Result := TXAngleCollisionTagCollection(TXResource(Script.F4C.FMap.Sub_00739C20).FAngleCollisionTagCollection);
end;

{ 0x00689994 }
procedure DScriptSetMapValue(const key: AnsiString; const value: AnsiString); stdcall;
begin
  Map.FStateMachine.Sub_00863FD0(key, value);
end;

{ 0x006899B4 }
function DScriptGetMapValue(const key: AnsiString): AnsiString; stdcall;
begin
  Result := Map.FStateMachine.Sub_00863FB4(key);
end;

{ 0x006899D4 }
procedure DScriptSetMapIntValue(const key: AnsiString; value: Integer); stdcall;
begin
  Map.FStateMachine.Sub_008640F4(key, value);
end;

{ 0x006899F4 }
function DScriptGetMapIntValue(const key: AnsiString): Integer; stdcall;
begin
  Result := Map.FStateMachine.Sub_0086409C(key);
end;

{ 0x00689A14 }
procedure DScriptSetMapFloatValue(const key: AnsiString; value: Single); stdcall;
begin
  Map.FStateMachine.Sub_00864040(key, value);
end;

{ 0x00689A34 }
function DScriptGetMapFloatValue(const key: AnsiString): Single; stdcall;
begin
  Result := Map.FStateMachine.Sub_00863FDC(key);
end;

{ 0x00689A5C }
function DScriptGetMapBoolValue(const key: AnsiString): Boolean; stdcall;
begin
  Result := Map.FStateMachine.Sub_0086414C(key);
end;

{ 0x00689A7C }
procedure DScriptSetMapBoolValue(const key: AnsiString; value: Boolean); stdcall;
begin
  Map.FStateMachine.Sub_008641D8(key, value);
end;

{ 0x00689A9C }
procedure DScriptSetMapValueInd(index: Integer; const value: AnsiString); stdcall;
begin
  Map.FStateMachine.Sub_0086422C(index, value);
end;

{ 0x00689ABC }
function DScriptGetMapValueInd(index: Integer): AnsiString; stdcall;
begin
  Result := Map.FStateMachine.Sub_00864210(index);
end;

{ 0x00689ADC }
function DScriptGetMapIntValueInd(index: Integer): Integer; stdcall;
begin
  Result := Map.FStateMachine.Sub_008642F8(index);
end;

{ 0x00689AFC }
procedure DScriptSetMapIntValueInd(index: Integer; value: Integer); stdcall;
begin
  Map.FStateMachine.Sub_00864350(index, value);
end;

{ 0x00689B1C }
function DScriptGetMapFloatValueInd(index: Integer): Single; stdcall;
begin
  Result := Map.FStateMachine.Sub_00864238(index);
end;

{ 0x00689B44 }
procedure DScriptSetMapFloatValueInd(index: Integer; value: Single); stdcall;
begin
  Map.FStateMachine.Sub_0086429C(index, value);
end;

{ 0x00689B64 }
function DScriptGetMapBoolValueInd(index: Integer): Boolean; stdcall;
begin
  Result := Map.FStateMachine.Sub_008643A8(index);
end;

{ 0x00689B84 }
procedure DScriptSetMapBoolValueInd(index: Integer; value: Boolean); stdcall;
begin
  Map.FStateMachine.Sub_0086444C(index, value);
end;

{ 0x00689BA4 }
procedure DScriptMapExecuteState(const state: AnsiString); stdcall;
var
  S: AnsiString;
begin
  S := state;
  Map.FStateMachine.Sub_008638E0(S);
end;

{ 0x00689BFC }
procedure DScriptMapClearStateMachine; stdcall;
begin
  Map.FStateMachine.Sub_008628BC;
end;

{ 0x00689C10 }
procedure DScriptMapClearStates; stdcall;
begin
  Map.FStateMachine.Sub_008628F4;
end;

{ 0x0068A2F8 }
procedure DScriptMapStateAdd(const state: AnsiString); stdcall;
var
  S: TXDWSState;
begin
  S := TXDWSState.Create;
  S.FName := state;
  Map.FStateMachine.Sub_00863B5C(S);
end;

{ 0x0068A330 }
procedure DScriptMapStateAddCodeLine(const state, codeline: AnsiString); stdcall;
var
  S: TXBaseState;
begin
  S := Map.FStateMachine.Sub_00863D4C(state);
  if S = nil then
  begin
    S := TXDWSState.Create;
    S.FName := state;
    Map.FStateMachine.Sub_00863B5C(S);
  end;
  TXDWSState(S).FCode.Add(codeline);
end;

{ 0x0068A394 }
procedure DScriptMapSetInitState(const state: AnsiString); stdcall;
begin
  Map.FInitState := state;
end;

{ 0x0068A3B4 }
function DScriptMapGetInitState: AnsiString; stdcall;
begin
  Result := Map.FInitState;
end;

{ 0x0068A3D4 }
procedure DScriptMapSetSaveState(const state: AnsiString); stdcall;
begin
  Map.FSaveState := state;
end;

{ 0x0068A3F4 }
function DScriptMapGetSaveState: AnsiString; stdcall;
begin
  Result := Map.FSaveState;
end;

{ 0x0068A414 }
procedure DScriptMapSetLoadState(const state: AnsiString); stdcall;
begin
  Map.FLoadState := state;
end;

{ 0x0068A434 }
function DScriptMapGetLoadState: AnsiString; stdcall;
begin
  Result := Map.FLoadState;
end;

{ 0x0068A454 }
procedure DScriptMapSetLoadFullState(const state: AnsiString); stdcall;
begin
  Map.FLoadFullState := state;
end;

{ 0x0068A474 }
function DScriptMapGetLoadFullState: AnsiString; stdcall;
begin
  Result := Map.FLoadFullState;
end;

{ 0x0068A494 }
procedure DScriptMapSetStateMachineStore(const val: Boolean); stdcall;
begin
  Map.FStateMachineStore := val;
end;

{ 0x0068A4AC }
function DScriptMapGetStateMachineStore: Boolean; stdcall;
begin
  Result := Map.FStateMachineStore;
end;

{ 0x0068A4BC }
procedure DScriptMapSetStackStore(const val: Boolean); stdcall;
begin
  Map.FStackStore := val;
end;

{ 0x0068A4D4 }
function DScriptMapGetStackStore: Boolean; stdcall;
begin
  Result := Map.FStackStore;
end;

{ 0x0068A4E4 }
procedure DScriptMapSetStateMachineReset(const val: Boolean); stdcall;
begin
  Map.FStateMachineReset := val;
end;

{ 0x0068A4FC }
function DScriptMapGetStateMachineReset: Boolean; stdcall;
begin
  Result := Map.FStateMachineReset;
end;

{ 0x0068A50C }
procedure DScriptMapSetInfoStructStore(const val: Boolean); stdcall;
begin
  Map.FInfoStructStore := val;
end;

{ 0x0068A528 }
function DScriptMapGetInfoStructStore: Boolean; stdcall;
begin
  Result := Map.FInfoStructStore;
end;

{ 0x0068A53C }
procedure DScriptMapSetInfoStructReset(const val: Boolean); stdcall;
begin
  Map.FInfoStructReset := val;
end;

{ 0x0068A558 }
function DScriptMapGetInfoStructReset: Boolean; stdcall;
begin
  Result := Map.FInfoStructReset;
end;

{ 0x0068A56C }
function DScriptMapGetInitMachineFileName: AnsiString; stdcall;
begin
  Result := Map.FStateMachine.FFileScript;
end;

{ 0x0068A58C }
procedure DScriptMapGenerateUniqueId; stdcall;
begin
  Map.Sub_0073A814;
end;

{ 0x0068A5A0 }
function DScriptGetMapUniqueId: AnsiString; stdcall;
begin
  Result := Map.FUniqueID;
end;

{ 0x00689C24 }
function DScriptGetMapCollisionTag(x, y: Single; buselayers: Boolean): Integer; stdcall;
var
  Cell: TPoint;
  C: TXCell;
  I: Integer;
begin
  Cell := World.Sub_007D9374(OSWGeometry.Sub_004A2144(x, 0, y));
  Result := 0;
  if (Cell.Y >= 0) and (Cell.Y < World.FHeight) and (Cell.X >= 0) and (Cell.X < World.FWidth) then
  begin
    C := World.FCells[Cell.Y][Cell.X];
    Result := C.FTag;
    if buselayers then
      for I := 0 to C.Count - 1 do
        if C.Sub_0089DF30(I) <> nil then
          Result := Math.Max(Result, TXCollisionInterface(C.Sub_0089DF30(I)).FPriority);
  end;
end;

{ 0x00689D58 }
function DScriptGetMapCollisionTagInRadius(x, y: Single; rad: Integer; buselayers: Boolean): Integer; stdcall;
var
  Cell: TPoint;
  C: TXCell;
  I, J, K: Integer;
begin
  Cell := World.Sub_007D9374(OSWGeometry.Sub_004A2144(x, 0, y));
  Result := 0;
  for I := -rad to rad do
    for J := -rad to rad do
      if (Cell.Y + I >= 0) and (World.FHeight > Cell.Y + I) and (Cell.X + J >= 0) and
        (World.FWidth > Cell.X + J) then
      begin
        C := World.FCells[Cell.Y + I][Cell.X + J];
        Result := Math.Max(Result, C.FTag);
        if buselayers then
          for K := 0 to C.Count - 1 do
            if C.Sub_0089DF30(K) <> nil then
              Result := Math.Max(Result, TXCollisionInterface(C.Sub_0089DF30(K)).FPriority);
      end;
end;

{ 0x00689F04 }
procedure DScriptMapDrawCollision(x, y: Single; tag: Integer; radius: Single; round: Boolean); stdcall;
var
  Cell: TPoint;
  R, I, J: Integer;
begin
  Cell := World.Sub_007D9374(OSWGeometry.Sub_004A2144(x, 0, y));
  R := System.Round(radius);
  if &round then
  begin
    for I := -R to R do
      for J := -R to R do
        if (Cell.Y + I >= 0) and (World.FHeight > Cell.Y + I) and (Cell.X + J >= 0) and
          (World.FWidth > Cell.X + J) and (I * I + J * J < radius * radius) then
          World.Sub_007D77BC(Cell.Y + I, Cell.X + J, tag);
  end
  else
    for I := -R to R do
      for J := -R to R do
        if (Cell.Y + I >= 0) and (World.FHeight > Cell.Y + I) and (Cell.X + J >= 0) and
          (World.FWidth > Cell.X + J) then
          World.Sub_007D77BC(Cell.Y + I, Cell.X + J, tag);
  World.Sub_007D95B4(Cell.X - R, Cell.X + R, Cell.Y - R, Cell.Y + R);
end;

{ 0x0068A0D8 }
procedure DScriptMapDrawCustomMaskCollision(x, y, angle: Single; tag: Integer); stdcall;
var
  Cell: TPoint;
begin
  Cell := World.Sub_007D9374(OSWGeometry.Sub_004A2144(x, 0, y));
  World.Sub_007D788C(G_00904900, Cell.X, Cell.Y, OSWGeometry.Sub_004A64E4(angle), tag);
end;

{ 0x0068A144 }
procedure DScriptMapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag: Integer); stdcall;
var
  G: TXGameObject;
  Cell: TPoint;
  D, C: TAffineVector;
  A, R: Integer;
begin
  G := TXGameObject(Script.Sub_00706090(Obj(gohandle)));
  if G <> nil then
  begin
    Cell := World.Sub_007D9374(G.FPosition.AsAffineVector);
    D := G.Sub_007CC45C;
    A := OSWGeometry.Sub_004A6A5C(OSWGeometry.Sub_004A6520(OSWGeometry.Sub_004A67B8(
      OSWGeometry.Sub_004A3528(D, OSWGeometry.XVector))));
    C := OSWGeometry.Sub_004A2A60(D, OSWGeometry.XVector);
    if C[1] < 0 then
      A := 360 - A;
    World.Sub_007D788C(G_00904900, Cell.X, Cell.Y, OSWGeometry.Sub_004A64E4(A), tag);
    R := OSWGeometry.Sub_004A6D18(G_00904900.FWidth, G_00904900.FHeight) div 2 + 1;
    World.FField0642.FPath.Sub_0085C838(Cell.Y - R, Cell.X - R, Cell.Y + R, Cell.X + R);
  end;
end;

{ 0x0068A288 }
procedure DScriptMapSetCustomMaskSize(w, h: Integer); stdcall;
begin
  G_00904900.Sub_0084A1C8(h, w);
  G_00904900.Sub_0084A188;
end;

{ 0x0068A2AC }
procedure DScriptMapSetCustomMaskItem(x, y: Integer; val: Boolean); stdcall;
begin
  if XMath.Sub_0050FBA0(x, 0, G_00904900.FWidth - 1) and XMath.Sub_0050FBA0(y, 0, G_00904900.FHeight - 1) then
    G_00904900.Sub_0084A150(y, x, val);
end;

{ 0x0068A5C0 }
procedure DScriptClearTrackNodeList(const group: AnsiString); stdcall;
begin
  TN.Sub_007E5220(group);
end;

{ 0x0068A5E8 }
function DScriptAddTrackNode(const group: AnsiString; const x, y, z: Single; const alayer: Integer): Integer; stdcall;
begin
  Result := HandleOf(TN.Sub_007E4BA4(group, alayer, x, y, z, True));
end;

{ 0x0068A61C }
function DScriptAddTrackNodeCheckPos(const group: AnsiString; const x, y, z: Single; const alayer: Integer; const checkpos: Boolean): Integer; stdcall;
begin
  Result := HandleOf(TN.Sub_007E4BA4(group, alayer, x, y, z, checkpos));
end;

{ 0x0068A654 }
function DScriptGetTrackNodeCount: Integer; stdcall;
begin
  Result := TN.Count;
end;

{ 0x0068A670 }
function DScriptGetTrackNodeHandleByIndex(const index: Integer): Integer; stdcall;
var
  L: TXTrackNodeList;
begin
  L := TN;
  if (index > -1) and (index < L.Count) then
    Result := HandleOf(L.Sub_007E4A40(index))
  else
    Result := 0;
end;

{ 0x0068A6B0 }
function DScriptGetTrackNodeHandleByPosition(const x, y, z: Single): Integer; stdcall;
var
  V: TAffineVector;
begin
  V := OSWGeometry.Sub_004A2144(x, y, z);
  Result := HandleOf(TN.Sub_007E4D2C(V));
end;

{ 0x0068A6F0 }
procedure DScriptGetTrackNodePositionByIndex(const index: Integer; var x, y, z: Single); stdcall;
var
  L: TXTrackNodeList;
begin
  L := TN;
  if (index > -1) and (index < L.Count) then
  begin
    x := L.Sub_007E4A40(index).FPosition[0];
    y := L.Sub_007E4A40(index).FPosition[1];
    z := L.Sub_007E4A40(index).FPosition[2];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;

{ 0x0068A76C }
function DScriptGetTrackNodeHandleByGOHandle(const gohandle: Integer): Integer; stdcall;
var
  G: TXGameObject;
  V: TAffineVector;
begin
  { PORT: the original returns an uninitialized register when the handle is not a game object; 0 here }
  Result := 0;
  G := TXGameObject(Script.Sub_00706090(Obj(gohandle)));
  if G <> nil then
  begin
    V := G.FPosition.AsAffineVector;
    Result := HandleOf(TN.Sub_007E4D2C(V));
  end;
end;

{ 0x0068A7BC }
procedure DScriptConnectTrackNodesByHandle(const tnhandle1, tnhandle2: Integer); stdcall;
var
  L: TXTrackNodeList;
  T1, T2: TXTrackNode;
begin
  L := TN;
  T1 := NodeOf(tnhandle1);
  T2 := NodeOf(tnhandle2);
  if (T1 <> nil) and (T2 <> nil) then
    L.Sub_007E5C58(T1, T2);
end;

{ 0x0068A810 }
procedure DScriptOneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2: Integer); stdcall;
var
  L: TXTrackNodeList;
  T1, T2: TXTrackNode;
begin
  L := TN;
  T1 := NodeOf(tnhandle1);
  T2 := NodeOf(tnhandle2);
  if (T1 <> nil) and (T2 <> nil) then
    L.Sub_007E5CB0(T1, T2);
end;

{ 0x0068A864 }
procedure DScriptReflectTrackNodeConnections; stdcall;
begin
  TN.Sub_007E4F34;
end;

{ 0x0068A880 }
procedure DScriptBreakConnectionsByTrackNodes(dist: Single); stdcall;
begin
  TN.Sub_007E4FF8(dist);
end;

{ 0x0068A8A8 }
function DScriptGetTrackNodeNeighboursCountByHandle(const tnhandle: Integer): Integer; stdcall;
var
  T: TXTrackNode;
begin
  T := NodeOf(tnhandle);
  if T <> nil then
    Result := T.FNeighbours.Count
  else
    Result := 0;
end;

{ 0x0068A8CC }
function DScriptGetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle, index: Integer): Integer; stdcall;
var
  T: TXTrackNode;
begin
  T := NodeOf(tnhandle);
  if T <> nil then
    Result := Integer(PtrInt(T.FNeighbours[index]))
  else
    Result := 0;
end;

{ 0x0068A8F8 }
procedure DScriptGetTrackNodePositionByHandle(const tnhandle: Integer; var x, y, z: Single); stdcall;
var
  T: TXTrackNode;
begin
  T := NodeOf(tnhandle);
  if T <> nil then
  begin
    x := T.FPosition[0];
    y := T.FPosition[1];
    z := T.FPosition[2];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;

{ 0x0068A93C }
function DScriptGetLayerTrackNodesCount(const layer: Integer): Integer; stdcall;
begin
  Result := TN.Sub_007E5CE4(layer);
end;

{ 0x0068A964 }
function DScriptGetTrackNodeHandleByLayerByIndex(const layer, index: Integer): Integer; stdcall;
begin
  Result := HandleOf(TN.Sub_007E5D1C(layer, index));
end;

{ 0x0068A98C }
function DScriptGetTrackNodePathByHandle(const tnhandle1, tnhandle2: Integer): Boolean; stdcall;
var
  L: TXTrackNodeList;
  T1, T2: TXTrackNode;
begin
  L := TN;
  T1 := NodeOf(tnhandle1);
  T2 := NodeOf(tnhandle2);
  if (T1 <> nil) and (T2 <> nil) then
    Result := L.Sub_007E56BC(T1, T2, True)
  else
    Result := False;
end;

{ 0x0068A9E4 }
function DScriptGetTrackNodeLayerByHandle(const tnhandle: Integer): Integer; stdcall;
var
  T: TXTrackNode;
begin
  T := NodeOf(tnhandle);
  if T <> nil then
    Result := T.FTag
  else
    Result := 0;
end;

{ 0x0068AA04 }
procedure DScriptSetTrackNodePositionByHandle(const tnhandle: Integer; x, y, z: Single); stdcall;
var
  T: TXTrackNode;
begin
  T := NodeOf(tnhandle);
  if T <> nil then
    T.Sub_007E4758(OSWGeometry.Sub_004A2144(x, y, z));
end;

{ 0x0068AA40 }
function DScriptTrackNodePathExistByHandle(const tnhandle1, tnhandle2: Integer): Boolean; stdcall;
var
  L: TXTrackNodeList;
  T1, T2: TXTrackNode;
begin
  L := TN;
  T1 := NodeOf(tnhandle1);
  T2 := NodeOf(tnhandle2);
  if (T1 <> nil) and (T2 <> nil) then
    Result := L.Sub_007E56FC(T1, T2)
  else
    Result := False;
end;

{ 0x0068AA98 }
function DScriptGetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2: Integer): Boolean; stdcall;
var
  T1, T2: TXTrackNode;
begin
  TN;
  T1 := NodeOf(tnhandle1);
  T2 := NodeOf(tnhandle2);
  if (T1 <> nil) and (T2 <> nil) then
    Result := (T1.FNeighbours.IndexOf(T2) + 1 > 0) or (T2.FNeighbours.IndexOf(T1) + 1 > 0)
  else
    Result := False;
end;

{ 0x0068AB04 }
function DScriptGetTrackNodesCountByGroup(const agroup: AnsiString): Integer; stdcall;
begin
  Result := TN.Sub_007E5E24(agroup);
end;

{ 0x0068AB2C }
procedure DScriptSetTrackNodeBoundedByHandle(const tnhandle: Integer; const cbounded: Boolean); stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    T.FConeEnabled := cbounded;
end;

{ 0x0068AB60 }
procedure DScriptSetTrackNodeBoundingPositionByHandle(const tnhandle: Integer; const posx, posy, posz: Single); stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    T.FConeCenter := OSWGeometry.Sub_004A2144(posx, posy, posz);
end;

{ 0x0068ABBC }
procedure DScriptSetTrackNodeBoundingDirectionByHandle(const tnhandle: Integer; const dirx, diry, dirz: Single); stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    T.FConeDirection := OSWGeometry.Sub_004A2144(dirx, diry, dirz);
end;

{ 0x0068AC18 }
procedure DScriptSetTrackNodeFOVByHandle(const tnhandle: Integer; const fov: Single); stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    T.FConeAngle := fov;
end;

{ 0x0068AC4C }
function DScriptGetTrackNodeNameByHandle(const tnhandle: Integer): AnsiString; stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    Result := T.FName
  else
    Result := '';
end;

{ 0x0068AC98 }
procedure DScriptSetTrackNodeNameByHandle(const tnhandle: Integer; const aname: AnsiString); stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    T.FName := aname;
end;

{ 0x0068ACD8 }
function DScriptGetTrackNodeTPCount: Integer; stdcall;
begin
  Result := TN.TrackPoints.FCount;
end;

{ 0x0068ACF8 }
procedure DScriptGetTrackNodeTPByIndex(const tpIndex: Integer; var x, y: Single); stdcall;
var
  L: TXTrackNodeList;
  V: TAffineVector;
begin
  L := TN;
  if tpIndex < L.TrackPoints.FCount then
  begin
    V := L.TrackPoints.Sub_004A9D98(tpIndex);
    x := V[0];
    V := L.TrackPoints.Sub_004A9D98(tpIndex);
    y := V[2];
  end
  else
  begin
    x := 0;
    y := 0;
  end;
end;

{ 0x0068AD64 }
function DScriptGetNearestTrackNodeHandle(const x, y: Single; layer: Integer): Integer; stdcall;
begin
  Result := HandleOf(TN.Sub_007E5890(layer, x, y));
end;

{ 0x0068AD90 }
function DScriptGetTrackNodeEnabledByHandle(const tnhandle: Integer): Boolean; stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    Result := T.FEnabled
  else
    Result := False;
end;

{ 0x0068ADC8 }
procedure DScriptSetTrackNodeEnabledByHandle(const tnhandle: Integer; const aenabled: Boolean); stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    T.FEnabled := aenabled;
end;

{ 0x0068ADFC }
function DScriptGetTrackNodeDistFactorByHandle(const tnhandle: Integer): Single; stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    Result := T.FCostMultiplier
  else
    Result := 1.0;
end;

{ 0x0068AE40 }
procedure DScriptSetTrackNodeDistFactorByHandle(const tnhandle: Integer; const adistfactor: Single); stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    T.FCostMultiplier := adistfactor;
end;

{ 0x0068AE74 }
function DScriptGetTrackNodePathLength: Single; stdcall;
begin
  Result := TN.PathLength;
end;

{ 0x0068AE98 }
procedure DScriptDeleteTrackNodeByIndex(const index: Integer); stdcall;
begin
  TN.Sub_007E4A64(index);
end;

{ 0x0068AEC0 }
function DScriptGetTrackNodeIndexByHandle(const tnhandle: Integer): Integer; stdcall;
var
  T: TXTrackNode;
begin
  TN;
  T := NodeOf(tnhandle);
  if T <> nil then
    Result := T.FIndex
  else
    Result := -1;
end;

{ 0x0068AEF8 }
function DScriptGetTrackNodeIndexByName(const name: AnsiString): Integer; stdcall;
var
  T: TXTrackNode;
begin
  T := TN.Sub_007E4CA8(name);
  if T <> nil then
    Result := T.FIndex
  else
    Result := -1;
end;

{ 0x0068AF2C }
function DScriptGetTrackNodeNameByIndex(const index: Integer): AnsiString; stdcall;
var
  T: TXTrackNode;
begin
  T := TN.Sub_007E4A40(index);
  if T <> nil then
    Result := T.FName
  else
    Result := '';
end;

{ 0x0068AF74 }
procedure DScriptSetTrackNodeNameByIndex(const index: Integer; const name: AnsiString); stdcall;
var
  T: TXTrackNode;
begin
  T := TN.Sub_007E4A40(index);
  if T <> nil then
    T.FName := name;
end;

{ 0x0068AFAC }
function DScriptGetOrCreateTrackNodeList(index: Integer): Integer; stdcall;
var
  S: TXTrackNodeSet;
begin
  S := World.FTrackNodes;
  if (index > -1) and (index < S.Count) then
  begin
    { the result is the list returned by the lookup, as in the original }
    Result := HandleOf(S.Sub_007E5F5C(index));
    S.ActiveListIndex := index;
  end
  else
    Result := HandleOf(S.Sub_007E5F80);
end;

{ 0x0068AFEC }
procedure DScriptSetActiveTrackNodeList(index: Integer); stdcall;
var
  S: TXTrackNodeSet;
begin
  S := World.FTrackNodes;
  if (index > -1) and (index < S.Count) then
    S.ActiveListIndex := index;
end;

{ 0x0068B018 }
function DScriptGetActiveTrackNodeListIndex: Integer; stdcall;
begin
  Result := World.FTrackNodes.ActiveListIndex;
end;

{ 0x0068B030 }
function DScriptGetMapInitMachineHandle: Integer; stdcall;
begin
  Result := HandleOf(Map.FStateMachine);
end;

{ 0x0068B040 }
procedure DScriptMapInitMachineLoadFromFile(const val: AnsiString); stdcall;
begin
  Map.FStateMachine.Sub_00862854(val);
end;

{ 0x0068B060 }
procedure DScriptPathDataThreadTerminate; stdcall;
begin
  World.Sub_007D7598;
end;

{ 0x0068B074 }
procedure DScriptPathDataThreadResume; stdcall;
begin
  World.Sub_007D750C;
end;

{ 0x0068B088 }
procedure DScriptPathDataThreadSuspend; stdcall;
begin
  World.Sub_007D74F4;
end;

{ 0x0068B09C }
function DScriptPathDataThreadSuspended: Boolean; stdcall;
begin
  Result := World.Sub_007D75A8;
end;

{ 0x0068B0B0 }
procedure DScriptPathDataThreadSafeClean; stdcall;
begin
  World.Sub_007D75B8;
end;

{ 0x0068B0C4 }
procedure DScriptPathDataThreadDeltaPriority(const val: Integer); stdcall;
begin
  World.Sub_007D75C8(val);
end;

{ 0x0068B0E4 }
procedure DScriptPathDataThreadDynamicPriority(const val: Boolean); stdcall;
begin
  World.Sub_007D75D4(val);
end;

{ 0x0068B104 }
procedure DScriptPathDataThreadStaticPriority(const val: Integer); stdcall;
begin
  World.Sub_007D75E0(TThreadPriority(val));
end;

{ 0x0068B124 }
procedure DScriptPathDataThreadMinPriority(const val: Integer); stdcall;
begin
  World.Sub_007D75EC(TThreadPriority(val));
end;

{ 0x0068B144 }
procedure DScriptPathDataThreadMaxPriority(const val: Integer); stdcall;
begin
  World.Sub_007D75F8(TThreadPriority(val));
end;

{ 0x0068B164 }
procedure DScriptPathDataThreadSleepLength(const val: Integer); stdcall;
begin
  World.Sub_007D7604(val);
end;

{ 0x0068B184 }
procedure DScriptPathDataThreadSleepStep(const val: Integer); stdcall;
begin
  World.Sub_007D7610(val);
end;

{ 0x0068B1A4 }
function DScriptPathDataThreadCount: Integer; stdcall;
begin
  Result := World.Sub_007D761C;
end;

{ 0x0068B1B8 }
function DScriptMapUniqIdCounter: Integer; stdcall;
begin
  Result := Script.F4C.Sub_00710238.FAddedCount;
end;

{ 0x0068B1CC }
function DScriptMapUniqNullIndex: Integer; stdcall;
begin
  Result := Script.F4C.Sub_00710238.ScriptFreeSlot;
end;

{ 0x0068B1E0 }
function DScriptMapUniqueGOListCount: Integer; stdcall;
begin
  Result := Script.F4C.Sub_00710238.ScriptGameObjects.Count;
end;

{ 0x0068B1F8 }
function DScriptMapUniqueGOListByIndex(index: Integer): Integer; stdcall;
begin
  if (index > 0) and (index < Script.F4C.Sub_00710238.ScriptGameObjects.Count) then
    Result := HandleOf(Script.F4C.Sub_00710238.ScriptGameObjects.Sub_0089DF30(index))
  else
    Result := 0;
end;

{ 0x0068B240 }
function DScriptGetMapNextUniqId: Integer; stdcall;
var
  SP: TXSpacePartition;
begin
  SP := Script.F4C.Sub_00710238;
  if (SP.ScriptFreeSlot > 0) and (SP.ScriptFreeSlot < SP.ScriptGameObjects.Count) and
    (SP.ScriptGameObjects.Sub_0089DF30(SP.ScriptFreeSlot) = nil) then
    Result := SP.ScriptFreeSlot
  else
    Result := SP.ScriptGameObjects.Count;
end;

{ 0x0068B2E0 }
function DScriptGetMapUseUniqNullIndex: Boolean; stdcall;
begin
  Result := Script.F4C.Sub_00710238.ReuseFreeSlot;
end;

{ 0x0068B2F4 }
procedure DScriptSetMapUseUniqNullIndex(const val: Boolean); stdcall;
begin
  Script.F4C.Sub_00710238.ReuseFreeSlot := val;
end;

{ 0x0068B310 }
procedure DScriptMapAngleCollisionTagClear; stdcall;
begin
  Tags.Clear;
end;

{ 0x0068B32C }
function DScriptMapAngleCollisionTagCount: Integer; stdcall;
begin
  Result := Tags.Count;
end;

{ 0x0068B348 }
function DScriptMapAngleCollisionTagAdd(startangle, endangle: Single; tag: Integer): Integer; stdcall;
var
  T: TXAngleCollisionTag;
begin
  { PORT: the original returns an uninitialized register; 0 here }
  Result := 0;
  T := Tags.Sub_005DD4FC;
  if T <> nil then
  begin
    T.FTag := tag;
    T.FStartAngle := startangle;
    T.FEndAngle := endangle;
  end;
end;

{ 0x0068B384 }
procedure DScriptMapAngleCollisionTagDelete(index: Integer); stdcall;
begin
  Tags.Sub_005DD508(index);
end;

{ 0x0068B3AC }
procedure DScriptGetMapAngleCollisionTagByIndex(index: Integer; var startangle: Single; var endangle: Single; var tag: Integer); stdcall;
var
  T: TXAngleCollisionTag;
begin
  T := Tags.Sub_005DD52C(index);
  if T <> nil then
  begin
    startangle := T.FStartAngle;
    endangle := T.FEndAngle;
    tag := T.FTag;
  end;
end;

{ 0x0068B3F0 }
function DScriptGetMapAngleCollisionTagExists(tag: Integer): Boolean; stdcall;
begin
  Result := Tags.Sub_005DD554(tag);
end;

{ 0x0068B418 }
function DScriptGetMapAngleCollisionTagByAngle(angle: Single): Integer; stdcall;
begin
  { PORT: the original drops the lookup result and returns an uninitialized register; 0 here }
  Tags.Sub_005DD594(angle);
  Result := 0;
end;

{ 0x0068B444 }
procedure DScriptMapAngleCollisionTagLoadFromFile(const filename: AnsiString); stdcall;
begin
  Tags.Sub_005DD5FC(filename);
end;

{ 0x0068B46C }
procedure DScriptMapAngleCollisionTagSaveToFile(const filename: AnsiString); stdcall;
begin
  Tags.Sub_005DD730(filename);
end;

{ 0x0068B494 }
function DScriptMapReplaceTiles(const oldtileind, newtileind: Integer; const swap: Boolean): Integer; stdcall;
var
  TD: TXTerrainData;
  T: TTile;
  B: PByteArray;
  X, Y, I: Integer;
begin
  { PORT: the original returns an uninitialized local; 0 here }
  Result := 0;
  if (oldtileind >= 0) and (oldtileind < Map.FSeasonSet.GetDefaultSeason.Count) and (newtileind >= 0) and
    (Map.FSeasonSet.GetDefaultSeason.Count > newtileind) then
  begin
    TD := TXTerrain(Map.Sub_00739BF8).FC8;
    for X := 0 to TD.FWidth - 1 do
      for Y := 0 to TXTerrain(Map.Sub_00739BF8).FC8.FHeight - 1 do
      begin
        T := TXTerrain(Map.Sub_00739BF8).FC8.Sub_0082EC5C(X, Y);
        B := PByteArray(@T);
        { the 2 x 2 tile indexes in the first 4 bytes of the tile }
        for I := 0 to 3 do
          if oldtileind = B^[I] then
            B^[I] := Byte(newtileind)
          else if swap and (B^[I] = newtileind) then
            B^[I] := Byte(oldtileind);
        TXTerrain(Map.Sub_00739BF8).FC8.Sub_0082ECAC(X, Y, T);
      end;
  end;
end;

{ 0x0068B5FC }
function DScriptMapGetTileBlockByTileIndex(const index: Integer): AnsiString; stdcall;
begin
  if (index >= 0) and (index < Map.FSeasonSet.GetDefaultSeason.Count) then
    Result := Map.FSeasonSet.GetDefaultSeason.Sub_0082E2F4(index).FTileBlockName
  else
    Result := '';
end;

{ 0x0068B65C }
function DScriptMapGetTileIndexByTileBlock(const tile: AnsiString): Integer; stdcall;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Map.FSeasonSet.GetDefaultSeason.Count - 1 do
    if SameText(tile, Map.FSeasonSet.GetDefaultSeason.Sub_0082E2F4(I).FTileBlockName) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x0068B6CC }
function DScriptMapGetAngleByAxisX(const x, z, dx: Single): Single; stdcall;
begin
  Result := TXTerrain(Map.Sub_00739BF8).Sub_00811E70(x, z, dx);
end;

{ 0x0068B6FC }
function DScriptMapGetAngleByAxisZ(const x, z, dz: Single): Single; stdcall;
begin
  Result := TXTerrain(Map.Sub_00739BF8).Sub_00811ED4(x, z, dz);
end;

{ 0x0068B72C }
procedure DScriptNewMap(const awidth, aheight, atilebrush: Integer); stdcall;
begin
  Script.F4C.FNeededNewMap := True;
  Script.F4C.FNeededNewMapWidth := awidth;
  Script.F4C.FNeededNewMapHeight := aheight;
  Script.F4C.FNeededNewMapTilebrush := atilebrush;
end;


{ 0x00686CBC }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C('procedure SetMapValue(const key: String; const value: String)', @DScriptSetMapValue);
  AUnit.Sub_0051A78C(' function GetMapValue(const key: String): String', @DScriptGetMapValue);
  AUnit.Sub_0051A78C('procedure SetMapIntValue(const key: String; value: Integer)', @DScriptSetMapIntValue);
  AUnit.Sub_0051A78C(' function GetMapIntValue(const key: String): Integer', @DScriptGetMapIntValue);
  AUnit.Sub_0051A78C('procedure SetMapFloatValue(const key: String; value: Float)', @DScriptSetMapFloatValue);
  AUnit.Sub_0051A78C(' function GetMapFloatValue(const key: String): Float', @DScriptGetMapFloatValue);
  AUnit.Sub_0051A78C(' function GetMapBoolValue(const key: String): Boolean', @DScriptGetMapBoolValue);
  AUnit.Sub_0051A78C('procedure SetMapBoolValue(const key: String; value: Boolean)', @DScriptSetMapBoolValue);
  AUnit.Sub_0051A78C('procedure SetMapValueInd(index: Integer; const value: String)', @DScriptSetMapValueInd);
  AUnit.Sub_0051A78C(' function GetMapValueInd(index: Integer): String', @DScriptGetMapValueInd);
  AUnit.Sub_0051A78C(' function GetMapIntValueInd(index: Integer): Integer', @DScriptGetMapIntValueInd);
  AUnit.Sub_0051A78C('procedure SetMapIntValueInd(index: Integer; value: Integer)', @DScriptSetMapIntValueInd);
  AUnit.Sub_0051A78C(' function GetMapFloatValueInd(index: Integer): Float', @DScriptGetMapFloatValueInd);
  AUnit.Sub_0051A78C('procedure SetMapFloatValueInd(index: Integer; value: Float)', @DScriptSetMapFloatValueInd);
  AUnit.Sub_0051A78C(' function GetMapBoolValueInd(index: Integer): Boolean', @DScriptGetMapBoolValueInd);
  AUnit.Sub_0051A78C('procedure SetMapBoolValueInd(index: Integer; value: Boolean)', @DScriptSetMapBoolValueInd);
  AUnit.Sub_0051A78C('procedure MapExecuteState(const state: String)', @DScriptMapExecuteState);
  AUnit.Sub_0051A78C('procedure MapClearStateMachine', @DScriptMapClearStateMachine);
  AUnit.Sub_0051A78C('procedure MapClearStates', @DScriptMapClearStates);
  AUnit.Sub_0051A78C('procedure MapStateAdd(const state: String)', @DScriptMapStateAdd);
  AUnit.Sub_0051A78C('procedure MapStateAddCodeLine(const state, codeline : String)', @DScriptMapStateAddCodeLine);
  AUnit.Sub_0051A78C('procedure MapSetInitState(const state: String)', @DScriptMapSetInitState);
  AUnit.Sub_0051A78C(' function MapGetInitState : String', @DScriptMapGetInitState);
  AUnit.Sub_0051A78C('procedure MapSetSaveState(const state : String)', @DScriptMapSetSaveState);
  AUnit.Sub_0051A78C(' function MapGetSaveState : String', @DScriptMapGetSaveState);
  AUnit.Sub_0051A78C('procedure MapSetLoadState(const state : String)', @DScriptMapSetLoadState);
  AUnit.Sub_0051A78C(' function MapGetLoadState : String', @DScriptMapGetLoadState);
  AUnit.Sub_0051A78C('procedure MapSetLoadFullState(const state : String)', @DScriptMapSetLoadFullState);
  AUnit.Sub_0051A78C(' function MapGetLoadFullState : String', @DScriptMapGetLoadFullState);
  AUnit.Sub_0051A78C('procedure MapSetStateMachineStore(const val : Boolean)', @DScriptMapSetStateMachineStore);
  AUnit.Sub_0051A78C(' function MapGetStateMachineStore : Boolean', @DScriptMapGetStateMachineStore);
  AUnit.Sub_0051A78C('procedure MapSetStackStore(const val : Boolean)', @DScriptMapSetStackStore);
  AUnit.Sub_0051A78C(' function MapGetStackStore : Boolean', @DScriptMapGetStackStore);
  AUnit.Sub_0051A78C('procedure MapSetStateMachineReset(const val : Boolean)', @DScriptMapSetStateMachineReset);
  AUnit.Sub_0051A78C(' function MapGetStateMachineReset : Boolean', @DScriptMapGetStateMachineReset);
  AUnit.Sub_0051A78C('procedure MapSetInfoStructStore(const val : Boolean)', @DScriptMapSetInfoStructStore);
  AUnit.Sub_0051A78C(' function MapGetInfoStructStore : Boolean', @DScriptMapGetInfoStructStore);
  AUnit.Sub_0051A78C('procedure MapSetInfoStructReset(const val : Boolean)', @DScriptMapSetInfoStructReset);
  AUnit.Sub_0051A78C(' function MapGetInfoStructReset : Boolean', @DScriptMapGetInfoStructReset);
  AUnit.Sub_0051A78C(' function MapGetInitMachineFileName : String', @DScriptMapGetInitMachineFileName);
  AUnit.Sub_0051A78C('procedure MapGenerateUniqueId', @DScriptMapGenerateUniqueId);
  AUnit.Sub_0051A78C(' function GetMapUniqueId : String', @DScriptGetMapUniqueId);
  AUnit.Sub_0051A78C(' function GetMapCollisionTag(x, y : Float; buselayers: Boolean): Integer', @DScriptGetMapCollisionTag);
  AUnit.Sub_0051A78C(' function GetMapCollisionTagInRadius(x, y : Float; rad : Integer; buselayers: Boolean): Integer', @DScriptGetMapCollisionTagInRadius);
  AUnit.Sub_0051A78C('procedure MapDrawCollision(x, y : Float; tag : Integer; radius : Float; round : Boolean)', @DScriptMapDrawCollision);
  AUnit.Sub_0051A78C('procedure MapDrawCustomMaskCollision(x, y, angle : Float; tag : Integer)', @DScriptMapDrawCustomMaskCollision);
  AUnit.Sub_0051A78C('procedure MapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag : Integer)', @DScriptMapDrawCustomMaskCollisionInGameObject);
  AUnit.Sub_0051A78C('procedure MapSetCustomMaskSize(w, h : Integer)', @DScriptMapSetCustomMaskSize);
  AUnit.Sub_0051A78C('procedure MapSetCustomMaskItem(x, y : Integer; val: Boolean)', @DScriptMapSetCustomMaskItem);
  AUnit.Sub_0051A78C('procedure ClearTrackNodeList(const group: String)', @DScriptClearTrackNodeList);
  AUnit.Sub_0051A78C(' function AddTrackNode(const group: String; const x, y, z : Float; const alayer : Integer) : Integer', @DScriptAddTrackNode);
  AUnit.Sub_0051A78C(' function AddTrackNodeCheckPos(const group: String; const x, y, z : Float; const alayer : Integer; const checkpos : Boolean) : Integer', @DScriptAddTrackNodeCheckPos);
  AUnit.Sub_0051A78C(' function GetTrackNodeCount : Integer', @DScriptGetTrackNodeCount);
  AUnit.Sub_0051A78C(' function GetTrackNodeHandleByIndex(const index : Integer) : Integer', @DScriptGetTrackNodeHandleByIndex);
  AUnit.Sub_0051A78C(' function GetTrackNodeHandleByPosition(const x, y, z : Float) : Integer', @DScriptGetTrackNodeHandleByPosition);
  AUnit.Sub_0051A78C('procedure GetTrackNodePositionByIndex(const index : Integer; var x, y, z : Float)', @DScriptGetTrackNodePositionByIndex);
  AUnit.Sub_0051A78C(' function GetTrackNodeHandleByGOHandle(const gohandle : Integer) : Integer', @DScriptGetTrackNodeHandleByGOHandle);
  AUnit.Sub_0051A78C('procedure ConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)', @DScriptConnectTrackNodesByHandle);
  AUnit.Sub_0051A78C('procedure OneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)', @DScriptOneSideConnectTrackNodesByHandle);
  AUnit.Sub_0051A78C('procedure ReflectTrackNodeConnections', @DScriptReflectTrackNodeConnections);
  AUnit.Sub_0051A78C('procedure BreakConnectionsByTrackNodes(dist: Float)', @DScriptBreakConnectionsByTrackNodes);
  AUnit.Sub_0051A78C(' function GetTrackNodeNeighboursCountByHandle(const tnhandle : Integer) : Integer', @DScriptGetTrackNodeNeighboursCountByHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle, index : Integer) : Integer', @DScriptGetTrackNodeNeighbourHandleByHandleByIndex);
  AUnit.Sub_0051A78C('procedure GetTrackNodePositionByHandle(const tnhandle : Integer; var x, y, z : Float)', @DScriptGetTrackNodePositionByHandle);
  AUnit.Sub_0051A78C(' function GetLayerTrackNodesCount(const layer : Integer) : Integer', @DScriptGetLayerTrackNodesCount);
  AUnit.Sub_0051A78C(' function GetTrackNodeHandleByLayerByIndex(const layer, index : Integer) : Integer', @DScriptGetTrackNodeHandleByLayerByIndex);
  AUnit.Sub_0051A78C(' function GetTrackNodePathByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean', @DScriptGetTrackNodePathByHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodeLayerByHandle(const tnhandle: Integer) : Integer', @DScriptGetTrackNodeLayerByHandle);
  AUnit.Sub_0051A78C('procedure SetTrackNodePositionByHandle(const tnhandle : Integer; x, y, z : Float)', @DScriptSetTrackNodePositionByHandle);
  AUnit.Sub_0051A78C(' function TrackNodePathExistByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean', @DScriptTrackNodePathExistByHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean', @DScriptGetTrackNodesConnectedByHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodesCountByGroup(const agroup : String) : Integer', @DScriptGetTrackNodesCountByGroup);
  AUnit.Sub_0051A78C('procedure SetTrackNodeBoundedByHandle(const tnhandle : Integer; const cbounded : Boolean)', @DScriptSetTrackNodeBoundedByHandle);
  AUnit.Sub_0051A78C('procedure SetTrackNodeBoundingPositionByHandle(const tnhandle : Integer; const posx, posy, posz : Float)', @DScriptSetTrackNodeBoundingPositionByHandle);
  AUnit.Sub_0051A78C('procedure SetTrackNodeBoundingDirectionByHandle(const tnhandle : Integer; const dirx, diry, dirz : Float)', @DScriptSetTrackNodeBoundingDirectionByHandle);
  AUnit.Sub_0051A78C('procedure SetTrackNodeFOVByHandle(const tnhandle : Integer; const fov : Float)', @DScriptSetTrackNodeFOVByHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodeNameByHandle(const tnhandle : Integer) : String', @DScriptGetTrackNodeNameByHandle);
  AUnit.Sub_0051A78C('procedure SetTrackNodeNameByHandle(const tnhandle : Integer; const aname : String)', @DScriptSetTrackNodeNameByHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodeTPCount : Integer', @DScriptGetTrackNodeTPCount);
  AUnit.Sub_0051A78C('procedure GetTrackNodeTPByIndex(const tpIndex : Integer; var x, y : Float)', @DScriptGetTrackNodeTPByIndex);
  AUnit.Sub_0051A78C(' function GetNearestTrackNodeHandle(const x, y : Float; layer : Integer) : Integer', @DScriptGetNearestTrackNodeHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodeEnabledByHandle(const tnhandle : Integer) : Boolean', @DScriptGetTrackNodeEnabledByHandle);
  AUnit.Sub_0051A78C('procedure SetTrackNodeEnabledByHandle(const tnhandle : Integer; const aenabled : Boolean)', @DScriptSetTrackNodeEnabledByHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodeDistFactorByHandle(const tnhandle : Integer) : Float', @DScriptGetTrackNodeDistFactorByHandle);
  AUnit.Sub_0051A78C('procedure SetTrackNodeDistFactorByHandle(const tnhandle : Integer; const adistfactor : Float)', @DScriptSetTrackNodeDistFactorByHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodePathLength : Float', @DScriptGetTrackNodePathLength);
  AUnit.Sub_0051A78C('procedure DeleteTrackNodeByIndex(const index : Integer)', @DScriptDeleteTrackNodeByIndex);
  AUnit.Sub_0051A78C(' function GetTrackNodeIndexByHandle(const tnhandle : Integer) : Integer', @DScriptGetTrackNodeIndexByHandle);
  AUnit.Sub_0051A78C(' function GetTrackNodeIndexByName(const name : String) : Integer', @DScriptGetTrackNodeIndexByName);
  AUnit.Sub_0051A78C(' function GetTrackNodeNameByIndex(const index : Integer) : String', @DScriptGetTrackNodeNameByIndex);
  AUnit.Sub_0051A78C('procedure SetTrackNodeNameByIndex(const index : Integer; const name : String)', @DScriptSetTrackNodeNameByIndex);
  AUnit.Sub_0051A78C(' function GetOrCreateTrackNodeList(index : Integer) : Integer', @DScriptGetOrCreateTrackNodeList);
  AUnit.Sub_0051A78C('procedure SetActiveTrackNodeList(index : Integer)', @DScriptSetActiveTrackNodeList);
  AUnit.Sub_0051A78C(' function GetActiveTrackNodeListIndex : Integer', @DScriptGetActiveTrackNodeListIndex);
  AUnit.Sub_0051A78C(' function GetMapInitMachineHandle : Integer', @DScriptGetMapInitMachineHandle);
  AUnit.Sub_0051A78C('procedure MapInitMachineLoadFromFile(const val : String)', @DScriptMapInitMachineLoadFromFile);
  AUnit.Sub_0051A78C('procedure PathDataThreadTerminate', @DScriptPathDataThreadTerminate);
  AUnit.Sub_0051A78C('procedure PathDataThreadResume', @DScriptPathDataThreadResume);
  AUnit.Sub_0051A78C('procedure PathDataThreadSuspend', @DScriptPathDataThreadSuspend);
  AUnit.Sub_0051A78C(' function PathDataThreadSuspended : Boolean', @DScriptPathDataThreadSuspended);
  AUnit.Sub_0051A78C('procedure PathDataThreadSafeClean', @DScriptPathDataThreadSafeClean);
  AUnit.Sub_0051A78C('procedure PathDataThreadDeltaPriority(const val : Integer)', @DScriptPathDataThreadDeltaPriority);
  AUnit.Sub_0051A78C('procedure PathDataThreadDynamicPriority(const val : Boolean)', @DScriptPathDataThreadDynamicPriority);
  AUnit.Sub_0051A78C('procedure PathDataThreadStaticPriority(const val : Integer)', @DScriptPathDataThreadStaticPriority);
  AUnit.Sub_0051A78C('procedure PathDataThreadMinPriority(const val : Integer)', @DScriptPathDataThreadMinPriority);
  AUnit.Sub_0051A78C('procedure PathDataThreadMaxPriority(const val : Integer)', @DScriptPathDataThreadMaxPriority);
  AUnit.Sub_0051A78C('procedure PathDataThreadSleepLength(const val : Integer)', @DScriptPathDataThreadSleepLength);
  AUnit.Sub_0051A78C('procedure PathDataThreadSleepStep(const val : Integer)', @DScriptPathDataThreadSleepStep);
  AUnit.Sub_0051A78C(' function PathDataThreadCount : Integer', @DScriptPathDataThreadCount);
  AUnit.Sub_0051A78C(' function MapUniqIdCounter : Integer', @DScriptMapUniqIdCounter);
  AUnit.Sub_0051A78C(' function MapUniqNullIndex : Integer', @DScriptMapUniqNullIndex);
  AUnit.Sub_0051A78C(' function MapUniqueGOListCount : Integer', @DScriptMapUniqueGOListCount);
  AUnit.Sub_0051A78C(' function MapUniqueGOListByIndex(index : Integer) : Integer', @DScriptMapUniqueGOListByIndex);
  AUnit.Sub_0051A78C(' function GetMapNextUniqId: Integer', @DScriptGetMapNextUniqId);
  AUnit.Sub_0051A78C(' function GetMapUseUniqNullIndex: Boolean', @DScriptGetMapUseUniqNullIndex);
  AUnit.Sub_0051A78C('procedure SetMapUseUniqNullIndex(const val: Boolean)', @DScriptSetMapUseUniqNullIndex);
  AUnit.Sub_0051A78C('procedure MapAngleCollisionTagClear', @DScriptMapAngleCollisionTagClear);
  AUnit.Sub_0051A78C(' function MapAngleCollisionTagCount : Integer', @DScriptMapAngleCollisionTagCount);
  AUnit.Sub_0051A78C(' function MapAngleCollisionTagAdd(startangle, endangle : Float; tag : Integer) : Integer', @DScriptMapAngleCollisionTagAdd);
  AUnit.Sub_0051A78C('procedure MapAngleCollisionTagDelete(index : Integer)', @DScriptMapAngleCollisionTagDelete);
  AUnit.Sub_0051A78C('procedure GetMapAngleCollisionTagByIndex(index : Integer; var startangle : Float; var endangle : Float; var tag : Integer)', @DScriptGetMapAngleCollisionTagByIndex);
  AUnit.Sub_0051A78C(' function GetMapAngleCollisionTagExists(tag : Integer) : Boolean', @DScriptGetMapAngleCollisionTagExists);
  AUnit.Sub_0051A78C(' function GetMapAngleCollisionTagByAngle(angle : Float) : Integer', @DScriptGetMapAngleCollisionTagByAngle);
  AUnit.Sub_0051A78C('procedure MapAngleCollisionTagLoadFromFile(const filename : String)', @DScriptMapAngleCollisionTagLoadFromFile);
  AUnit.Sub_0051A78C('procedure MapAngleCollisionTagSaveToFile(const filename : String)', @DScriptMapAngleCollisionTagSaveToFile);
  AUnit.Sub_0051A78C(' function MapReplaceTiles(const oldtileind, newtileind : Integer; const swap : Boolean) : Integer', @DScriptMapReplaceTiles);
  AUnit.Sub_0051A78C(' function MapGetTileBlockByTileIndex(const index : Integer) : String', @DScriptMapGetTileBlockByTileIndex);
  AUnit.Sub_0051A78C(' function MapGetTileIndexByTileBlock(const tile : String): Integer', @DScriptMapGetTileIndexByTileBlock);
  AUnit.Sub_0051A78C(' function MapGetAngleByAxisX(const x, z, dx : Float) : Float', @DScriptMapGetAngleByAxisX);
  AUnit.Sub_0051A78C(' function MapGetAngleByAxisZ(const x, z, dz : Float) : Float', @DScriptMapGetAngleByAxisZ);
  AUnit.Sub_0051A78C('procedure NewMap(const awidth, aheight, atilebrush: Integer)', @DScriptNewMap);
  Result := True;
end;

function Sub_00686CBC(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

initialization
  { 0x68B7B4 }
  G_00904900 := TXCollisionMask.Create(1, 1);

finalization
  { 0x68B778 }
  G_00904900.Free;

end.
