unit XDScriptGroup;
{$I oc3.inc}
{$GOTO ON}

{ Script API of the groups: the native unit XDScriptGroup (code 0x0065791C..0x00665CC8). RegisterUnit
  (0x0065791C) registers the 350 stdcall handlers with a script unit through TDSUnit's virtual slot $30
  (CreateFunction), in the original order and with the original declaration strings. Handlers keep the
  routine names of the game's Linux build (DScript...). Ported from this repository's decomp/ recovery (script
  carriers) with the class layouts of port/decl and port/game and the disassembly of decomp/game-g/cossacks.exe.
  Script handles are object references cast to Integer, as in the original 32-bit game. }

interface

uses
  dsUnit;

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_0065791C(AUnit: TDSUnit): Boolean; inline;

implementation

uses
  SysUtils, Classes, Types, OSWVectorTypes, OSWGeometry, OSWMisc, OSWUtils, OSWSerializer, OSWPersistentClasses,
  XTypes, XMath, XDMScript, XProject, XManager, XGroup, XGameObject, XGameObjectsGrid, XStateMachine, XPlayer,
  XTrackPoint, XTrackNode, XCollisionMask, XSpacePartition, XMaterialLibraryInterface, ValueReader, XDScriptMisc;

const
  NullVector: TAffineVector = (0, 0, 0);   { OSWGeometry 0x008F4A98 (slot 0x008FC308) }
  ZVector: TAffineVector = (0, 0, 1);      { OSWGeometry 0x008F4A80 (slot 0x008FC358) }
  MaxDistance: Single = 3.4E38;            { $7F7FC99E }

{ Script handles are object references stored in a script Integer (32-bit game). }
function HandleOf(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

{ the state machine of a game object (TXGameObject.FObjectData.FStateMachineProperty.FStateMachine) }
function ObjectStates(Obj: TXGameObject): TXStateMachine; inline;
begin
  Result := Obj.FObjectData.FStateMachineProperty.FStateMachine;
end;

{ grid defragmentation mode bits (byte at TXGameObjectsGrid+$3A; masks are typed constants of the original) }
const
  DefragHoleH = $04;    { (0x0066457C) }
  DefragHoleV = $01;    { (0x006645C8) }
  DefragBalanceH = $08; { (0x00664614) }
  DefragBalanceV = $02; { (0x00664660) }

procedure SetDefragMode(grhandle: Integer; mode: Boolean; Mask: Byte);
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    if mode = True then
      Group.FGameObjectsGrid.FField3A := Group.FGameObjectsGrid.FField3A or Mask
    else
      Group.FGameObjectsGrid.FField3A := Group.FGameObjectsGrid.FField3A and not Mask;
end;

{ $00660BF0 }
function DScriptGetGroupEnabledByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FEnabled else Result := False;
end;

{ $00660C10 }
procedure DScriptSetGroupEnabledByHandle(grhandle: Integer;Enabled: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FEnabled := Enabled;
end;

{ $00660C30 }
function DScriptGetGroupCurrentStateByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateMachine.Sub_00863B2C else Result := '';
end;

{ $00660C64 }
procedure DScriptGroupSwitchToByHandle(grhandle: Integer;const state: AnsiString); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_00863A38(state);
end;

{ $00660C88 }
function DScriptCreateGroup(const playername: AnsiString;const groupname: AnsiString):Integer; stdcall;
label Missing,Branch1,Branch2;
var
  NewGroup: TXGroup;
  Value0: TXPlayers;
  Selected1: TXPlayer;
begin
 Result := 0;
 Value0 := Sub_00705944.Sub_00705DBC;
 if (Value0 = nil) then goto Missing;
 Selected1 := Sub_00705944.Sub_00705DBC.Sub_0078F90C(playername);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1 = nil) then goto Branch2;
 NewGroup := Selected1.Sub_0078EE04;
 NewGroup.FName := groupname;
 Result := NewGroup.Sub_007B03C0;
 Branch2:
 ;
end;

{ $00660CD8 }
function DScriptCreateGroupByPlHandle(playerhandle: Integer;const groupname: AnsiString):Integer; stdcall;
label Missing;
var
  NewGroup: TXGroup;
  Value0: TXPlayer;
begin
 Result := 0;
 Value0 := Sub_00705944.Sub_00706180(playerhandle);
 if (Value0 = nil) then goto Missing;
 NewGroup := Value0.Sub_0078EE04;
 NewGroup.FName := groupname;
 Result := NewGroup.Sub_007B03C0;
 Missing:
 ;
end;

{ $00660D14 }
procedure DScriptGroupAddGameObjectByHandle(grhandle: Integer;gohandle: Integer); stdcall;
label Missing;
var
  Owner0: TXGroup;
  Value1: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0 = nil then goto Missing;
 if (Value1 = nil) then goto Missing;
 Owner0.Sub_007B1D74(Value1);
 Missing:
 ;
end;

{ $00660D4C }
procedure DScriptGroupRemoveGameObjectByHandle(grhandle: Integer;gohandle: Integer); stdcall;
label Missing;
var
  Owner0: TXGroup;
  Value1: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0 = nil then goto Missing;
 if (Value1 = nil) then goto Missing;
 Owner0.Sub_007B1ED0(Value1);
 Missing:
 ;
end;

{ $00660D84 }
procedure DScriptGroupClearGameObjectsByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B1F20;
end;

{ $00660DA4 }
function DScriptGetGroupCountGameObjectsByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B1F4C else Result := 0;
end;

{ $00660DC8 }
function DScriptGetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex: Integer): Integer; stdcall;
var
  Group: TXGroup;
  Obj: TXGameObject;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Obj := Group.Sub_007B1D58(gameobjectindex) else Obj := nil;
  if Obj <> nil then Result := HandleOf(Obj) else Result := 0;
end;

{ $00660DF4 }
procedure DScriptRemoveGroupByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Group.Destroy;
end;

{ $00660E14 }
function DScriptCountGroup(const playername: AnsiString):Integer; stdcall;
label Missing,Branch1,Branch2,Branch3;
var
  Value0: TXPlayers;
  Selected1: TXPlayer;
  Selected2: Integer;
begin
 Value0 := Sub_00705944.Sub_00705DBC;
 if (Value0 = nil) then goto Missing;
 Selected1 := Sub_00705944.Sub_00705DBC.Sub_0078F90C(playername);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1 = nil) then goto Branch2;
 Selected2 := Selected1.FGroups.Count;
 Result := Integer (Selected2);
 goto Branch3;
 Branch2:
 Selected2 := 0;
 Result := Integer (Selected2);
 Branch3:
 ;
end;

{ $00660E50 }
function DScriptCountGroupByHandle(playerhandle: Integer):Integer; stdcall;
label Missing,Branch1,Branch2,Branch3;
var
  Value0: TXPlayers;
  Selected1: TXPlayer;
  Selected2: Integer;
begin
 Value0 := Sub_00705944.Sub_00705DBC;
 if (Value0 = nil) then goto Missing;
 Selected1 := Sub_00705944.Sub_00706180(playerhandle);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1 = nil) then goto Branch2;
 Selected2 := Selected1.FGroups.Count;
 Result := Integer (Selected2);
 goto Branch3;
 Branch2:
 Selected2 := 0;
 Result := Integer (Selected2);
 Branch3:
 ;
end;

{ $00660E88 }
function DScriptGetGroupNameByIndex(const playername: AnsiString; groupindex: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
begin
  if Sub_00705944.Sub_00705DBC <> nil then Player := Sub_00705944.Sub_00705DBC.Sub_0078F90C(playername) else Player := nil;
  if Player <> nil then Group := TXGroups(Player.FGroups).Sub_007C00F0(groupindex) else Group := nil;
  if Group <> nil then Result := Group.FName else Result := '';
end;

{ $00660EE8 }
function DScriptGetGRHandleByIndex(const playername: AnsiString; groupindex: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
begin
  if Sub_00705944.Sub_00705DBC <> nil then Player := Sub_00705944.Sub_00705DBC.Sub_0078F90C(playername) else Player := nil;
  if Player <> nil then Group := TXGroups(Player.FGroups).Sub_007C00F0(groupindex) else Group := nil;
  if Group <> nil then Result := Group.Sub_007B03C0 else Result := 0;
end;

{ $00660F34 }
function DScriptGetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  Group: TXGroup;
begin
  if Sub_00705944.Sub_00705DBC <> nil then Player := Sub_00705944.Sub_00706180(playerhandle) else Player := nil;
  if Player <> nil then Group := TXGroups(Player.FGroups).Sub_007C00F0(groupindex) else Group := nil;
  if Group <> nil then Result := Group.Sub_007B03C0 else Result := 0;
end;

{ $00660F7C }
procedure DScriptGroupSetMovementModeByHandle(grhandle: Integer;const movementmode: AnsiString); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BDF10(TXMovementMode(Sub_0084709C(movementmode)));
end;

{ $00660FAC }
function DScriptGroupGetMinXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FMinX;
end;

{ $00660FD4 }
function DScriptGroupGetMinYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FMinY;
end;

{ $00660FFC }
function DScriptGroupGetOffsetXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FOffsetX;
end;

{ $00661024 }
function DScriptGroupGetOffsetYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FOffsetY;
end;

{ $0066104C }
function DScriptGroupGetMovementModeByHandle(grhandle: Integer): AnsiString; stdcall;
label Missing;
var
  Owner0: TXGroup;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 = nil then goto Missing;
 Result := Sub_0084707C(Byte(Owner0.FMovementMode));
 Missing:
 ;
end;

{ $00661078 }
function DScriptGetGroupCurrentPlayerName(): AnsiString; stdcall;
begin
 if Sub_00705944.Sub_00705D6C then Result := TXPlayer(Sub_00705944.Sub_00705D38.Sub_007B049C).FName else Result := '';
end;

{ $006610B4 }
function DScriptGetGroupCurrentGroupName(): AnsiString; stdcall;
begin
 if Sub_00705944.Sub_00705D6C then Result := Sub_00705944.Sub_00705D38.FName else Result := '';
end;

{ $006610EC }
function DScriptGetGroupCurrentGRHandle():Integer; stdcall;
begin
 if Sub_00705944.Sub_00705D6C then Result := Sub_00705944.Sub_00705D38.Sub_007B03C0 else Result := 0;
end;

{ $00661110 }
function DScriptGetGroupStateTargetPositionXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateTargetPosition.FCoords[0];
end;

{ $00661138 }
function DScriptGetGroupStateTargetPositionYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateTargetPosition.FCoords[1];
end;

{ $00661160 }
function DScriptGetGroupStateTargetPositionZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateTargetPosition.FCoords[2];
end;

{ $00661188 }
procedure DScriptSetGroupValueByHandle(grhandle: Integer;const key: AnsiString;const value: AnsiString); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_00863FD0(key, value);
end;

{ $006611B0 }
function DScriptGetGroupValueByHandle(grhandle: Integer;const key: AnsiString): AnsiString; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateMachine.Sub_00863FB4(key) else Result := '';
end;

{ $006611E8 }
function DScriptGetGroupGameObjectExistsByHandle(grhandle: Integer;const basename: AnsiString):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007BE0B4(basename) else Result := False;
end;

{ $0066120C }
function DScriptGetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer): Integer; stdcall;
var
  Obj, Nearest: TXGameObject;
  Group: TXGroup;
begin
  Obj := Sub_00705944.Sub_00706090(gohandle);
  Group := Sub_00705944.Sub_007060D8(resgrhandle);
  if (Group <> nil) and (Obj <> nil) then Nearest := Group.Sub_007BE14C(Obj) else Nearest := nil;
  if Nearest <> nil then Result := HandleOf(Nearest) else Result := 0;
end;

{ $0066124C }
procedure DScriptGroupExecuteStateByHandle(grhandle: Integer;const state: AnsiString); stdcall;
label Missing;
var
  Text1: AnsiString;
  Owner1: TXGroup;
begin
 Owner1 := Sub_00705944.Sub_007060D8(grhandle);
 Text1 := state;
 if Owner1 <> nil then begin
 Owner1.Sub_007B1FB0(Text1);
 end;
 Missing:
 ;
end;

{ $006612AC }
procedure DScriptGroupSetDesignTimeByHandle(grhandle: Integer;designtime: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B5430(designtime);
end;

{ $006612CC }
function DScriptGroupGetDesignTimeByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FDesignTime;
end;

{ $006612EC }
procedure DScriptGroupSetPositionByHandle(grhandle: Integer;x: Single;y: Single;z: Single); stdcall;
label Missing;
var
  Value0: TXGroup;
  Vector1: TAffineVector;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Vector1[0] := x;
 Vector1[1] := y;
 Vector1[2] := z;
 Value0.Sub_007B7D4C(Vector1);
 Missing:
 ;
end;

{ $00661324 }
procedure DScriptGroupSetPositionTrackNodesByHandle(grhandle: Integer;x: Single;y: Single;z: Single); stdcall;
label Missing;
var
  Owner0: TXGroup;
  Vector1: TAffineVector;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 = nil then goto Missing;
 Vector1[0] := x;
 Vector1[1] := y;
 Vector1[2] := z;
 Owner0.Sub_007BFF98(Vector1, TXTrackNodeSet(Sub_00705944.FProject.FMap.FWorld.FTrackNodes.Sub_007E5FA8));
 Missing:
 ;
end;

{ $0066137C }
procedure DScriptGroupSetDirectionByHandle(grhandle: Integer;x: Single;y: Single;z: Single); stdcall;
label Missing;
var
  FrameVector0: TAffineVector;
  Data1: TXGroup;
begin
 Data1 := Sub_00705944.Sub_007060D8(grhandle);
 if (Data1 = nil) then goto Missing;
 FrameVector0[0] := x;
 FrameVector0[1] := y;
 FrameVector0[2] := z;
 Data1.FTargetDirection[0] := FrameVector0[0];
 Data1.FTargetDirection[1] := FrameVector0[1];
 Data1.FTargetDirection[2] := FrameVector0[2];
 Missing:
 ;
end;

{ $006613C0 }
procedure DScriptGroupSetDirectPosAndDirByHandle(grhandle: Integer;x: Single;y: Single;z: Single;dirx: Single;diry: Single;dirz: Single); stdcall;
label Missing;
var
  Owner0: TXGroup;
  Vector1: TAffineVector;
  Vector2: TAffineVector;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 = nil then goto Missing;
 Vector1 := Sub_004A2144(x, y, z);
 Vector2 := Sub_004A2144(dirx, diry, dirz);
 Owner0.Sub_007BFED8(Vector1,  Vector2);
 Missing:
 ;
end;

{ $00661410 }
procedure DScriptGroupSetObjectsDirectionByHandle(grhandle: Integer;x: Single;y: Single;z: Single); stdcall;
label Missing;
var
  Value0: TXGroup;
  Vector1: TAffineVector;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Vector1[0] := x;
 Vector1[1] := y;
 Vector1[2] := z;
 Value0.Sub_007BDCFC(Vector1);
 Missing:
 ;
end;

{ $00661448 }
procedure DScriptGroupSetMinXByHandle(grhandle: Integer;minx: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BDE58(minx);
end;

{ $00661468 }
procedure DScriptGroupSetMinYByHandle(grhandle: Integer;miny: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BDE80(miny);
end;

{ $00661488 }
function DScriptGroupGetCentralPositionXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FPosition[0];
end;

{ $006614AC }
function DScriptGroupGetCentralPositionYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FPosition[1];
end;

{ $006614D0 }
function DScriptGroupGetCentralPositionZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FPosition[2];
end;

{ $006614F4 }
procedure DScriptGroupSetRandomOffsetByHandle(grhandle: Integer;randomoffset: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BDEF8(randomoffset);
end;

{ $00661514 }
function DScriptGroupGetRandomOffsetByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FRandomOffset;
end;

{ $00661538 }
procedure DScriptGroupGameObjectsGridSetColumnsByHandle(grhandle: Integer;columns: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.Sub_007C2544(columns);
end;

{ $0066155C }
function DScriptGroupGameObjectsGridGetColumnsByHandle(grhandle: Integer):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.FGameObjectsGrid.FField10;
 goto Branch1;
 Missing:
 Result := 1;
 Branch1:
 ;
end;

{ $00661584 }
function DScriptGroupGameObjectsGridGetRowsByHandle(grhandle: Integer):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.FGameObjectsGrid.FField18;
 goto Branch1;
 Missing:
 Result := 1;
 Branch1:
 ;
end;

{ $006615AC }
procedure DScriptGroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer;const gridformat: AnsiString); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.Sub_007C255C(Sub_0084710C(gridformat));
end;

{ $006615DC }
function DScriptGroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): AnsiString; stdcall;
label Missing;
var
  Owner0: TXGroup;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 = nil then goto Missing;
 Result := Sub_00847144(Owner0.FGameObjectsGrid.FField1C);
 Missing:
 ;
end;

{ $00661608 }
procedure DScriptGroupApplyByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B65FC;
end;

{ $00661628 }
procedure DScriptGroupGameObjectsGridRebuildByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.Sub_007C0540;
end;

{ $00661648 }
procedure DScriptGroupGameObjectsGridRebuildExtByHandle(grhandle: Integer;x: Single;y: Single;dirx: Single;diry: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.Sub_007C0FF8(x, y, dirx, diry);
end;

{ $00661674 }
procedure DScriptGroupGameObjectsGridRebuildExtDefaultByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Group.FGameObjectsGrid.Sub_007C0FF8(0, 0, 0, 0);
end;

{ $0066169C }
procedure DScriptGroupSetOffsetXByHandle(grhandle: Integer;offsetx: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BDEA8(offsetx);
end;

{ $006616BC }
procedure DScriptGroupSetOffsetyByHandle(grhandle: Integer;offsety: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BDED0(offsety);
end;

{ $006616DC }
procedure DScriptGroupSetAngleByHandle(grhandle: Integer;angle: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BDF18(angle);
end;

{ $006616FC }
function DScriptGroupGetAngleByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FAngle;
end;

{ $00661724 }
procedure DScriptGroupSetNearestPointByHandle(grhandle: Integer;nearestpoint: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FNearestPoint := nearestpoint;
end;

{ $00661744 }
function DScriptGroupGetNearestPointByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FNearestPoint;
end;

{ $00661764 }
function DScriptGroupGetDirectionXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FTargetDirection[0];
end;

{ $00661788 }
function DScriptGroupGetDirectionYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FTargetDirection[1];
end;

{ $006617AC }
function DScriptGroupGetDirectionZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FTargetDirection[2];
end;

{ $006617D0 }
function DScriptGroupGetPermitWidthReflectionByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FPermitWidthReflection;
end;

{ $006617F4 }
function DScriptGroupGetPermitHeightReflectionByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FPermitHeightReflection;
end;

{ $00661818 }
procedure DScriptGroupSetPermitWidthReflectionByHandle(grhandle: Integer;permitwidthreflection: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FPermitWidthReflection := permitwidthreflection;
end;

{ $0066183C }
procedure DScriptGroupSetPermitHeightReflectionByHandle(grhandle: Integer;permitheightreflection: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FPermitHeightReflection := permitheightreflection;
end;

{ $00661860 }
function DScriptGroupGetFindPathByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FFindPath else Result := False;
end;

{ $00661884 }
function DScriptGroupGetDirectPathByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FDirectPath else Result := False;
end;

{ $006618A8 }
function DScriptGroupGetDirectPathColPointCancel(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FDirectPathColPointCancel else Result := False;
end;

{ $006618CC }
procedure DScriptGroupSetDirectPathColPointCancel(grhandle: Integer;directpathcolpointcancel: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FDirectPathColPointCancel := directpathcolpointcancel;
end;

{ $006618F0 }
function DScriptGroupGetTopLeftCoordXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE1C0(VectorValue); Result := VectorValue[0]; end;
end;

{ $00661924 }
function DScriptGroupGetTopLeftCoordYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE1C0(VectorValue); Result := VectorValue[1]; end;
end;

{ $00661958 }
function DScriptGroupGetTopLeftCoordZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE1C0(VectorValue); Result := VectorValue[2]; end;
end;

{ $0066198C }
function DScriptGroupGetTopRightCoordXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE2AC(VectorValue); Result := VectorValue[0]; end;
end;

{ $006619C0 }
function DScriptGroupGetTopRightCoordYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE2AC(VectorValue); Result := VectorValue[1]; end;
end;

{ $006619F4 }
function DScriptGroupGetTopRightCoordZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE2AC(VectorValue); Result := VectorValue[2]; end;
end;

{ $00661A28 }
function DScriptGroupGetBottomLeftCoordXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE398(VectorValue); Result := VectorValue[0]; end;
end;

{ $00661A5C }
function DScriptGroupGetBottomLeftCoordYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE398(VectorValue); Result := VectorValue[1]; end;
end;

{ $00661A90 }
function DScriptGroupGetBottomLeftCoordZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE398(VectorValue); Result := VectorValue[2]; end;
end;

{ $00661AC4 }
function DScriptGroupGetBottomRightCoordXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE484(VectorValue); Result := VectorValue[0]; end;
end;

{ $00661AF8 }
function DScriptGroupGetBottomRightCoordYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE484(VectorValue); Result := VectorValue[1]; end;
end;

{ $00661B2C }
function DScriptGroupGetBottomRightCoordZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007BE484(VectorValue); Result := VectorValue[2]; end;
end;

{ $00661B60 }
function DScriptGroupGetRadiusByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007BFC9C;
end;

{ $00661B88 }
function DScriptGroupGetPositionXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FTargetPosition[0] else Result := 0.0;
end;

{ $00661BB4 }
function DScriptGroupGetPositionYByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FTargetPosition[1] else Result := 0.0;
end;

{ $00661BE0 }
function DScriptGroupGetPositionZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FTargetPosition[2] else Result := 0.0;
end;

{ $00661C0C }
procedure DScriptGroupCalcCentralPositionByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B39F0;
end;

{ $00661C2C }
procedure DScriptGroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer;needdefragmentation: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.FField0529 := needdefragmentation;
end;

{ $00661C50 }
function DScriptGroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FGameObjectsGrid.FField0529;
end;

{ $00661C74 }
function DScriptGroupGetAbsoluteHeightByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007BEAC4;
end;

{ $00661C9C }
function DScriptGroupGetAbsoluteWidthByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007BEAEC;
end;

{ $00661CC4 }
function DScriptGroupGetDistanceByHandle(grhandle: Integer;grhandletarget: Integer):Single; stdcall;
label Missing,Branch1;
var
  Owner0: TXGroup;
  Value1: TXGroup;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(grhandletarget);
 if Owner0 = nil then goto Missing;
 if (Value1 = nil) then goto Missing;
 Result := Owner0.Sub_007BEB40(Value1);
 goto Branch1;
 Missing:
 Result := 0.0;
 Branch1:
 ;
end;

{ $00661D0C }
procedure DScriptGroupTurnToGroupByHandle(grhandle: Integer;grhandletarget: Integer); stdcall;
label Missing;
var
  Owner0: TXGroup;
  Value1: TXGroup;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(grhandletarget);
 if Owner0 = nil then goto Missing;
 Owner0.Sub_007B4578(Value1);
 Missing:
 ;
end;

{ $00661D40 }
procedure DScriptGroupSetPickedByHandle(grhandle: Integer; picked: Boolean); stdcall;
var
  Group: TXGroup;
  Value: Boolean;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  Value := picked;
  if (Group <> nil) and (Value <> Group.FPicked) then
  begin
    Group.SetPicked(Value);
    if Sub_00705944.FProject.FField74 = 2 then
      if Value then
        Sub_00705944.FProject.FGameManager.FPickedObjects.Sub_VMT04(Group)
      else
        Sub_00705944.FProject.FGameManager.FPickedObjects.Sub_VMT08(Group);
  end;
end;

{ $00661DB8 }
function DScriptGroupGetPickedByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FPicked else Result := False;
end;

{ $00661DDC }
function DScriptGetGroupGameObjectsGridIsGameObjectInRowByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean; stdcall;
var
  Group: TXGroup;
  Obj: TXGameObject;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  Obj := Sub_00705944.Sub_00706090(gohandle);
  Result := False;
  if (Group <> nil) and (Obj <> nil) then Result := Group.FGameObjectsGrid.Sub_007C2050(Obj, index);
end;

{ $00661E1C }
function DScriptGetGroupGameObjectsGridIsGameObjectInColByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean; stdcall;
var
  Group: TXGroup;
  Obj: TXGameObject;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  Obj := Sub_00705944.Sub_00706090(gohandle);
  Result := False;
  if (Group <> nil) and (Obj <> nil) then Result := Group.FGameObjectsGrid.Sub_007C20F0(Obj, index);
end;

{ $00661E5C }
function DScriptGetGroupGameObjectHandleByGridColRow(grhandle: Integer; col: Integer; row: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := HandleOf(Group.FGameObjectsGrid.Sub_007C126C(row, col)) else Result := 0;
end;

{ $00661E8C }
function DScriptGetGroupGameObjectHandleByGridColRowNearest(grhandle: Integer; col: Integer; row: Integer; colnearest: Boolean; rownearest: Boolean): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    Result := HandleOf(Group.FGameObjectsGrid.Sub_007C1290(row, col, rownearest, colnearest))
  else
    Result := 0;
end;

{ $00661EC4 }
procedure DScriptGroupApplyExtByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B7264;
end;

{ $00661EE4 }
function DScriptGroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FGameObjectsGrid.Sub_007C16DC else Result := False;
end;

{ $00661F08 }
function DScriptGroupGetCenterFirstRowXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007B40C4(VectorValue); Result := VectorValue[0]; end else Result := 0.0;
end;

{ $00661F44 }
function DScriptGroupGetCenterFirstRowZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007B40C4(VectorValue); Result := VectorValue[2]; end else Result := 0.0;
end;

{ $00661F80 }
function DScriptGroupGetCenterLastRowXByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007B4218(VectorValue); Result := VectorValue[0]; end else Result := 0.0;
end;

{ $00661FBC }
function DScriptGroupGetCenterLastRowZByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
  VectorValue: TAffineVector;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.Sub_007B4218(VectorValue); Result := VectorValue[2]; end else Result := 0.0;
end;

{ $00661FF8 }
procedure DScriptGroupFastCalcCentralPositionByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B3C28;
end;

{ $00662018 }
function DScriptGroupGetIsEnemyByHandle(grhandle: Integer;enemygrhandle: Integer):Boolean; stdcall;
label Missing;
var
  Owner0: TXGroup;
  Owner1: TXGroup;
begin
 Result := False;
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Owner1 := Sub_00705944.Sub_007060D8(enemygrhandle);
 if Owner0 = nil then goto Missing;
 if Owner1 = nil then goto Missing;
 Result := TXPlayer(Owner0.Sub_007B049C).Sub_0078EBD8(TXPlayer(Owner1.Sub_007B049C));
 Missing:
 ;
end;

{ $00662068 }
function DScriptGetGroupIntValueByHandle(grhandle: Integer;const key: AnsiString):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateMachine.Sub_0086409C(key) else Result := 0;
end;

{ $00662090 }
procedure DScriptSetGroupIntValueByHandle(grhandle: Integer;const key: AnsiString;value: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_008640F4(key, value);
end;

{ $006620B8 }
procedure DScriptSetGroupStateTargetPositionByHandle(grhandle: Integer;x: Single;y: Single;z: Single); stdcall;
label Missing;
var
  Owner0: TXGroup;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 = nil then goto Missing;
 Owner0.FStateTargetPosition.Sub_00890D34(0, x);
 Owner0.FStateTargetPosition.Sub_00890D34(1, y);
 Owner0.FStateTargetPosition.Sub_00890D34(2, z);
 Missing:
 ;
end;

{ $00662104 }
function DScriptGetGroupFloatValueByHandle(grhandle: Integer;const key: AnsiString):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateMachine.Sub_00863FDC(key) else Result := 0.0;
end;

{ $00662138 }
procedure DScriptSetGroupFloatValueByHandle(grhandle: Integer;const key: AnsiString;value: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_00864040(key, value);
end;

{ $00662160 }
function DScriptGetGroupCountNearestObjectsByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007BDF54 else Result := 0;
end;

{ $00662184 }
procedure DScriptGroupClearNearestObjectsByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BDF60;
end;

{ $006621A4 }
procedure DScriptGroupGetNearestObjectsInAreaByHandle(grhandle: Integer;x: Single;y: Single;width: Single;height: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BDF6C(x, y, width, height);
end;

{ $006621D0 }
function DScriptGetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := HandleOf(Group.Sub_007BDF28(index)) else Result := 0;
end;

{ $006621FC }
procedure DScriptGroupSetDirectionViaAngleByHandle(grhandle: Integer;angle: Single); stdcall;
label Missing;
var
  Owner0: TXGroup;
  Vector1: TAffineVector;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 <> nil then begin
 Vector1 := Sub_00510464(angle);
 Owner0.FTargetDirection[0] := Vector1[0];
 Owner0.FTargetDirection[1] := Vector1[1];
 Owner0.FTargetDirection[2] := Vector1[2];
 end;
 Missing:
 ;
end;

{ $0066223C }
function DScriptGetAngleViaDirectionByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B45D0 else Result := 0.0;
end;

{ $0066226C }
function DScriptGetInvertAngleViaDirectionByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B4644 else Result := 180.0;
end;

{ $0066229C }
function DScriptGroupGameObjectsGridGetCountNullCellsHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.Sub_007B1F4C - Group.FGameObjectsGrid.FField0C else Result := 0;
end;

{ $006622CC }
function DScriptGroupGameObjectsGridGetGameObjectHandlePosition(gohandle: Integer; var col: Integer; var row: Integer): Boolean; stdcall;
var
  Obj: TXGameObject;
  P: TSmallPoint;
begin
  Obj := Sub_00705944.Sub_00706090(gohandle);
  if (Obj <> nil) and (Obj.FGroup <> nil) then
  begin
    P := TXGroup(Obj.FGroup).FGameObjectsGrid.Sub_007C2190(Obj);
    col := P.x;
    row := P.y;
    if (P.x < 0) or (P.y < 0) then Result := False else Result := True;
  end
  else
  begin
    col := -1;
    row := -1;
    Result := False;
  end;
end;

{ $00662340 }
procedure DScriptGroupGameObjectsGridSetGameObjectHandlePosition(gohandle: Integer; const col: Integer; const row: Integer); stdcall;
var
  Obj: TXGameObject;
  Group: TXGroup;
begin
  Obj := Sub_00705944.Sub_00706090(gohandle);
  if (Obj <> nil) and (Obj.FGroup <> nil) then
  begin
    Group := TXGroup(Obj.FGroup);
    if Sub_004A6B30(col, 0, Group.FGameObjectsGrid.FField10 - 1) and
       Sub_004A6B30(row, 0, Group.FGameObjectsGrid.FField18 - 1) then
      TXGroup(Obj.FGroup).FGameObjectsGrid.FField04[row][col] := Obj;
  end;
end;

{ $006623DC }
procedure DScriptGroupGameObjectsGridDefragmantationByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.Sub_007C1998;
end;

{ $006623FC }
function DScriptGroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FGameObjectsGrid.Sub_007C17B4 else Result := False;
end;

{ $00662420 }
procedure DScriptGroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.Sub_007C1BD8;
end;

{ $00662440 }
procedure DScriptSetGroupMakeCollectingPointsByHandle(grhandle: Integer;makecollectingpoints: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FMakeCollectingPoints := makecollectingpoints;
end;

{ $00662464 }
function DScriptGetGroupMakeCollectingPointsByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FMakeCollectingPoints;
end;

{ $00662488 }
procedure DScriptSetGroupCollectingPointsMinAngleByHandle(grhandle: Integer;aminangle: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FCollectingPointsMinAngle := aminangle;
end;

{ $006624AC }
function DScriptGetGroupCollectingPointsMinAngleByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FCollectingPointsMinAngle;
end;

{ $006624D4 }
procedure DScriptSetGroupSmoothPointsStartByHandle(grhandle: Integer;smoothpointsstart: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FSmoothPointsStart := smoothpointsstart;
end;

{ $006624F8 }
function DScriptGetGroupSmoothPointsStartByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FSmoothPointsStart;
end;

{ $0066251C }
procedure DScriptSetGroupSmoothPointsEndByHandle(grhandle: Integer;smoothpointsend: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FSmoothPointsEnd := smoothpointsend;
end;

{ $00662540 }
function DScriptGetGroupSmoothPointsEndByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FSmoothPointsEnd;
end;

{ $00662564 }
procedure DScriptSetGroupUseArrowAngleByHandle(grhandle: Integer;usearrowangle: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FUseArrowAngle := usearrowangle;
end;

{ $00662588 }
function DScriptGetGroupUseArrowAngleByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FUseArrowAngle;
end;

{ $006625AC }
procedure DScriptSetGroupStretchFactorByHandle(grhandle: Integer;stretchfactor: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStretchFactor := stretchfactor;
end;

{ $006625D0 }
function DScriptGetGroupStretchFactorByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStretchFactor;
end;

{ $006625F8 }
procedure DScriptSetGroupCollisionPriorityByHandle(grhandle: Integer;collisionpriority: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FCollisionInterface.FPriority := collisionpriority;
end;

{ $0066261C }
function DScriptGetGroupCollisionPriorityByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FCollisionInterface.FPriority;
end;

{ $00662644 }
procedure DScriptSetGroupTestPriorityOptionByHandle(grhandle: Integer; tpo: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    Group.FCollisionInterface.FTestPriorityOption := TXCollisionTestPriorityOption(
      Sub_00895358(CollisionTestPriorityOptionNames, tpo, Ord(Group.FCollisionInterface.FTestPriorityOption)));
end;

{ $006626BC }
function DScriptGetGroupTestPriorityOptionByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    Result := CollisionTestPriorityOptionNames[Group.FCollisionInterface.FTestPriorityOption]
  else
    Result := '';
end;

{ $00662700 }
function DScriptGetGroupUncollidedPositionByHandle(grhandle: Integer; x: Single; y: Single; rad: Integer; var resx: Single; var resy: Single): Boolean; stdcall;
var
  Group: TXGroup;
  V, R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    V := Sub_004A2144(x, 0, y);
    Result := Group.FCollisionInterface.Sub_0084A5A4(V, R, rad);
    resx := R[0];
    resy := R[2];
  end
  else
  begin
    resx := x;
    resy := y;
    Result := False;
  end;
end;

{ $00662768 }
function DScriptGetGroupSTOHandleByHandle(grhandle: Integer):Integer; stdcall;
label Missing,Branch1,Branch2;
var
  Owner0: TXGroup;
  Owner1: TObject;
  Value2: Byte;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 <> nil then begin
 Owner1 := Owner0.FStateTargetObject;
 Value2 := Byte(Owner1 is TXGroup);
 if (Value2 = 0) then goto Missing;
 Result := TXGroup(Owner1).Sub_007B03C0;
 goto Branch2;
 Missing:
 Result := HandleOf(Owner0.FStateTargetObject);
 goto Branch2;
 end;
 Branch1:
 Result := 0;
 Branch2:
 ;
end;

{ $006627AC }
procedure DScriptSetGroupSTOHandleByHandle(grhandle: Integer;stohandle: Integer); stdcall;
label Missing,Branch1,Branch2;
var
  Owner0: TXGroup;
  Value1: Integer;
  Value2: TXGroup;
  Value3: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 <> nil then begin
 Value1 := stohandle;
 Value2 := Sub_00705944.Sub_007060D8(Value1);
 if (Value2 = nil) then goto Missing;
 Owner0.Sub_007B1F54(Value2);
 goto Branch2;
 Missing:
 Value3 := Sub_00705944.Sub_00706090(Value1);
 if (Value3 = nil) then goto Branch1;
 Owner0.Sub_007B1F54(TObject(PtrInt(Value1)));
 goto Branch2;
 Branch1:
 Owner0.Sub_007B1F54(nil);
 end;
 Branch2:
 ;
end;

{ $0066280C }
function DScriptGetGroupSTOTypeByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
  Target: TObject;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    Target := Group.FStateTargetObject;
    if Target is TXGroup then Result := 1
    else if Target is TXGameObject then Result := 2
    else Result := 0;
  end
  else
    Result := 0;
end;

{ $00662864 }
function DScriptGetGroupSTArrowAngleByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateTargetAngle else Result := 0.0;
end;

{ $00662894 }
procedure DScriptSetGroupSTArrowAngleByHandle(grhandle: Integer;angle: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BFD1C(angle);
end;

{ $006628B4 }
function DScriptGetGroupStateCollectingCounterByHandle(grhandle: Integer):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.FCollectingCount;
 goto Branch1;
 Missing:
 Result := - 1;
 Branch1:
 ;
end;

{ $006628D8 }
procedure DScriptSetGroupPriorityByHandle(priority: Integer;grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Fpriority := priority;
end;

{ $006628F8 }
function DScriptGetGroupPriorityByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Fpriority else Result := 0;
end;

{ $00662918 }
procedure DScriptSetGroupCircularByHandle(grhandle: Integer;circular: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FCircular := circular;
end;

{ $0066293C }
function DScriptGetGroupCircularByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FCircular else Result := False;
end;

{ $00662960 }
function DScriptGetGroupCircularBuildedByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FCircularBuilded else Result := False;
end;

{ $00662984 }
function DScriptGetGroupBaseReflectedByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FBaseReflect else Result := False;
end;

{ $006629A8 }
function DScriptGetGroupFinalReflectedByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FFinalReflect else Result := False;
end;

{ $006629CC }
function DScriptGetGroupTagByHandle(grhandle: Integer):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.FTag;
 goto Branch1;
 Missing:
 Result := - 1;
 Branch1:
 ;
end;

{ $006629F0 }
procedure DScriptSetGroupTagByHandle(grhandle: Integer;tag: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FTag := tag;
end;

{ $00662A14 }
function DScriptGetGroupRelativeQuarterExtByHandle(grhandle1: Integer; grhandle2: Integer; fov: Single): Integer; stdcall;
var
  Group1, Group2: TXGroup;
begin
  Group1 := Sub_00705944.Sub_007060D8(grhandle1);
  Group2 := Sub_00705944.Sub_007060D8(grhandle2);
  if (Group1 <> nil) and (Group2 <> nil) then Result := Group1.Sub_007BF904(Group2, fov) and $7F else Result := 0;
end;

{ $00662A58 }
function DScriptGetGroupRelativeQuarterPointExtByHandle(grhandle: Integer; x: Single; y: Single; fov: Single): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.Sub_007BF7F0(x, y, fov) and $7F else Result := 0;
end;

{ $00662A8C }
function DScriptGetGroupPlayerHandleByHandle(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := HandleOf(Group.Sub_007B049C) else Result := 0;
end;

{ $00662AB4 }
function DScriptGetGroupBoolValueByHandle(grhandle: Integer;const key: AnsiString):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateMachine.Sub_0086414C(key) else Result := False;
end;

{ $00662ADC }
procedure DScriptSetGroupBoolValueByHandle(grhandle: Integer;const key: AnsiString;value: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_008641D8(key, value);
end;

{ $00662B04 }
procedure DScriptSetGroupValueIndByHandle(grhandle: Integer;index: Integer;const value: AnsiString); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_0086422C(index, value);
end;

{ $00662B2C }
function DScriptGetGroupValueIndByHandle(grhandle: Integer;index: Integer): AnsiString; stdcall;
label Missing;
var
  Owner0: TXGroup;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 = nil then goto Missing;
 Result := Owner0.FStateMachine.Sub_00864210(index);
 Missing:
 ;
end;

{ $00662B58 }
function DScriptGetGroupIntValueIndByHandle(grhandle: Integer;index: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateMachine.Sub_008642F8(index) else Result := 0;
end;

{ $00662B80 }
procedure DScriptSetGroupIntValueIndByHandle(grhandle: Integer;index: Integer;value: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_00864350(index, value);
end;

{ $00662BA8 }
function DScriptGetGroupFloatValueIndByHandle(grhandle: Integer;index: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateMachine.Sub_00864238(index);
end;

{ $00662BD4 }
procedure DScriptSetGroupFloatValueIndByHandle(grhandle: Integer;index: Integer;value: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_0086429C(index, value);
end;

{ $00662BFC }
function DScriptGetGroupBoolValueIndByHandle(grhandle: Integer;index: Integer):Boolean; stdcall;
label Missing;
var
  Value0: TXGroup;
  Value1: Boolean;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Value1 := Value0.FStateMachine.Sub_008643A8(index);
 Missing:
 Result := Value1;
 ;
end;

{ $00662C28 }
procedure DScriptSetGroupBoolValueIndByHandle(grhandle: Integer;index: Integer;value: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_0086444C(index, value);
end;

{ $00662C50 }
function DScriptGetGroupKeyNameIndByHandle(grhandle: Integer;index: Integer): AnsiString; stdcall;
label Missing;
var
  Owner0: TXGroup;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 if Owner0 = nil then goto Missing;
 Result := Owner0.FStateMachine.Sub_00864484(index);
 Missing:
 ;
end;

{ $00662C7C }
procedure DScriptSetGroupKeyNameIndByHandle(grhandle: Integer;index: Integer;const name: AnsiString); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_008644A0(index, name);
end;

{ $00662CA4 }
procedure DScriptSetGroupCollidedStateNameByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  Name: AnsiString;
  I: Integer;
begin
  Name := statename;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007CE44C(Name);
end;

{ $00662D24 }
procedure DScriptSetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  Name: AnsiString;
  I: Integer;
begin
  Name := statename;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007CE4CC(Name);
end;

{ $00662DA4 }
procedure DScriptSetGroupCollisionStateNamesByHandle(grhandle: Integer; const collidedstatename: AnsiString; const uncollidedstatename: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
    begin
      Group.Sub_007B1D58(I).Sub_007CE44C(collidedstatename);
      Group.Sub_007B1D58(I).Sub_007CE4CC(uncollidedstatename);
    end;
end;

{ $00662E00 }
function DScriptGetGroupVarsCountByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FStateMachine.Sub_008644AC else Result := 0;
end;

{ $00662E24 }
procedure DScriptSetGroupVarsCountByHandle(grhandle: Integer;count: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateMachine.Sub_008644B8(count);
end;

{ $00662E48 }
procedure DScriptSetGroupGameObjectsCurrentPointByHandle(grhandle: Integer; index: Integer); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      TXTrackPoint(Group.Sub_007B1D58(I).FField0495).Sub_007D1D34(index);
end;

{ $00662E98 }
procedure DScriptSetGroupGameObjectsExecuteStateByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  Obj: TXGameObject;
  Name: AnsiString;
  I, Idx: Integer;
begin
  Name := statename;
  Idx := -1;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
    begin
      Obj := Group.Sub_007B1D58(I);
      if SameText(ObjectStates(Obj).Sub_00863E74(Idx), Name) then
        Obj.Sub_007CA4F8(Idx)
      else
      begin
        Idx := ObjectStates(Obj).Sub_00863C3C(Name);
        Obj.Sub_007CA4F8(Idx);
      end;
    end;
end;

{ $00662F74 }
procedure DScriptSetGroupGameObjectsExecuteStateByCollideTagByHandle(grhandle: Integer; atag: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  Obj: TXGameObject;
  Name: AnsiString;
  I, Idx: Integer;
begin
  Name := statename;
  Idx := -1;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
    begin
      Obj := Group.Sub_007B1D58(I);
      if Obj.FCollidedTag = atag then
        if SameText(ObjectStates(Obj).Sub_00863E74(Idx), Name) then
          Obj.Sub_007CA4F8(Idx)
        else
        begin
          Idx := ObjectStates(Obj).Sub_00863C3C(Name);
          Obj.Sub_007CA4F8(Idx);
        end;
    end;
end;

{ $0066305C }
procedure DScriptSetGroupGameObjectsDelayExecuteStateByHandle(grhandle: Integer; const statename: AnsiString; aoffset, anoise, ainc: Single); stdcall;

  procedure DelayState(Obj: TXGameObject; var Idx: Integer; Delay: Single);
  begin
    if not SameText(ObjectStates(Obj).Sub_00863E74(Idx), statename) then
      Idx := ObjectStates(Obj).Sub_00863C3C(statename);
    if Idx <> Obj.FField0746 - 1 then
      Obj.Sub_007CA374(Idx, Delay);
  end;

var
  Group: TXGroup;
  Player: TXPlayer;
  Obj: TXGameObject;
  Base, Delay: Single;
  I, Row, Col, Idx: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group = nil then
    Exit;
  Idx := -1;
  Base := (Group.FGameObjectsGrid.FField18 - 1) * ainc + aoffset;
  Player := TXPlayer(Group.Sub_007B049C);
  if Group.FCircularBuilded then
  begin
    for I := Group.Sub_007B1F4C - 1 downto 0 do
    begin
      Player.Sub_0078EE24;
      Delay := Player.Sub_0078E2BC * anoise;
      Obj := Group.Sub_007B1D58(I);
      DelayState(Obj, Idx, Delay);
    end;
  end
  else if Group.FFinalReflect then
  begin
    for Row := 0 to Group.FGameObjectsGrid.FField18 - 1 do
    begin
      for Col := 0 to Group.FGameObjectsGrid.FField10 - 1 do
      begin
        Obj := Group.FGameObjectsGrid.Sub_007C126C(Row, Col);
        if Obj <> nil then
        begin
          Player.Sub_0078EE24;
          Delay := Player.Sub_0078E2BC * anoise - anoise / 2 + Base;
          DelayState(Obj, Idx, Delay);
        end;
      end;
      Base := Base - ainc;
    end;
  end
  else
  begin
    for Row := Group.FGameObjectsGrid.FField18 - 1 downto 0 do
    begin
      for Col := Group.FGameObjectsGrid.FField10 - 1 downto 0 do
      begin
        Obj := Group.FGameObjectsGrid.Sub_007C126C(Row, Col);
        if Obj <> nil then
        begin
          Player.Sub_0078EE24;
          Delay := Player.Sub_0078E2BC * anoise - anoise / 2 + Base;
          DelayState(Obj, Idx, Delay);
        end;
      end;
      Base := Base - ainc;
    end;
  end;
end;

{ $00663368 }
procedure DScriptSetGroupGameObjectsTrackPointClearByHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      TXTrackPoint(Group.Sub_007B1D58(I).FField0495).Sub_007D5AC0;
end;

{ $006633B0 }
procedure DScriptSetGroupGameObjectsSwitchToStateByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  Name: AnsiString;
  I: Integer;
begin
  Name := statename;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007CA2FC(Name);
end;

{ $00663430 }
procedure DScriptSetGroupGameObjectsIntValueByHandle(grhandle: Integer; const key: AnsiString; value: Integer); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007C32EC.Sub_008640F4(key, value);
end;

{ $00663480 }
procedure DScriptSetGroupGameObjectsFloatValueByHandle(grhandle: Integer; const key: AnsiString; value: Single); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007C32EC.Sub_00864040(key, value);
end;

{ $006634D0 }
procedure DScriptSetGroupGameObjectsBoolValueByHandle(grhandle: Integer; const key: AnsiString; value: Boolean); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007C32EC.Sub_008641D8(key, value);
end;

{ $00663520 }
procedure DScriptSetGroupGameObjectsValueByHandle(grhandle: Integer; const key: AnsiString; const value: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007C32EC.Sub_00863FD0(key, value);
end;

{ $00663570 }
procedure DScriptSetGroupGameObjectsIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007C32EC.Sub_00864350(index, value);
end;

{ $006635C0 }
procedure DScriptSetGroupGameObjectsFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Single); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007C32EC.Sub_0086429C(index, value);
end;

{ $00663610 }
procedure DScriptSetGroupGameObjectsValueIndByHandle(grhandle: Integer; index: Integer; const value: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007C32EC.Sub_0086422C(index, value);
end;

{ $00663660 }
procedure DScriptSetGroupGameObjectsBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      Group.Sub_007B1D58(I).Sub_007C32EC.Sub_0086444C(index, value);
end;

{ $006636B0 }
procedure DScriptSetGroupGameObjectsExecuteStateResetTrackPointByHandle(grhandle: Integer; const statename: AnsiString); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
    begin
      TXTrackPoint(Group.Sub_007B1D58(I).FField0495).Sub_007D1D34(0);
      Group.Sub_007B1D58(I).Sub_007CA310(statename);
      TXTrackPoint(Group.Sub_007B1D58(I).FField0495).Sub_007D5AC0;
    end;
end;

{ $00663724 }
function DScriptGetGroupNameByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FName else Result := '';
end;

{ $00663758 }
function DScriptGetGroupStringTagByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FTagString else Result := '';
end;

{ $00663790 }
procedure DScriptSetGroupStringTagByHandle(grhandle: Integer;const tag: AnsiString); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FTagString := tag;
end;

{ $006637BC }
procedure DScriptSetMinMaxGridCols(grhandle: Integer;mincol: Integer;maxcol: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then begin Obj.FGameObjectsGrid.FField30 := mincol; Obj.FGameObjectsGrid.FField34 := maxcol; end;
end;

{ $006637E4 }
procedure DScriptGetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    mincol := Group.FGameObjectsGrid.FField30;
    maxcol := Group.FGameObjectsGrid.FField34;
  end;
end;

{ $00663814 }
procedure DScriptSetGroupNameByHandle(grhandle: Integer;const name: AnsiString); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FName := name;
end;

{ $0066383C }
function DScriptGetGroupIndexByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := TCollectionItem(Obj).Index else Result := 0;
end;

{ $00663860 }
function DScriptGetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Single; y: Single; width: Single; height: Single): Integer; stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Result := 0;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group = nil then
    Exit;
  Group.Sub_007BDF6C(x, y, width, height);
  for I := 0 to Group.Sub_007BDF54 - 1 do
    if (Group.Sub_007BDF28(I) is TXGameObject) and (TXGameObject(Group.Sub_007BDF28(I)).FGroup <> nil) and
       TXGroup(TXGameObject(Group.Sub_007BDF28(I)).FGroup).FEnabled and
       TXPlayer(Group.Sub_007B049C).Sub_0078EBD8(TXPlayer(TXGameObject(Group.Sub_007BDF28(I)).FOwnerPlayer)) then
    begin
      Result := TXGroup(TXGameObject(Group.Sub_007BDF28(I)).FGroup).Sub_007B03C0;
      Break;
    end;
end;

{ $00663934 }
function DScriptGetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Single; y: Single; width: Single; height: Single): Integer; stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Result := 0;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group = nil then
    Exit;
  Group.Sub_007BDF6C(x, y, width, height);
  for I := 0 to Group.Sub_007BDF54 - 1 do
    if (Group.Sub_007BDF28(I) is TXGameObject) and (TXGameObject(Group.Sub_007BDF28(I)).FGroup <> nil) and
       ((TXGameObject(Group.Sub_007BDF28(I)).FOwnerPlayer = Group.Sub_007B049C) or
        TXPlayer(Group.Sub_007B049C).Sub_0078EB78(TXPlayer(TXGameObject(Group.Sub_007BDF28(I)).FOwnerPlayer))) then
    begin
      Result := TXGroup(TXGameObject(Group.Sub_007BDF28(I)).FGroup).Sub_007B03C0;
      Break;
    end;
end;

{ $00663A14 }
procedure DScriptSetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection: Boolean); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    for I := Group.Sub_007B1F4C - 1 downto 0 do
      TXSpaceChild(Group.Sub_007B1D58(I).FTagObject).Sub_0081FE20(collisiondetection);
end;

{ $00663A64 }
function DScriptGroupGetAngleViaCentralDirectionByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B48C8 else Result := 0.0;
end;

{ $00663A94 }
function DScriptGroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B4644 else Result := 180.0;
end;

{ $00663AC4 }
function DScriptGroupGetAngleToGroup(grhandle: Integer;togrhandle: Integer):Single; stdcall;
label Missing,Branch1;
var
  Owner0: TXGroup;
  Value1: TXGroup;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(togrhandle);
 if Owner0 = nil then goto Missing;
 if (Value1 = nil) then goto Missing;
 Result := Owner0.Sub_007B480C(Value1);
 goto Branch1;
 Missing:
 Result := 0.0;
 Branch1:
 ;
end;

{ $00663B0C }
procedure DScriptGroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Single; time: Single; var posx: Single; var posz: Single); stdcall;
var
  Group, ToGroup: TXGroup;
  D, N, R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  ToGroup := Sub_00705944.Sub_007060D8(togrhandle);
  if (Group <> nil) and (ToGroup <> nil) then
  begin
    ToGroup.Sub_007B3C28;
    D := Sub_004A3308(ToGroup.FDirection);
    N := Sub_004A3564(D);
    Group.Sub_007B4520(N, R, speed, time);
    posx := R[0];
    posz := R[2];
  end
  else
  begin
    posx := 0;
    posz := 0;
  end;
end;

{ $00663B94 }
procedure DScriptGroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Single; time: Single; var posx: Single; var posz: Single); stdcall;
var
  Group, ToGroup: TXGroup;
  D, R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  ToGroup := Sub_00705944.Sub_007060D8(togrhandle);
  if (Group <> nil) and (ToGroup <> nil) then
  begin
    ToGroup.Sub_007B3C28;
    D := Sub_004A3308(ToGroup.FDirection);
    Group.Sub_007B4520(D, R, speed, time);
    posx := R[0];
    posz := R[2];
  end
  else
  begin
    posx := 0;
    posz := 0;
  end;
end;

{ $00663C10 }
procedure DScriptGroupCalcEnemyGroupDataByHandle(grhandle: Integer;maxdist: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B2100(maxdist);
end;

{ $00663C30 }
function DScriptGetGroupCountOfEnemyGroupByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B2288 else Result := 0;
end;

{ $00663C54 }
function DScriptGetGroupEnemyGroupDataHandleByHandle(grhandle: Integer;index: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B229C(index).Sub_007B03C0 else Result := 0;
end;

{ $00663C84 }
function DScriptGetGroupEnemyGroupDataDistByHandle(grhandle: Integer;index: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B22C4(index) else Result := 0.0;
end;

{ $00663CB4 }
function DScriptGetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.Sub_007B22FC(index) and $7F else Result := 0;
end;

{ $00663CE4 }
function DScriptGetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.Sub_007B2328(index) and $7F else Result := 0;
end;

{ $00663D14 }
procedure DScriptGroupCalcFriendGroupDataByHandle(grhandle: Integer;maxdist: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B24BC(maxdist);
end;

{ $00663D34 }
function DScriptGetGroupCountOfFriendGroupByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B2568 else Result := 0;
end;

{ $00663D58 }
function DScriptGetGroupFriendGroupDataHandleByHandle(grhandle: Integer;index: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B257C(index).Sub_007B03C0 else Result := 0;
end;

{ $00663D88 }
function DScriptGetGroupFriendGroupDataDistByHandle(grhandle: Integer;index: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B25AC(index) else Result := 0.0;
end;

{ $00663DB8 }
function DScriptGetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.Sub_007B25E4(index) and $7F else Result := 0;
end;

{ $00663DE8 }
function DScriptGetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.Sub_007B2610(index) and $7F else Result := 0;
end;

{ $00663E18 }
procedure DScriptSetGroupVisibleByHandle(grhandle: Integer;visible: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BFF48(visible);
end;

{ $00663E38 }
function DScriptGetGroupVisibleByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FVisible else Result := False;
end;

{ $00663E5C }
function DScriptGetGroupDirectPathToGroup(grhandle: Integer;togrhandle: Integer):Boolean; stdcall;
label Missing,Branch1;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Selected2: Boolean;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(togrhandle);
 if Owner0 = nil then goto Missing;
 if (Value1 = nil) then goto Missing;
 Selected2 := Owner0.Sub_007B44BC(Value1);
 Result := Selected2;
 goto Branch1;
 Missing:
 Selected2 := False;
 Result := Selected2;
 Branch1:
 ;
end;

{ $00663E98 }
function DScriptGetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer): Single; stdcall;
var
  Group, ToGroup: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  ToGroup := Sub_00705944.Sub_007060D8(togrhandle);
  if (Group <> nil) and (ToGroup <> nil) then
    Result := Group.Sub_007BEB14(ToGroup)
  else
    Result := MaxDistance; { bits $7F7FC99E }
end;

{ $00663EE0 }
function DScriptGetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer;togrhandle: Integer):Integer; stdcall;
label Missing,Branch1,Branch2;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Value2: TXGroup;
  Selected3: Integer;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(togrhandle);
 if Owner0 <> nil then begin
 if (Value1 = nil) then goto Branch1;
 Value2 := Owner0.Sub_007B2BB8(Value1);
 if (Value2 = nil) then goto Missing;
 Result := Value2.Sub_007B03C0;
 goto Branch2;
 Missing:
 Selected3 := 0;
 Result := Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3 := 0;
 Result := Selected3;
 Branch2:
 ;
end;

{ $00663F28 }
function DScriptGetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer;togrhandle: Integer):Integer; stdcall;
label Missing,Branch1,Branch2;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Value2: TXGroup;
  Selected3: Integer;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(togrhandle);
 if Owner0 <> nil then begin
 if (Value1 = nil) then goto Branch1;
 Value2 := Owner0.Sub_007B2EB4(Value1);
 if (Value2 = nil) then goto Missing;
 Result := Value2.Sub_007B03C0;
 goto Branch2;
 Missing:
 Selected3 := 0;
 Result := Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3 := 0;
 Result := Selected3;
 Branch2:
 ;
end;

{ $00663F70 }
function DScriptGetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer;togrhandle: Integer;aFOV: Single):Integer; stdcall;
label Missing,Branch1,Branch2;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Value2: TXGroup;
  Selected3: Integer;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(togrhandle);
 if Owner0 <> nil then begin
 if (Value1 = nil) then goto Branch1;
 Value2 := Owner0.Sub_007B3010(Value1, aFOV);
 if (Value2 = nil) then goto Missing;
 Result := Value2.Sub_007B03C0;
 goto Branch2;
 Missing:
 Selected3 := 0;
 Result := Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3 := 0;
 Result := Selected3;
 Branch2:
 ;
end;

{ $00663FBC }
function DScriptGetEnemyGroupBetweenGroupByHandle(grhandle: Integer;togrhandle: Integer):Integer; stdcall;
label Missing,Branch1,Branch2;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Value2: TXGroup;
  Selected3: Integer;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(togrhandle);
 if Owner0 <> nil then begin
 if (Value1 = nil) then goto Branch1;
 Value2 := Owner0.Sub_007B32AC(Value1);
 if (Value2 = nil) then goto Missing;
 Result := Value2.Sub_007B03C0;
 goto Branch2;
 Missing:
 Selected3 := 0;
 Result := Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3 := 0;
 Result := Selected3;
 Branch2:
 ;
end;

{ $00664004 }
function DScriptGetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer;togrhandle: Integer):Integer; stdcall;
label Missing,Branch1,Branch2;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Value2: TXGroup;
  Selected3: Integer;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(togrhandle);
 if Owner0 <> nil then begin
 if (Value1 = nil) then goto Branch1;
 Value2 := Owner0.Sub_007B3334(Value1);
 if (Value2 = nil) then goto Missing;
 Result := Value2.Sub_007B03C0;
 goto Branch2;
 Missing:
 Selected3 := 0;
 Result := Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3 := 0;
 Result := Selected3;
 Branch2:
 ;
end;

{ $0066404C }
function DScriptGetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer;togrhandle: Integer;afov: Single):Integer; stdcall;
label Missing,Branch1,Branch2;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Value2: TXGroup;
  Selected3: Integer;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(togrhandle);
 if Owner0 <> nil then begin
 if (Value1 = nil) then goto Branch1;
 Value2 := Owner0.Sub_007B3490(Value1, afov);
 if (Value2 = nil) then goto Missing;
 Result := Value2.Sub_007B03C0;
 goto Branch2;
 Missing:
 Selected3 := 0;
 Result := Selected3;
 goto Branch2;
 end;
 Branch1:
 Selected3 := 0;
 Result := Selected3;
 Branch2:
 ;
end;

{ $00664098 }
function DScriptGetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz: Single): Integer; stdcall;
var
  Group: TXGroup;
  First, Last: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    Last := Sub_004A2144(endx, 0, endz);
    First := Sub_004A2144(startx, 0, startz);
    { PORT: the original calls the handle getter on the result without a nil test }
    Result := Group.Sub_007B372C(First, Last).Sub_007B03C0;
  end
  else
    Result := 0;
end;

{ $006640F4 }
function DScriptGetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FMinDistIndexToEnemyGroup else Result := 0;
end;

{ $00664118 }
function DScriptGetGroupMinDistToEnemyGroupByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B263C else Result := 0.0;
end;

{ $00664148 }
function DScriptGetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B26A4.Sub_007B03C0 else Result := 0;
end;

{ $00664174 }
function DScriptGetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FMinDistIndexToFriendGroup else Result := 0;
end;

{ $00664198 }
function DScriptGetGroupMinDistToFriendGroupByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B2670 else Result := 0.0;
end;

{ $006641C8 }
function DScriptGetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B26CC.Sub_007B03C0 else Result := 0;
end;

{ $006641F4 }
function DScriptGetGroupGridChangedByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FGameObjectsGrid.Sub_007C256C else Result := False;
end;

{ $00664218 }
procedure DScriptGroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall;
var
  Group: TXGroup;
  R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    Group.Sub_007B40C4(R);
    x := R[0];
    z := R[2];
  end
  else
  begin
    x := 0;
    z := 0;
  end;
end;

{ $00664264 }
procedure DScriptGroupGetCenterLastRowByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall;
var
  Group: TXGroup;
  R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    Group.Sub_007B4218(R);
    x := R[0];
    z := R[2];
  end
  else
  begin
    x := 0;
    z := 0;
  end;
end;

{ $006642B0 }
procedure DScriptGroupGetCenterFirstColByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall;
var
  Group: TXGroup;
  R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    Group.Sub_007B436C(R);
    x := R[0];
    z := R[2];
  end
  else
  begin
    x := 0;
    z := 0;
  end;
end;

{ $006642FC }
procedure DScriptGroupGetCenterLastColByHandle(grhandle: Integer; var x: Single; var z: Single); stdcall;
var
  Group: TXGroup;
  R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    Group.Sub_007B4414(R);
    x := R[0];
    z := R[2];
  end
  else
  begin
    x := 0;
    z := 0;
  end;
end;

{ $00664348 }
function DScriptGetGroupInFrontOfGroupByHandle(grhandle: Integer;togrhandle: Integer):Boolean; stdcall;
label Missing,Branch1;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Selected2: Boolean;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_007060D8(togrhandle);
 if Owner0 = nil then goto Missing;
 if (Value1 = nil) then goto Missing;
 Selected2 := Owner0.Sub_007B493C(Value1);
 Result := Selected2;
 goto Branch1;
 Missing:
 Selected2 := False;
 Result := Selected2;
 Branch1:
 ;
end;

{ $00664384 }
function DScriptGetGroupFriendCountInQuarterByHandle(grhandle: Integer;dist: Single;rq: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B26F4(Byte (rq), dist) else Result := 0;
end;

{ $006643AC }
function DScriptGetGroupEnemyCountInQuarterByHandle(grhandle: Integer;dist: Single;rq: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B274C(Byte (rq), dist) else Result := 0;
end;

{ $006643D4 }
function DScriptGetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer;dist: Single;rq: Integer):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.Sub_007B27A4(rq, dist);
 goto Branch1;
 Missing:
 Result := - 1;
 Branch1:
 ;
end;

{ $006643FC }
function DScriptGetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer;dist: Single;rq: Integer):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.Sub_007B2824(rq, dist);
 goto Branch1;
 Missing:
 Result := - 1;
 Branch1:
 ;
end;

{ $00664424 }
function DScriptGetGroupNearestFriendIndexInDistByHandle(grhandle: Integer;dist: Single):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.Sub_007B28A4(dist);
 goto Branch1;
 Missing:
 Result := - 1;
 Branch1:
 ;
end;

{ $0066444C }
function DScriptGetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer;dist: Single):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.Sub_007B2910(dist);
 goto Branch1;
 Missing:
 Result := - 1;
 Branch1:
 ;
end;

{ $00664474 }
function DScriptGetGroupExistFriendInDistByHandle(grhandle: Integer;dist: Single):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B297C(dist) else Result := False;
end;

{ $00664498 }
function DScriptGetGroupExistEnemyInDistByHandle(grhandle: Integer;dist: Single):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B29C0(dist) else Result := False;
end;

{ $006644BC }
function DScriptGetGroupExistFriendInQuarterByHandle(grhandle: Integer;dist: Single;rq: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B2A04(Byte (rq), dist) else Result := False;
end;

{ $006644E4 }
function DScriptGetGroupExistEnemyInQuarterByHandle(grhandle: Integer;dist: Single;rq: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B2A5C(Byte (rq), dist) else Result := False;
end;

{ $0066450C }
function DScriptGetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer;dist: Single):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.Sub_007B2AB4(dist);
 goto Branch1;
 Missing:
 Result := - 1;
 Branch1:
 ;
end;

{ $00664534 }
procedure DScriptSetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean); stdcall;
begin
  SetDefragMode(grhandle, mode, DefragHoleH);
end;

{ $00664580 }
procedure DScriptSetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean); stdcall;
begin
  SetDefragMode(grhandle, mode, DefragHoleV);
end;

{ $006645CC }
procedure DScriptSetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean); stdcall;
begin
  SetDefragMode(grhandle, mode, DefragBalanceH);
end;

{ $00664618 }
procedure DScriptSetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean); stdcall;
begin
  SetDefragMode(grhandle, mode, DefragBalanceV);
end;

{ $00664664 }
procedure DScriptGetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    h := Group.FGameObjectsGrid.FField3A and DefragHoleH <> 0;
    v := Group.FGameObjectsGrid.FField3A and DefragHoleV <> 0;
  end
  else
  begin
    h := False;
    v := False;
  end;
end;

{ $006646A8 }
procedure DScriptGetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    h := Group.FGameObjectsGrid.FField3A and DefragBalanceH <> 0;
    v := Group.FGameObjectsGrid.FField3A and DefragBalanceV <> 0;
  end
  else
  begin
    h := False;
    v := False;
  end;
end;

{ $006646EC }
function DScriptGetGroupMaxHoleHorizontal(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FGameObjectsGrid.Sub_007C2DBC else Result := 0;
end;

{ $00664710 }
function DScriptGetGroupMaxHoleVertical(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FGameObjectsGrid.Sub_007C2EBC else Result := 0;
end;

{ $00664734 }
function DScriptGetGroupMaxUnbalanceHorizontal(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FGameObjectsGrid.Sub_007C2FBC else Result := 0;
end;

{ $00664758 }
function DScriptGetGroupMaxUnbalanceVertical(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FGameObjectsGrid.Sub_007C2FE0 else Result := 0;
end;

{ $0066477C }
procedure DScriptGetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer; maxevadedist: Single; var x: Single; var z: Single); stdcall;
var
  Group, FromGroup: TXGroup;
  R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  FromGroup := Sub_00705944.Sub_007060D8(fromgrhandle);
  if (Group <> nil) and (FromGroup <> nil) then
  begin
    Group.Sub_007B4788(FromGroup, R, maxevadedist);
    x := R[0];
    z := R[2];
  end
  else
  begin
    x := 0;
    z := 0;
  end;
end;

{ $006647E0 }
function DScriptGetGroupAdditingModeByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FAdditingMode;
end;

{ $00664804 }
procedure DScriptSetGroupAdditingModeByHandle(grhandle: Integer;additingmode: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FAdditingMode := additingmode;
end;

{ $00664828 }
function DScriptGetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer;dist: Single):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.Sub_007B2B38(dist);
 goto Branch1;
 Missing:
 Result := - 1;
 Branch1:
 ;
end;

{ $00664850 }
procedure DScriptGetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Single; var x: Single; var z: Single); stdcall;
var
  Group, ToGroup: TXGroup;
  R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  ToGroup := Sub_00705944.Sub_007060D8(togrhandle);
  if (Group <> nil) and (ToGroup <> nil) then
  begin
    Group.Sub_007B472C(ToGroup, R, maxcomedist);
    x := R[0];
    z := R[2];
  end;
end;

{ $006648A8 }
procedure DScriptGetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Single; var x: Single; var z: Single); stdcall;
var
  Group, ToGroup: TXGroup;
  R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  ToGroup := Sub_00705944.Sub_007060D8(togrhandle);
  if (Group <> nil) and (ToGroup <> nil) then
  begin
    Group.Sub_007B46C8(ToGroup, R, maxcomedist);
    x := R[0];
    z := R[2];
  end;
end;

{ $00664900 }
function DScriptGetGroupCCDirToPosByHandle(grhandle: Integer):Boolean; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.FCCDirToPos;
 goto Branch1;
 Missing:
 Result := Boolean (Byte (1));
 Branch1:
 ;
end;

{ $00664924 }
procedure DScriptSetGroupCCDirToPosByHandle(grhandle: Integer;ccdirtopos: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FCCDirToPos := ccdirtopos;
end;

{ $00664948 }
function DScriptGetGroupMovementGameObjectsCountByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FMovementGameObjects else Result := 0;
end;

{ $0066496C }
function DScriptGetGroupPositionChangedByHandle(grhandle: Integer):Boolean; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.FPositionChanged;
 goto Branch1;
 Missing:
 Result := Boolean (Byte (1));
 Branch1:
 ;
end;

{ $00664990 }
procedure DScriptGetGroupCenterDirectionByHandle(grhandle: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    x := Group.FDirection[0];
    y := Group.FDirection[1];
    z := Group.FDirection[2];
  end
  else
  begin
    x := 1;
    y := 0;
    z := 0;
  end;
end;

{ $006649D8 }
procedure DScriptSetGroupTagControlByHandle(grhandle: Integer;tagcontrol: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FTagControl := tagcontrol;
end;

{ $006649F8 }
function DScriptGetGroupTagControlByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FTagControl;
end;

{ $00664A18 }
function DScriptGetGroupArmyIndexByHandle(grhandle: Integer):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.FArmyIndex;
 goto Branch1;
 Missing:
 Result := - 1;
 Branch1:
 ;
end;

{ $00664A3C }
procedure DScriptSetGroupCancelCollectingByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B04D4;
end;

{ $00664A5C }
procedure DScriptSetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer;const state: AnsiString); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FStateCollectingPointReached := state;
end;

{ $00664A88 }
procedure DScriptSetGroupStretchBrushMatName(grhandle: Integer; const matname: AnsiString); stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    if Sub_00705944.FProject.GetRenderTree.FField138.FFieldAC = nil then
      Group.FStretchMatIndex := -1
    else
      Group.FStretchMatIndex := Sub_00705944.FProject.GetRenderTree.FField138.FFieldAC.Sub_00870AE0(matname);
end;

{ $00664AF4 }
function DScriptGetGroupStretchBrushMatName(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    if Sub_00705944.FProject.GetRenderTree.FField138.FFieldAC = nil then
      Result := ''
    else
      Result := Sub_00705944.FProject.GetRenderTree.FField138.FFieldAC.Sub_00870AB8(Group.FStretchMatIndex)
  else
    Result := '';
end;

{ $00664B6C }
function DScriptGetGroupDirectVisibleGroupByHandle(grhandle1: Integer;grhandle2: Integer;offset: Single;priority: Integer):Boolean; stdcall;
label Missing,Branch1;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Selected2: Boolean;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle1);
 Value1 := Sub_00705944.Sub_007060D8(grhandle2);
 if Owner0 = nil then goto Missing;
 if (Value1 = nil) then goto Missing;
 Selected2 := Owner0.Sub_007B63E4(Value1, priority, offset);
 Result := Selected2;
 goto Branch1;
 Missing:
 Selected2 := False;
 Result := Selected2;
 Branch1:
 ;
end;

{ $00664BAC }
function DScriptGetGroupCheckLineToGroup(grhandle1: Integer;grhandle2: Integer;priority: Integer):Boolean; stdcall;
label Missing,Branch1;
var
  Owner0: TXGroup;
  Value1: TXGroup;
  Selected2: Boolean;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle1);
 Value1 := Sub_00705944.Sub_007060D8(grhandle2);
 if Owner0 = nil then goto Missing;
 if (Value1 = nil) then goto Missing;
 Selected2 := Owner0.Sub_007B658C(Value1, priority);
 Result := Selected2;
 goto Branch1;
 Missing:
 Selected2 := False;
 Result := Selected2;
 Branch1:
 ;
end;

{ $00664BEC }
procedure DScriptSetGroupFlagmanHandleByHandle(grhandle: Integer;gohandle: Integer); stdcall;
label Missing;
var
  Owner0: TXGroup;
  Value1: TXGameObject;
begin
 Owner0 := Sub_00705944.Sub_007060D8(grhandle);
 Value1 := Sub_00705944.Sub_00706090(gohandle);
 if Owner0 = nil then goto Missing;
 Owner0.Sub_007B1EEC(Value1);
 Missing:
 ;
end;

{ $00664C20 }
function DScriptGetGroupFlagmanHandleByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := HandleOf(Obj.FFlagman) else Result := 0;
end;

{ $00664C44 }
procedure DScriptGetGroupsListInArea(x: Single; y: Single; width: Single; height: Single); stdcall;
begin
  Sub_00705944.FField60.Clear;
  Sub_00705944.FProject.GetSpacePartition.Sub_00823CA4(Sub_00705944.FField60, False,
    x - width / 2, y - height / 2, x + width / 2, y + height / 2);
end;

{ $00664CC8 }
function DScriptGetGroupsListCount():Integer; stdcall;
begin
 Result := Sub_00705944.FField60.FCount;
end;

{ $00664CD4 }
function DScriptGetGroupsListGroupHandleByIndex(aindex: Integer): Integer; stdcall;
begin
  if (aindex >= 0) and (aindex < Sub_00705944.FField60.FCount) then
    Result := TXGroup(Sub_00705944.FField60.Sub_0089DF30(aindex)).Sub_007B03C0
  else
    Result := 0;
end;

{ $00664D0C }
function DScriptGetGroupIntersectionKoefByHandle(grhandle: Integer):Single; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FIntersectionKoef else Result := 0.0;
end;

{ $00664D3C }
procedure DScriptSetGroupIntersectionKoefByHandle(grhandle: Integer;akoef: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FIntersectionKoef := akoef;
end;

{ $00664D60 }
procedure DScriptGroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: AnsiString); stdcall;
var
  Group: TXGroup;
  Obj: TXGameObject;
  Radius, Dist: Single;
  V: TAffineVector;
  I, Idx, Ring: Integer;
begin
  Idx := -1;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if (Group <> nil) and Group.FCircularBuilded then
  begin
    Radius := Group.Sub_007BED44;
    for I := Group.Sub_007B1F4C - 1 downto 0 do
    begin
      Obj := Group.Sub_007B1D58(I);
      V := Obj.FPosition.Sub_00890D28;
      Dist := Sub_005103E0(V, Group.FTargetPosition);
      Dist := Dist / Group.FMinY;
      Ring := Sub_004A6A5C(Dist);
      if Sub_004A6A5C(Radius / Group.FMinY) - 1 <= Ring then
        if SameText(ObjectStates(Obj).Sub_00863E74(Idx), state) then
          Obj.Sub_007CA4F8(Idx)
        else
        begin
          Idx := ObjectStates(Obj).Sub_00863C3C(state);
          Obj.Sub_007CA4F8(Idx);
        end;
    end;
  end;
end;

{ $00664EA0 }
procedure DScriptSetGroupExtPointsBuild(grhandle: Integer;avalue: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FExtPointsBuild := avalue;
end;

{ $00664EC4 }
procedure DScriptSetGroupExtPointsMinDist(grhandle: Integer;avalue: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FExtPointsMinDist := avalue;
end;

{ $00664EE8 }
procedure DScriptSetGroupExtPointsMaxDist(grhandle: Integer;avalue: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FExtPointsMaxDist := avalue;
end;

{ $00664F0C }
procedure DScriptSetGroupExtPointsAngle(grhandle: Integer;avalue: Single); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FExtPointsAngle := avalue;
end;

{ $00664F30 }
function DScriptGetGroupExtPointsBuild(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.FExtPointsBuild else Result := False;
end;

{ $00664F54 }
function DScriptGetGroupExtPointsMinDist(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.FExtPointsMinDist else Result := 0;
end;

{ $00664F84 }
function DScriptGetGroupExtPointsMaxDist(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.FExtPointsMaxDist else Result := 0;
end;

{ $00664FB4 }
function DScriptGetGroupExtPointsAngle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then Result := Group.FExtPointsAngle else Result := 0;
end;

{ $00664FE4 }
function DScriptGetGroupStretchBrushTrackMode(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FField0825 else Result := False;
end;

{ $00665008 }
procedure DScriptGroupAddTrackPosition(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B521C;
end;

{ $00665028 }
procedure DScriptGroupClearTrackPosition(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B5274;
end;

{ $00665048 }
function DScriptGroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az: Single): Boolean; stdcall;
var
  Group: TXGroup;
  P: TAffineVector;
  Res: Boolean;
begin
  ax := 0;
  az := 0;
  Res := False;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    P := NullVector;
    Res := Group.Sub_007B52EC(aindex, P);
    ax := P[0];
    az := P[2];
  end;
  Result := Res;
end;

{ $006650B0 }
function DScriptGroupGetTrackAngleByIndex(grhandle: Integer;aindex: Integer;var aangle: Single):Boolean; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Result := False;
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.Sub_007B5364(aindex, aangle);
 goto Branch1;
 Missing:
 aangle := 0;
 Branch1:
 ;
end;

{ $006650E8 }
function DScriptGroupGetTrackColsByIndex(grhandle: Integer;aindex: Integer;var acols: Integer):Boolean; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Result := False;
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.Sub_007B53C0(aindex, acols);
 goto Branch1;
 Missing:
 acols := 0;
 Branch1:
 ;
end;

{ $00665120 }
function DScriptGroupGetTrackPositionCount(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B5424 else Result := 0;
end;

{ $00665144 }
procedure DScriptGroupDeleteTrackByIndex(grhandle: Integer;aindex: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B529C(aindex);
end;

{ $00665164 }
function DScriptGetGroupIsTrackMode(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := (Integer (Obj.Sub_007B5424) > 0) else Result := False;
end;

{ $00665190 }
procedure DScriptGetGroupTrackTargetProp(grhandle: Integer; var ax, az: Single; var aangle: Single; var acols: Integer); stdcall;
var
  Group: TXGroup;
  P, N: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    if Group.Sub_007B5424 > 0 then
    begin
      Group.Sub_007B52EC(Group.Sub_007B5424 - 1, P);
      ax := P[0];
      az := P[2];
      Group.Sub_007B5364(Group.Sub_007B5424 - 1, aangle);
      Group.Sub_007B53C0(Group.Sub_007B5424 - 1, acols);
    end
    else
    begin
      ax := Group.FTargetPosition[0];
      az := Group.FTargetPosition[2];
      N := Sub_004A3564(ZVector);
      aangle := -Sub_00510BBC(N, Group.FTargetDirection);
      acols := Group.FGameObjectsGrid.FField10;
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

{ $00665260 }
procedure DScriptGetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Single; var x,y,z: Single); stdcall;
var
  Group: TXGroup;
  R: TAffineVector;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    R := Group.Sub_007BFA38(radius, retreatdistance);
    x := R[0];
    y := R[1];
    z := R[2];
  end
  else
  begin
    x := 0;
    y := 0;
    z := 0;
  end;
end;

{ $006652C0 }
procedure DScriptGroupRebuildCmds(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BE054;
end;

{ $006652E0 }
function DScriptGetGroupActionsCount(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.Sub_007B5190 else Result := 0;
end;

{ $00665304 }
procedure DScriptGroupActionRemoveByIndex(grhandle: Integer;aaction: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B51D8(aaction);
end;

{ $00665324 }
procedure DScriptGroupActionsClear(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B5210;
end;

{ $00665344 }
function DScriptGetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): AnsiString; stdcall;
var
  Group: TXGroup;
  Action: TXStateMachineStack;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    Action := Group.Sub_007B519C(aaction);
    if Action <> nil then Result := Action.Sub_008653E4(aname) else Result := '';
  end
  else
    Result := '';
end;

{ $00665390 }
function DScriptGetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): Integer; stdcall;
begin
  Result := StrToIntDef(DScriptGetGroupActionValueByName(grhandle, aaction, aname), 0);
end;

{ $006653EC }
function DScriptGetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): Boolean; stdcall;
begin
  Result := StrToBoolDef(DScriptGetGroupActionValueByName(grhandle, aaction, aname), False);
end;

{ $00665448 }
function DScriptGetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString): Single; stdcall;
begin
  Result := Sub_0089A5D4(DScriptGetGroupActionValueByName(grhandle, aaction, aname), 0);
end;

{ $006654B0 }
procedure DScriptSetGroupActionValueByName(grhandle: Integer;aaction: Integer;const aname: AnsiString;avalue: AnsiString); stdcall;
label Missing;
var
  Value0: TXGroup;
  Value1: TXStateMachineStack;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Value1 := Value0.Sub_007B519C(aaction);
 if (Value1 = nil) then goto Missing;
 Value1.Sub_00865458(aname, avalue);
 Missing:
 ;
end;

{ $00665514 }
procedure DScriptSetGroupActionIntValueByName(grhandle: Integer;aaction: Integer;const aname: AnsiString;avalue: Integer); stdcall;
var
  Text1: AnsiString;
begin
 Text1 := IntToStr(avalue);
 DScriptSetGroupActionValueByName(grhandle, aaction, aname, Text1);
 ;
end;

{ $0066556C }
procedure DScriptSetGroupActionBoolValueByName(grhandle: Integer;aaction: Integer;const aname: AnsiString;avalue: Boolean); stdcall;
var
  Text1: AnsiString;
begin
 Text1 := BoolToStr(avalue, False);
 DScriptSetGroupActionValueByName(grhandle, aaction, aname, Text1);
 ;
end;

{ $006655C4 }
procedure DScriptSetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: AnsiString; avalue : Single); stdcall;
begin
  DScriptSetGroupActionValueByName(grhandle, aaction, aname, Sub_0089A60C(avalue));
end;

{ $00665620 }
function DScriptGetGroupEndPointsCount(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
  Obj: TXGameObject;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    Result := 0;
    for I := 0 to Group.Sub_007B1F4C - 1 do
    begin
      Obj := Group.Sub_007B1D58(I);
      if not TXTrackPoint(Obj.FField0495).Sub_007D1CF8 and TXTrackPoint(Obj.FField0495).Sub_007D1824 then
        Inc(Result);
    end;
  end
  else
    Result := 0;
end;

{ $006656A0 }
procedure DScriptSetGroupAlignmentToFlagmanByHandle(grhandle: Integer;aenabled: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FEnabledAlignToFlagman := aenabled;
end;

{ $006656C4 }
function DScriptGetGroupAlignmentToFlagmanByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FEnabledAlignToFlagman else Result := False;
end;

{ $006656E8 }
procedure DScriptSetGroupCollectingIndexByHandle(grhandle: Integer;aindex: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007C02D8(aindex);
end;

{ $00665708 }
function DScriptGetGroupCollectingIndexByHandle(grhandle: Integer):Integer; stdcall;
label Missing,Branch1;
var
  Value0: TXGroup;
begin
 Value0 := Sub_00705944.Sub_007060D8(grhandle);
 if (Value0 = nil) then goto Missing;
 Result := Value0.FCollectingIndex;
 goto Branch1;
 Missing:
 Result := 1;
 Branch1:
 ;
end;

{ $00665730 }
function DScriptGetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Single): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Result := False;
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if (Group <> nil) and (Group.FUnitMinAlign <> nil) and (Group.FUnitMaxAlign <> nil) then
  begin
    amin := TXTrackPoint(Group.FUnitMinAlign.FField0495).FFieldF8;
    amax := TXTrackPoint(Group.FUnitMaxAlign.FField0495).FFieldF8;
    Result := True;
  end
  else
  begin
    amin := 0;
    amax := 0;
  end;
end;

{ $006657A0 }
procedure DScriptCalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Single); stdcall;
var
  Group: TXGroup;
  TP: TXTrackPoint;
  I: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
  begin
    for I := Group.Sub_007B1F4C - 1 downto 0 do
    begin
      TP := TXTrackPoint(Group.Sub_007B1D58(I).FField0495);
      if (Group.FUnitMinAlign = nil) or (TXTrackPoint(Group.FUnitMinAlign.FField0495).FFieldF8 > TP.FFieldF8) then
        Group.FUnitMinAlign := Group.Sub_007B1D58(I);
      if (Group.FUnitMaxAlign = nil) or (TXTrackPoint(Group.FUnitMaxAlign.FField0495).FFieldF8 < TP.FFieldF8) then
        Group.FUnitMaxAlign := Group.Sub_007B1D58(I);
    end;
    if Group.FUnitMinAlign = nil then amin := 0
    else amin := TXTrackPoint(Group.FUnitMinAlign.FField0495).FFieldF8;
    if Group.FUnitMaxAlign = nil then amax := 0
    else amax := TXTrackPoint(Group.FUnitMaxAlign.FField0495).FFieldF8;
  end
  else
  begin
    amin := 0;
    amax := 0;
  end;
end;

{ $006658A0 }
procedure DScriptGroupResetLastTimeFastCalcCentralPosition(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007BFF88;
end;

{ $006658C0 }
procedure DScriptGroupCalcCentralDirectionByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B3958;
end;

{ $006658E0 }
procedure DScriptGroupCalcCentralPositionAndDirection(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B3A80;
end;

{ $00665900 }
function DScriptGetGroupControlModeIntByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := TXPlayer(Obj.Sub_007B049C).FControlMode else Result := 0;
end;

{ $0066592C }
procedure DScriptDoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: AnsiString); stdcall;
var
  Group, Attack: TXGroup;
  Obj, Target: TXGameObject;
  I, Count, Idx: Integer;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  Attack := Sub_00705944.Sub_007060D8(grattackhandle);
  if (Group <> nil) and (Attack <> nil) then
  begin
    Count := Attack.Sub_007B1F4C;
    Idx := -1;
    for I := 0 to Group.Sub_007B1F4C - 1 do
    begin
      Obj := Group.Sub_007B1D58(I);
      Target := Attack.Sub_007B1D58(I mod Count);
      if Target <> nil then
      begin
        XDScriptMisc.G00904464 := Target;
        if SameText(ObjectStates(Obj).Sub_00863E74(Idx), state) then
          Obj.Sub_007CA4F8(Idx)
        else
        begin
          Idx := ObjectStates(Obj).Sub_00863C3C(state);
          Obj.Sub_007CA4F8(Idx);
        end;
      end;
    end;
  end;
end;

{ $00665A54 }
function DScriptGetGroupBVRayCastIntersectedByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FBVRayCastIntersected else Result := 0;
end;

{ $00665A78 }
function DScriptGetGroupDelayExecuteStateNameByHandle(grhandle: Integer): AnsiString; stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if (Group <> nil) and (Group.FDirectDelayExecuteState >= 0) then
    Result := Group.FStateMachine.Sub_00863E74(Group.FDirectDelayExecuteState)
  else
    Result := '';
end;

{ $00665ABC }
procedure DScriptGroupDelayExecuteStateByHandle(grhandle: Integer; const state: AnsiString; ftime: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := Sub_00705944.Sub_007060D8(grhandle);
  if Group <> nil then
    if Group.FDirectDelayExecuteTime < 0 then
      Group.Sub_007B2004(state, ftime)
    else if not SameText(Group.FStateMachine.Sub_00863E74(Group.FDirectDelayExecuteState), state) then
      Group.Sub_007B2004(state, ftime);
end;

{ $00665B58 }
procedure DScriptGroupCancelDelayExecuteStateByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.Sub_007B20D8;
end;

{ $00665B78 }
procedure DScriptGroupSetStaticGridByHandle(grhandle: Integer;staticgrid: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.FHasLocked := staticgrid;
end;

{ $00665B9C }
function DScriptGroupGetStaticGridByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FGameObjectsGrid.FHasLocked else Result := False;
end;

{ $00665BC0 }
procedure DScriptGroupWidthReflectByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.Sub_007C1EDC;
end;

{ $00665BE0 }
procedure DScriptGroupHeightReflectByHandle(grhandle: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.Sub_007C1F90;
end;

{ $00665C00 }
function DScriptGetGroupIDByHandle(grhandle: Integer):Integer; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.ID else Result := 0;
end;

{ $00665C20 }
procedure DScriptGroupGameObjectsGridInitialize(grhandle: Integer;rows: Integer;cols: Integer); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FGameObjectsGrid.Sub_007C1578(rows, cols);
end;

{ $00665C48 }
procedure DScriptSetGroupNoRebuildCmdsByHandle(grhandle: Integer;val: Boolean); stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Obj.FNoRebuildCmds := val;
end;

{ $00665C6C }
function DScriptGetGroupNoRebuildCmdsByHandle(grhandle: Integer):Boolean; stdcall;
var
  Obj: TXGroup;
begin
 Obj := Sub_00705944.Sub_007060D8(grhandle);
 if Obj <> nil then Result := Obj.FNoRebuildCmds else Result := False;
end;

function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.CreateFunction(' function GetGroupEnabledByHandle(grhandle: Integer): Boolean', @DScriptGetGroupEnabledByHandle);
  AUnit.CreateFunction('procedure SetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean)', @DScriptSetGroupEnabledByHandle);
  AUnit.CreateFunction(' function GetGroupCurrentStateByHandle(grhandle: Integer): String', @DScriptGetGroupCurrentStateByHandle);
  AUnit.CreateFunction('procedure GroupSwitchToByHandle(grhandle: Integer; const state: String)', @DScriptGroupSwitchToByHandle);
  AUnit.CreateFunction(' function CreateGroup(const playername: String; const groupname: String): Integer', @DScriptCreateGroup);
  AUnit.CreateFunction(' function CreateGroupByPlHandle(const playerhandle: Integer; const groupname: String): Integer', @DScriptCreateGroupByPlHandle);
  AUnit.CreateFunction('procedure GroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer)', @DScriptGroupAddGameObjectByHandle);
  AUnit.CreateFunction('procedure GroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer)', @DScriptGroupRemoveGameObjectByHandle);
  AUnit.CreateFunction('procedure GroupClearGameObjectsByHandle(grhandle: Integer)', @DScriptGroupClearGameObjectsByHandle);
  AUnit.CreateFunction(' function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer', @DScriptGetGroupCountGameObjectsByHandle);
  AUnit.CreateFunction(' function GetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex: Integer): Integer', @DScriptGetGroupGOHandleByGOIndexByHandle);
  AUnit.CreateFunction('procedure RemoveGroupByHandle(grhandle: Integer)', @DScriptRemoveGroupByHandle);
  AUnit.CreateFunction(' function CountGroup(const playername: String): Integer', @DScriptCountGroup);
  AUnit.CreateFunction(' function CountGroupByHandle(playerhandle: Integer): Integer', @DScriptCountGroupByHandle);
  AUnit.CreateFunction(' function GetGroupNameByIndex(const playername: String; groupindex: Integer): String', @DScriptGetGroupNameByIndex);
  AUnit.CreateFunction(' function GetGRHandleByIndex(const playername: String; groupindex: Integer): Integer', @DScriptGetGRHandleByIndex);
  AUnit.CreateFunction(' function GetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex: Integer): Integer', @DScriptGetGRHandleByPlayerHandleByIndex);
  AUnit.CreateFunction('procedure GroupSetMovementModeByHandle(grhandle: Integer; const movementmode: String)', @DScriptGroupSetMovementModeByHandle);
  AUnit.CreateFunction(' function GroupGetMinXByHandle(grhandle: Integer): Float', @DScriptGroupGetMinXByHandle);
  AUnit.CreateFunction(' function GroupGetMinYByHandle(grhandle: Integer): Float', @DScriptGroupGetMinYByHandle);
  AUnit.CreateFunction(' function GroupGetOffsetXByHandle(grhandle: Integer): Float', @DScriptGroupGetOffsetXByHandle);
  AUnit.CreateFunction(' function GroupGetOffsetYByHandle(grhandle: Integer): Float', @DScriptGroupGetOffsetYByHandle);
  AUnit.CreateFunction(' function GroupGetMovementModeByHandle(grhandle: Integer): String', @DScriptGroupGetMovementModeByHandle);
  AUnit.CreateFunction(' function GetGroupCurrentPlayerName(): String', @DScriptGetGroupCurrentPlayerName);
  AUnit.CreateFunction(' function GetGroupCurrentGroupName(): String', @DScriptGetGroupCurrentGroupName);
  AUnit.CreateFunction(' function GetGroupCurrentGRHandle(): Integer', @DScriptGetGroupCurrentGRHandle);
  AUnit.CreateFunction(' function GetGroupStateTargetPositionXByHandle(grhandle: Integer): Float', @DScriptGetGroupStateTargetPositionXByHandle);
  AUnit.CreateFunction(' function GetGroupStateTargetPositionYByHandle(grhandle: Integer): Float', @DScriptGetGroupStateTargetPositionYByHandle);
  AUnit.CreateFunction(' function GetGroupStateTargetPositionZByHandle(grhandle: Integer): Float', @DScriptGetGroupStateTargetPositionZByHandle);
  AUnit.CreateFunction('procedure SetGroupValueByHandle(grhandle: Integer; const key: String; const value: String)', @DScriptSetGroupValueByHandle);
  AUnit.CreateFunction(' function GetGroupValueByHandle(grhandle: Integer; const key: String): String', @DScriptGetGroupValueByHandle);
  AUnit.CreateFunction(' function GetGroupGameObjectExistsByHandle(grhandle: Integer; const basename: String): Boolean', @DScriptGetGroupGameObjectExistsByHandle);
  AUnit.CreateFunction(' function GetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer): Integer', @DScriptGetGroupNearestGameObjectByHandle);
  AUnit.CreateFunction('procedure GroupExecuteStateByHandle(grhandle: Integer; const state: String)', @DScriptGroupExecuteStateByHandle);
  AUnit.CreateFunction('procedure GroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean)', @DScriptGroupSetDesignTimeByHandle);
  AUnit.CreateFunction(' function GroupGetDesignTimeByHandle(grhandle: Integer): Boolean', @DScriptGroupGetDesignTimeByHandle);
  AUnit.CreateFunction('procedure GroupSetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptGroupSetPositionByHandle);
  AUnit.CreateFunction('procedure GroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptGroupSetPositionTrackNodesByHandle);
  AUnit.CreateFunction('procedure GroupSetDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptGroupSetDirectionByHandle);
  AUnit.CreateFunction('procedure GroupSetDirectPosAndDirByHandle(grhandle: Integer; x, y, z, dirx, diry, dirz: Float)', @DScriptGroupSetDirectPosAndDirByHandle);
  AUnit.CreateFunction('procedure GroupSetObjectsDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptGroupSetObjectsDirectionByHandle);
  AUnit.CreateFunction('procedure GroupSetMinXByHandle(grhandle: Integer; minx: Float)', @DScriptGroupSetMinXByHandle);
  AUnit.CreateFunction('procedure GroupSetMinYByHandle(grhandle: Integer; miny: Float)', @DScriptGroupSetMinYByHandle);
  AUnit.CreateFunction(' function GroupGetCentralPositionXByHandle(grhandle: Integer): Float', @DScriptGroupGetCentralPositionXByHandle);
  AUnit.CreateFunction(' function GroupGetCentralPositionYByHandle(grhandle: Integer): Float', @DScriptGroupGetCentralPositionYByHandle);
  AUnit.CreateFunction(' function GroupGetCentralPositionZByHandle(grhandle: Integer): Float', @DScriptGroupGetCentralPositionZByHandle);
  AUnit.CreateFunction('procedure GroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean)', @DScriptGroupSetRandomOffsetByHandle);
  AUnit.CreateFunction(' function GroupGetRandomOffsetByHandle(grhandle: Integer): Boolean', @DScriptGroupGetRandomOffsetByHandle);
  AUnit.CreateFunction('procedure GroupGameObjectsGridSetColumnsByHandle(grhandle: Integer; columns: Integer)', @DScriptGroupGameObjectsGridSetColumnsByHandle);
  AUnit.CreateFunction(' function GroupGameObjectsGridGetColumnsByHandle(grhandle: Integer): Integer', @DScriptGroupGameObjectsGridGetColumnsByHandle);
  AUnit.CreateFunction(' function GroupGameObjectsGridGetRowsByHandle(grhandle: Integer): Integer', @DScriptGroupGameObjectsGridGetRowsByHandle);
  AUnit.CreateFunction('procedure GroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer; const gridformat: String)', @DScriptGroupGameObjectsGridSetGridFormatByHandle);
  AUnit.CreateFunction(' function GroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): String', @DScriptGroupGameObjectsGridGetGridFormatByHandle);
  AUnit.CreateFunction('procedure GroupApplyByHandle(grhandle: Integer)', @DScriptGroupApplyByHandle);
  AUnit.CreateFunction('procedure GroupGameObjectsGridRebuildByHandle(grhandle: Integer)', @DScriptGroupGameObjectsGridRebuildByHandle);
  AUnit.CreateFunction('procedure GroupGameObjectsGridRebuildExtByHandle(grhandle: Integer; x, y, dirx, diry: Float)', @DScriptGroupGameObjectsGridRebuildExtByHandle);
  AUnit.CreateFunction('procedure GroupGameObjectsGridRebuildExtDefaultByHandle(grhandle: Integer)', @DScriptGroupGameObjectsGridRebuildExtDefaultByHandle);
  AUnit.CreateFunction('procedure GroupSetOffsetXByHandle(grhandle: Integer; offsetx: Float)', @DScriptGroupSetOffsetXByHandle);
  AUnit.CreateFunction('procedure GroupSetOffsetyByHandle(grhandle: Integer; offsety: Float)', @DScriptGroupSetOffsetyByHandle);
  AUnit.CreateFunction('procedure GroupSetAngleByHandle(grhandle: Integer; angle: Float)', @DScriptGroupSetAngleByHandle);
  AUnit.CreateFunction(' function GroupGetAngleByHandle(grhandle: Integer): Float', @DScriptGroupGetAngleByHandle);
  AUnit.CreateFunction('procedure GroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean)', @DScriptGroupSetNearestPointByHandle);
  AUnit.CreateFunction(' function GroupGetNearestPointByHandle(grhandle: Integer): Boolean', @DScriptGroupGetNearestPointByHandle);
  AUnit.CreateFunction(' function GroupGetDirectionXByHandle(grhandle: Integer): Float', @DScriptGroupGetDirectionXByHandle);
  AUnit.CreateFunction(' function GroupGetDirectionYByHandle(grhandle: Integer): Float', @DScriptGroupGetDirectionYByHandle);
  AUnit.CreateFunction(' function GroupGetDirectionZByHandle(grhandle: Integer): Float', @DScriptGroupGetDirectionZByHandle);
  AUnit.CreateFunction(' function GroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean', @DScriptGroupGetPermitWidthReflectionByHandle);
  AUnit.CreateFunction(' function GroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean', @DScriptGroupGetPermitHeightReflectionByHandle);
  AUnit.CreateFunction('procedure GroupSetPermitWidthReflectionByHandle(grhandle: Integer; permitwidthreflection: Boolean)', @DScriptGroupSetPermitWidthReflectionByHandle);
  AUnit.CreateFunction('procedure GroupSetPermitHeightReflectionByHandle(grhandle: Integer; permitheightreflection: Boolean)', @DScriptGroupSetPermitHeightReflectionByHandle);
  AUnit.CreateFunction(' function GroupGetFindPathByHandle(grhandle: Integer): Boolean', @DScriptGroupGetFindPathByHandle);
  AUnit.CreateFunction(' function GroupGetDirectPathByHandle(grhandle: Integer): Boolean', @DScriptGroupGetDirectPathByHandle);
  AUnit.CreateFunction(' function GroupGetDirectPathColPointCancel(grhandle: Integer): Boolean', @DScriptGroupGetDirectPathColPointCancel);
  AUnit.CreateFunction('procedure GroupSetDirectPathColPointCancel(grhandle: Integer; directpathcolpointcancel: Boolean)', @DScriptGroupSetDirectPathColPointCancel);
  AUnit.CreateFunction(' function GroupGetTopLeftCoordXByHandle(grhandle: Integer): Float', @DScriptGroupGetTopLeftCoordXByHandle);
  AUnit.CreateFunction(' function GroupGetTopLeftCoordYByHandle(grhandle: Integer): Float', @DScriptGroupGetTopLeftCoordYByHandle);
  AUnit.CreateFunction(' function GroupGetTopLeftCoordZByHandle(grhandle: Integer): Float', @DScriptGroupGetTopLeftCoordZByHandle);
  AUnit.CreateFunction(' function GroupGetTopRightCoordXByHandle(grhandle: Integer): Float', @DScriptGroupGetTopRightCoordXByHandle);
  AUnit.CreateFunction(' function GroupGetTopRightCoordYByHandle(grhandle: Integer): Float', @DScriptGroupGetTopRightCoordYByHandle);
  AUnit.CreateFunction(' function GroupGetTopRightCoordZByHandle(grhandle: Integer): Float', @DScriptGroupGetTopRightCoordZByHandle);
  AUnit.CreateFunction(' function GroupGetBottomLeftCoordXByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomLeftCoordXByHandle);
  AUnit.CreateFunction(' function GroupGetBottomLeftCoordYByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomLeftCoordYByHandle);
  AUnit.CreateFunction(' function GroupGetBottomLeftCoordZByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomLeftCoordZByHandle);
  AUnit.CreateFunction(' function GroupGetBottomRightCoordXByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomRightCoordXByHandle);
  AUnit.CreateFunction(' function GroupGetBottomRightCoordYByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomRightCoordYByHandle);
  AUnit.CreateFunction(' function GroupGetBottomRightCoordZByHandle(grhandle: Integer): Float', @DScriptGroupGetBottomRightCoordZByHandle);
  AUnit.CreateFunction(' function GroupGetRadiusByHandle(grhandle: Integer): Float', @DScriptGroupGetRadiusByHandle);
  AUnit.CreateFunction(' function GroupGetPositionXByHandle(grhandle: Integer): Float', @DScriptGroupGetPositionXByHandle);
  AUnit.CreateFunction(' function GroupGetPositionYByHandle(grhandle: Integer): Float', @DScriptGroupGetPositionYByHandle);
  AUnit.CreateFunction(' function GroupGetPositionZByHandle(grhandle: Integer): Float', @DScriptGroupGetPositionZByHandle);
  AUnit.CreateFunction('procedure GroupCalcCentralPositionByHandle(grhandle: Integer)', @DScriptGroupCalcCentralPositionByHandle);
  AUnit.CreateFunction('procedure GroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer; needdefragmentation: Boolean)', @DScriptGroupGameObjectsGridSetNeedDefragmantationByHandle);
  AUnit.CreateFunction(' function GroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer): Boolean', @DScriptGroupGameObjectsGridGetNeedDefragmantationByHandle);
  AUnit.CreateFunction(' function GroupGetAbsoluteHeightByHandle(grhandle: Integer): Float', @DScriptGroupGetAbsoluteHeightByHandle);
  AUnit.CreateFunction(' function GroupGetAbsoluteWidthByHandle(grhandle: Integer): Float', @DScriptGroupGetAbsoluteWidthByHandle);
  AUnit.CreateFunction(' function GroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Float', @DScriptGroupGetDistanceByHandle);
  AUnit.CreateFunction('procedure GroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer)', @DScriptGroupTurnToGroupByHandle);
  AUnit.CreateFunction('procedure GroupSetPickedByHandle(grhandle: Integer; picked: Boolean)', @DScriptGroupSetPickedByHandle);
  AUnit.CreateFunction(' function GroupGetPickedByHandle(grhandle: Integer): Boolean', @DScriptGroupGetPickedByHandle);
  AUnit.CreateFunction(' function GetGroupGameObjectsGridIsGameObjectInRowByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean', @DScriptGetGroupGameObjectsGridIsGameObjectInRowByHandle);
  AUnit.CreateFunction(' function GetGroupGameObjectsGridIsGameObjectInColByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean', @DScriptGetGroupGameObjectsGridIsGameObjectInColByHandle);
  AUnit.CreateFunction(' function GetGroupGameObjectHandleByGridColRow(grhandle: Integer; col: Integer; row: Integer): Integer', @DScriptGetGroupGameObjectHandleByGridColRow);
  AUnit.CreateFunction(' function GetGroupGameObjectHandleByGridColRowNearest(grhandle: Integer; col: Integer; row: Integer; colnearest: Boolean; rownearest: Boolean): Integer', @DScriptGetGroupGameObjectHandleByGridColRowNearest);
  AUnit.CreateFunction('procedure GroupApplyExtByHandle(grhandle: Integer)', @DScriptGroupApplyExtByHandle);
  AUnit.CreateFunction(' function GroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer): Boolean', @DScriptGroupGameObjectsGridGetIsDefragmentationNeededByHandle);
  AUnit.CreateFunction(' function GroupGetCenterFirstRowXByHandle(grhandle: Integer): Float', @DScriptGroupGetCenterFirstRowXByHandle);
  AUnit.CreateFunction(' function GroupGetCenterFirstRowZByHandle(grhandle: Integer): Float', @DScriptGroupGetCenterFirstRowZByHandle);
  AUnit.CreateFunction(' function GroupGetCenterLastRowXByHandle(grhandle: Integer): Float', @DScriptGroupGetCenterLastRowXByHandle);
  AUnit.CreateFunction(' function GroupGetCenterLastRowZByHandle(grhandle: Integer): Float', @DScriptGroupGetCenterLastRowZByHandle);
  AUnit.CreateFunction('procedure GroupFastCalcCentralPositionByHandle(grhandle: Integer)', @DScriptGroupFastCalcCentralPositionByHandle);
  AUnit.CreateFunction(' function GroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean', @DScriptGroupGetIsEnemyByHandle);
  AUnit.CreateFunction(' function GetGroupIntValueByHandle(grhandle: Integer; const key: String): Integer', @DScriptGetGroupIntValueByHandle);
  AUnit.CreateFunction('procedure SetGroupIntValueByHandle(grhandle: Integer; const key: String; value: Integer)', @DScriptSetGroupIntValueByHandle);
  AUnit.CreateFunction('procedure SetGroupStateTargetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)', @DScriptSetGroupStateTargetPositionByHandle);
  AUnit.CreateFunction(' function GetGroupFloatValueByHandle(grhandle: Integer; const key: String): Float', @DScriptGetGroupFloatValueByHandle);
  AUnit.CreateFunction('procedure SetGroupFloatValueByHandle(grhandle: Integer; const key: String; value: Float)', @DScriptSetGroupFloatValueByHandle);
  AUnit.CreateFunction(' function GetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer', @DScriptGetGroupCountNearestObjectsByHandle);
  AUnit.CreateFunction('procedure GroupClearNearestObjectsByHandle(grhandle: Integer)', @DScriptGroupClearNearestObjectsByHandle);
  AUnit.CreateFunction('procedure GroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float)', @DScriptGroupGetNearestObjectsInAreaByHandle);
  AUnit.CreateFunction(' function GetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupNearestObjectsByHandle);
  AUnit.CreateFunction('procedure GroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Float)', @DScriptGroupSetDirectionViaAngleByHandle);
  AUnit.CreateFunction(' function GetAngleViaDirectionByHandle(grhandle: Integer): Float', @DScriptGetAngleViaDirectionByHandle);
  AUnit.CreateFunction(' function GetInvertAngleViaDirectionByHandle(grhandle: Integer): Float', @DScriptGetInvertAngleViaDirectionByHandle);
  AUnit.CreateFunction(' function GroupGameObjectsGridGetCountNullCellsHandle(grhandle: Integer): Integer', @DScriptGroupGameObjectsGridGetCountNullCellsHandle);
  AUnit.CreateFunction(' function GroupGameObjectsGridGetGameObjectHandlePosition(gohandle: Integer; var col: Integer; var row: Integer): Boolean', @DScriptGroupGameObjectsGridGetGameObjectHandlePosition);
  AUnit.CreateFunction('procedure GroupGameObjectsGridSetGameObjectHandlePosition(gohandle: Integer; const col: Integer; const row: Integer)', @DScriptGroupGameObjectsGridSetGameObjectHandlePosition);
  AUnit.CreateFunction('procedure GroupGameObjectsGridDefragmantationByHandle(grhandle: Integer)', @DScriptGroupGameObjectsGridDefragmantationByHandle);
  AUnit.CreateFunction(' function GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer): Boolean', @DScriptGroupGameObjectsGridGetIsDefragmentationNeededHByHandle);
  AUnit.CreateFunction('procedure GroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer)', @DScriptGroupGameObjectsGridDefragmantationHByHandle);
  AUnit.CreateFunction('procedure SetGroupMakeCollectingPointsByHandle(grhandle: integer; makecollectingpoints: boolean)', @DScriptSetGroupMakeCollectingPointsByHandle);
  AUnit.CreateFunction(' function GetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean', @DScriptGetGroupMakeCollectingPointsByHandle);
  AUnit.CreateFunction('procedure SetGroupCollectingPointsMinAngleByHandle(grhandle: integer; aminangle: Float)', @DScriptSetGroupCollectingPointsMinAngleByHandle);
  AUnit.CreateFunction(' function GetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Float', @DScriptGetGroupCollectingPointsMinAngleByHandle);
  AUnit.CreateFunction('procedure SetGroupSmoothPointsStartByHandle(grhandle: integer; smoothpointsstart: boolean)', @DScriptSetGroupSmoothPointsStartByHandle);
  AUnit.CreateFunction(' function GetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean', @DScriptGetGroupSmoothPointsStartByHandle);
  AUnit.CreateFunction('procedure SetGroupSmoothPointsEndByHandle(grhandle: integer; smoothpointsend: boolean)', @DScriptSetGroupSmoothPointsEndByHandle);
  AUnit.CreateFunction(' function GetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean', @DScriptGetGroupSmoothPointsEndByHandle);
  AUnit.CreateFunction('procedure SetGroupUseArrowAngleByHandle(grhandle: integer; usearrowangle: boolean)', @DScriptSetGroupUseArrowAngleByHandle);
  AUnit.CreateFunction(' function GetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean', @DScriptGetGroupUseArrowAngleByHandle);
  AUnit.CreateFunction('procedure SetGroupStretchFactorByHandle(grhandle: integer; stretchfactor: Float)', @DScriptSetGroupStretchFactorByHandle);
  AUnit.CreateFunction(' function GetGroupStretchFactorByHandle(grhandle: Integer): Float', @DScriptGetGroupStretchFactorByHandle);
  AUnit.CreateFunction('procedure SetGroupCollisionPriorityByHandle(grhandle: integer; collisionpriority: Integer)', @DScriptSetGroupCollisionPriorityByHandle);
  AUnit.CreateFunction(' function GetGroupCollisionPriorityByHandle(grhandle: Integer): Integer', @DScriptGetGroupCollisionPriorityByHandle);
  AUnit.CreateFunction('procedure SetGroupTestPriorityOptionByHandle(grhandle: integer; tpo: String)', @DScriptSetGroupTestPriorityOptionByHandle);
  AUnit.CreateFunction(' function GetGroupTestPriorityOptionByHandle(grhandle: Integer): String', @DScriptGetGroupTestPriorityOptionByHandle);
  AUnit.CreateFunction(' function GetGroupUncollidedPositionByHandle(grhandle: Integer; x: Float; y: Float; rad: Integer; var resx: Float; var resy: Float): Boolean', @DScriptGetGroupUncollidedPositionByHandle);
  AUnit.CreateFunction(' function GetGroupSTOHandleByHandle(grhandle: Integer): Integer', @DScriptGetGroupSTOHandleByHandle);
  AUnit.CreateFunction('procedure SetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer)', @DScriptSetGroupSTOHandleByHandle);
  AUnit.CreateFunction(' function GetGroupSTOTypeByHandle(grhandle: Integer): Integer', @DScriptGetGroupSTOTypeByHandle);
  AUnit.CreateFunction(' function GetGroupSTArrowAngleByHandle(grhandle: Integer): Float', @DScriptGetGroupSTArrowAngleByHandle);
  AUnit.CreateFunction('procedure SetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Float)', @DScriptSetGroupSTArrowAngleByHandle);
  AUnit.CreateFunction(' function GetGroupStateCollectingCounterByHandle(grhandle: integer): Integer', @DScriptGetGroupStateCollectingCounterByHandle);
  AUnit.CreateFunction('procedure SetGroupPriorityByHandle(priority: Integer; grhandle: Integer)', @DScriptSetGroupPriorityByHandle);
  AUnit.CreateFunction(' function GetGroupPriorityByHandle(grhandle: Integer): Integer', @DScriptGetGroupPriorityByHandle);
  AUnit.CreateFunction('procedure SetGroupCircularByHandle(grhandle: integer; circular: Boolean)', @DScriptSetGroupCircularByHandle);
  AUnit.CreateFunction(' function GetGroupCircularByHandle(grhandle: integer): Boolean', @DScriptGetGroupCircularByHandle);
  AUnit.CreateFunction(' function GetGroupCircularBuildedByHandle(grhandle: integer): Boolean', @DScriptGetGroupCircularBuildedByHandle);
  AUnit.CreateFunction(' function GetGroupBaseReflectedByHandle(grhandle: integer): Boolean', @DScriptGetGroupBaseReflectedByHandle);
  AUnit.CreateFunction(' function GetGroupFinalReflectedByHandle(grhandle: integer): Boolean', @DScriptGetGroupFinalReflectedByHandle);
  AUnit.CreateFunction(' function GetGroupTagByHandle(grhandle: Integer): Integer', @DScriptGetGroupTagByHandle);
  AUnit.CreateFunction('procedure SetGroupTagByHandle(grhandle: Integer; tag: Integer)', @DScriptSetGroupTagByHandle);
  AUnit.CreateFunction(' function GetGroupRelativeQuarterExtByHandle(grhandle1: integer; grhandle2: integer; fov: Float): integer', @DScriptGetGroupRelativeQuarterExtByHandle);
  AUnit.CreateFunction(' function GetGroupRelativeQuarterPointExtByHandle(grhandle: integer; x: Float; y: Float; fov: Float): integer', @DScriptGetGroupRelativeQuarterPointExtByHandle);
  AUnit.CreateFunction(' function GetGroupPlayerHandleByHandle(grhandle: integer): integer', @DScriptGetGroupPlayerHandleByHandle);
  AUnit.CreateFunction(' function GetGroupBoolValueByHandle(grhandle: Integer; const key: String): Boolean', @DScriptGetGroupBoolValueByHandle);
  AUnit.CreateFunction('procedure SetGroupBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean)', @DScriptSetGroupBoolValueByHandle);
  AUnit.CreateFunction('procedure SetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value: String)', @DScriptSetGroupValueIndByHandle);
  AUnit.CreateFunction(' function GetGroupValueIndByHandle(grhandle: Integer; index: Integer): String', @DScriptGetGroupValueIndByHandle);
  AUnit.CreateFunction(' function GetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupIntValueIndByHandle);
  AUnit.CreateFunction('procedure SetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer)', @DScriptSetGroupIntValueIndByHandle);
  AUnit.CreateFunction(' function GetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Float', @DScriptGetGroupFloatValueIndByHandle);
  AUnit.CreateFunction('procedure SetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float)', @DScriptSetGroupFloatValueIndByHandle);
  AUnit.CreateFunction(' function GetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean', @DScriptGetGroupBoolValueIndByHandle);
  AUnit.CreateFunction('procedure SetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean)', @DScriptSetGroupBoolValueIndByHandle);
  AUnit.CreateFunction(' function GetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): String', @DScriptGetGroupKeyNameIndByHandle);
  AUnit.CreateFunction('procedure SetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name: String)', @DScriptSetGroupKeyNameIndByHandle);
  AUnit.CreateFunction('procedure SetGroupCollidedStateNameByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupCollidedStateNameByHandle);
  AUnit.CreateFunction('procedure SetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupUncollidedStateNameByHandle);
  AUnit.CreateFunction('procedure SetGroupCollisionStateNamesByHandle(grhandle: Integer; const collidedstatename: String; const uncollidedstatename: String)', @DScriptSetGroupCollisionStateNamesByHandle);
  AUnit.CreateFunction(' function GetGroupVarsCountByHandle(grhandle: Integer): Integer', @DScriptGetGroupVarsCountByHandle);
  AUnit.CreateFunction('procedure SetGroupVarsCountByHandle(grhandle: Integer; count: Integer)', @DScriptSetGroupVarsCountByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsCurrentPointByHandle(grhandle: Integer; index: Integer)', @DScriptSetGroupGameObjectsCurrentPointByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsExecuteStateByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupGameObjectsExecuteStateByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsExecuteStateByCollideTagByHandle(grhandle: Integer; atag: Integer; const statename: String)', @DScriptSetGroupGameObjectsExecuteStateByCollideTagByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsDelayExecuteStateByHandle(grhandle: Integer; const statename: String; aoffset, anoise, ainc: Float)', @DScriptSetGroupGameObjectsDelayExecuteStateByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsTrackPointClearByHandle(grhandle: Integer)', @DScriptSetGroupGameObjectsTrackPointClearByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsSwitchToStateByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupGameObjectsSwitchToStateByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsIntValueByHandle(grhandle: Integer; const key: String; value: Integer)', @DScriptSetGroupGameObjectsIntValueByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsFloatValueByHandle(grhandle: Integer; const key: String; value: Float)', @DScriptSetGroupGameObjectsFloatValueByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean)', @DScriptSetGroupGameObjectsBoolValueByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsValueByHandle(grhandle: Integer; const key: String; const value: String)', @DScriptSetGroupGameObjectsValueByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer)', @DScriptSetGroupGameObjectsIntValueIndByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float)', @DScriptSetGroupGameObjectsFloatValueIndByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsValueIndByHandle(grhandle: Integer; index: Integer; const value: String)', @DScriptSetGroupGameObjectsValueIndByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean)', @DScriptSetGroupGameObjectsBoolValueIndByHandle);
  AUnit.CreateFunction('procedure SetGroupGameObjectsExecuteStateResetTrackPointByHandle(grhandle: Integer; const statename: String)', @DScriptSetGroupGameObjectsExecuteStateResetTrackPointByHandle);
  AUnit.CreateFunction(' function GetGroupNameByHandle(grhandle: Integer): String', @DScriptGetGroupNameByHandle);
  AUnit.CreateFunction(' function GetGroupStringTagByHandle(grhandle: Integer): String', @DScriptGetGroupStringTagByHandle);
  AUnit.CreateFunction('procedure SetGroupStringTagByHandle(grhandle: Integer; const tag: String)', @DScriptSetGroupStringTagByHandle);
  AUnit.CreateFunction('procedure SetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer)', @DScriptSetMinMaxGridCols);
  AUnit.CreateFunction('procedure GetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol: Integer)', @DScriptGetMinMaxGridCols);
  AUnit.CreateFunction('procedure SetGroupNameByHandle(grhandle: Integer; const name: String)', @DScriptSetGroupNameByHandle);
  AUnit.CreateFunction(' function GetGroupIndexByHandle(grhandle: Integer): Integer', @DScriptGetGroupIndexByHandle);
  AUnit.CreateFunction(' function GetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer', @DScriptGetGroupEnemyGRHandleInAreaByHandle);
  AUnit.CreateFunction(' function GetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer', @DScriptGetGroupFriendGRHandleInAreaByHandle);
  AUnit.CreateFunction('procedure SetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection: Boolean)', @DScriptSetGroupCollisionDetectionByHandle);
  AUnit.CreateFunction(' function GroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Float', @DScriptGroupGetAngleViaCentralDirectionByHandle);
  AUnit.CreateFunction(' function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Float', @DScriptGroupGetInvertAngleViaCentralDirectionByHandle);
  AUnit.CreateFunction(' function GroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Float', @DScriptGroupGetAngleToGroup);
  AUnit.CreateFunction('procedure GroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)', @DScriptGroupInvertTurnPositionToGroupByHandle);
  AUnit.CreateFunction('procedure GroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)', @DScriptGroupTurnPositionToGroupByHandle);
  AUnit.CreateFunction('procedure GroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Float)', @DScriptGroupCalcEnemyGroupDataByHandle);
  AUnit.CreateFunction(' function GetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupCountOfEnemyGroupByHandle);
  AUnit.CreateFunction(' function GetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupEnemyGroupDataHandleByHandle);
  AUnit.CreateFunction(' function GetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Float', @DScriptGetGroupEnemyGroupDataDistByHandle);
  AUnit.CreateFunction(' function GetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupEnemyGroupDataMyRQByHandle);
  AUnit.CreateFunction(' function GetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupEnemyGroupDataHisRQByHandle);
  AUnit.CreateFunction('procedure GroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Float)', @DScriptGroupCalcFriendGroupDataByHandle);
  AUnit.CreateFunction(' function GetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupCountOfFriendGroupByHandle);
  AUnit.CreateFunction(' function GetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupFriendGroupDataHandleByHandle);
  AUnit.CreateFunction(' function GetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer): Float', @DScriptGetGroupFriendGroupDataDistByHandle);
  AUnit.CreateFunction(' function GetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupFriendGroupDataMyRQByHandle);
  AUnit.CreateFunction(' function GetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer', @DScriptGetGroupFriendGroupDataHisRQByHandle);
  AUnit.CreateFunction('procedure SetGroupVisibleByHandle(grhandle: Integer; visible: Boolean)', @DScriptSetGroupVisibleByHandle);
  AUnit.CreateFunction(' function GetGroupVisibleByHandle(grhandle: Integer): Boolean', @DScriptGetGroupVisibleByHandle);
  AUnit.CreateFunction(' function GetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean', @DScriptGetGroupDirectPathToGroup);
  AUnit.CreateFunction(' function GetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer): Float', @DScriptGetGroupFastDistanceToGroupByHandle);
  AUnit.CreateFunction(' function GetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer', @DScriptGetGroupFriendGroupBetweenGroupByHandle);
  AUnit.CreateFunction(' function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer', @DScriptGetGroupFriendGroupBetweenGroupLineByHandle);
  AUnit.CreateFunction(' function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; aFOV: Float): Integer', @DScriptGetGroupFriendGroupBetweenGroupInMyFOVByHandle);
  AUnit.CreateFunction(' function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupMinDistIndexToEnemyGroupByHandle);
  AUnit.CreateFunction(' function GetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer', @DScriptGetEnemyGroupBetweenGroupByHandle);
  AUnit.CreateFunction(' function GetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer', @DScriptGetEnemyGroupBetweenGroupLineByHandle);
  AUnit.CreateFunction(' function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; afov: Float): Integer', @DScriptGetEnemyGroupBetweenGroupInMyFOVByHandle);
  AUnit.CreateFunction(' function GetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz: Float): Integer', @DScriptGetGroupBetweenCoordsHandle);
  AUnit.CreateFunction(' function GetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Float', @DScriptGetGroupMinDistToEnemyGroupByHandle);
  AUnit.CreateFunction(' function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupMinDistHandleToEnemyGroupByHandle);
  AUnit.CreateFunction(' function GetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupMinDistIndexToFriendGroupByHandle);
  AUnit.CreateFunction(' function GetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Float', @DScriptGetGroupMinDistToFriendGroupByHandle);
  AUnit.CreateFunction(' function GetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer', @DScriptGetGroupMinDistHandleToFriendGroupByHandle);
  AUnit.CreateFunction(' function GetGroupGridChangedByHandle(grhandle: Integer): Boolean', @DScriptGetGroupGridChangedByHandle);
  AUnit.CreateFunction('procedure GroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Float; var z: Float)', @DScriptGroupGetCenterFirstRowByHandle);
  AUnit.CreateFunction('procedure GroupGetCenterLastRowByHandle(grhandle: Integer; var x: Float; var z: Float)', @DScriptGroupGetCenterLastRowByHandle);
  AUnit.CreateFunction('procedure GroupGetCenterFirstColByHandle(grhandle: Integer; var x: Float; var z: Float)', @DScriptGroupGetCenterFirstColByHandle);
  AUnit.CreateFunction('procedure GroupGetCenterLastColByHandle(grhandle: Integer; var x: Float; var z: Float)', @DScriptGroupGetCenterLastColByHandle);
  AUnit.CreateFunction(' function GetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer): Boolean', @DScriptGetGroupInFrontOfGroupByHandle);
  AUnit.CreateFunction(' function GetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer', @DScriptGetGroupFriendCountInQuarterByHandle);
  AUnit.CreateFunction(' function GetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer', @DScriptGetGroupEnemyCountInQuarterByHandle);
  AUnit.CreateFunction(' function GetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer', @DScriptGetGroupNearestFriendIndexInQuarterByHandle);
  AUnit.CreateFunction(' function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer', @DScriptGetGroupNearestEnemyIndexInQuarterByHandle);
  AUnit.CreateFunction(' function GetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Float): Integer', @DScriptGetGroupNearestFriendIndexInDistByHandle);
  AUnit.CreateFunction(' function GetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Float): Integer', @DScriptGetGroupNearestEnemyIndexInDistByHandle);
  AUnit.CreateFunction(' function GetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Float): Boolean', @DScriptGetGroupExistFriendInDistByHandle);
  AUnit.CreateFunction(' function GetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Float): Boolean', @DScriptGetGroupExistEnemyInDistByHandle);
  AUnit.CreateFunction(' function GetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean', @DScriptGetGroupExistFriendInQuarterByHandle);
  AUnit.CreateFunction(' function GetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean', @DScriptGetGroupExistEnemyInQuarterByHandle);
  AUnit.CreateFunction(' function GetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Float): Integer', @DScriptGetGroupNearestEnemyIndexInFrontByHandle);
  AUnit.CreateFunction('procedure SetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean)', @DScriptSetGroupHDefragHoleMode);
  AUnit.CreateFunction('procedure SetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean)', @DScriptSetGroupVDefragHoleMode);
  AUnit.CreateFunction('procedure SetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean)', @DScriptSetGroupHDefragBalanceMode);
  AUnit.CreateFunction('procedure SetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean)', @DScriptSetGroupVDefragBalanceMode);
  AUnit.CreateFunction('procedure GetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean)', @DScriptGetGroupDefragHoleModes);
  AUnit.CreateFunction('procedure GetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v: Boolean)', @DScriptGetGroupDefragBalanceModes);
  AUnit.CreateFunction(' function GetGroupMaxHoleHorizontal(grhandle: Integer): Integer', @DScriptGetGroupMaxHoleHorizontal);
  AUnit.CreateFunction(' function GetGroupMaxHoleVertical(grhandle: Integer): Integer', @DScriptGetGroupMaxHoleVertical);
  AUnit.CreateFunction(' function GetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer', @DScriptGetGroupMaxUnbalanceHorizontal);
  AUnit.CreateFunction(' function GetGroupMaxUnbalanceVertical(grhandle: Integer): Integer', @DScriptGetGroupMaxUnbalanceVertical);
  AUnit.CreateFunction('procedure GetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer; maxevadedist: Float; var x: Float; var z: Float)', @DScriptGetGroupEvadeFromGroupByHandle);
  AUnit.CreateFunction(' function GetGroupAdditingModeByHandle(grhandle: Integer): Boolean', @DScriptGetGroupAdditingModeByHandle);
  AUnit.CreateFunction('procedure SetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean)', @DScriptSetGroupAdditingModeByHandle);
  AUnit.CreateFunction(' function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Float): Integer', @DScriptGetGroupNearestEnemyIndexInMyFrontByHandle);
  AUnit.CreateFunction('procedure GetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)', @DScriptGetGroupComeToGroupByHandle);
  AUnit.CreateFunction('procedure GetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)', @DScriptGetGroupComeToGroupNoTestByHandle);
  AUnit.CreateFunction(' function GetGroupCCDirToPosByHandle(grhandle: Integer): Boolean', @DScriptGetGroupCCDirToPosByHandle);
  AUnit.CreateFunction('procedure SetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean)', @DScriptSetGroupCCDirToPosByHandle);
  AUnit.CreateFunction(' function GetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer', @DScriptGetGroupMovementGameObjectsCountByHandle);
  AUnit.CreateFunction(' function GetGroupPositionChangedByHandle(grhandle: Integer): Boolean', @DScriptGetGroupPositionChangedByHandle);
  AUnit.CreateFunction('procedure GetGroupCenterDirectionByHandle(grhandle: Integer; var x: Float; var y: Float; var z: Float)', @DScriptGetGroupCenterDirectionByHandle);
  AUnit.CreateFunction('procedure SetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer)', @DScriptSetGroupTagControlByHandle);
  AUnit.CreateFunction(' function GetGroupTagControlByHandle(grhandle: Integer): Integer', @DScriptGetGroupTagControlByHandle);
  AUnit.CreateFunction(' function GetGroupArmyIndexByHandle(grhandle: Integer): Integer', @DScriptGetGroupArmyIndexByHandle);
  AUnit.CreateFunction('procedure SetGroupCancelCollectingByHandle(grhandle: Integer)', @DScriptSetGroupCancelCollectingByHandle);
  AUnit.CreateFunction('procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const state: String)', @DScriptSetGroupOnStateCollectingPointReachedByHandle);
  AUnit.CreateFunction('procedure SetGroupStretchBrushMatName(grhandle: Integer; const matname: String)', @DScriptSetGroupStretchBrushMatName);
  AUnit.CreateFunction(' function GetGroupStretchBrushMatName(grhandle: Integer): String', @DScriptGetGroupStretchBrushMatName);
  AUnit.CreateFunction(' function GetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer; offset: Float; priority: integer): Boolean', @DScriptGetGroupDirectVisibleGroupByHandle);
  AUnit.CreateFunction(' function GetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority: integer): Boolean', @DScriptGetGroupCheckLineToGroup);
  AUnit.CreateFunction('procedure SetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer)', @DScriptSetGroupFlagmanHandleByHandle);
  AUnit.CreateFunction(' function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer', @DScriptGetGroupFlagmanHandleByHandle);
  AUnit.CreateFunction('procedure GetGroupsListInArea(x: Float; y: Float; width: Float; height: Float)', @DScriptGetGroupsListInArea);
  AUnit.CreateFunction(' function GetGroupsListCount: Integer', @DScriptGetGroupsListCount);
  AUnit.CreateFunction(' function GetGroupsListGroupHandleByIndex(aindex: Integer): Integer', @DScriptGetGroupsListGroupHandleByIndex);
  AUnit.CreateFunction(' function GetGroupIntersectionKoefByHandle(grhandle: Integer): Float', @DScriptGetGroupIntersectionKoefByHandle);
  AUnit.CreateFunction('procedure SetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Float)', @DScriptSetGroupIntersectionKoefByHandle);
  AUnit.CreateFunction('procedure GroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: String)', @DScriptGroupExecuteStateForCirclesByHandle);
  AUnit.CreateFunction('procedure SetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean)', @DScriptSetGroupExtPointsBuild);
  AUnit.CreateFunction('procedure SetGroupExtPointsMinDist(grhandle: Integer; avalue: Float)', @DScriptSetGroupExtPointsMinDist);
  AUnit.CreateFunction('procedure SetGroupExtPointsMaxDist(grhandle: Integer; avalue: Float)', @DScriptSetGroupExtPointsMaxDist);
  AUnit.CreateFunction('procedure SetGroupExtPointsAngle(grhandle: Integer; avalue: Float)', @DScriptSetGroupExtPointsAngle);
  AUnit.CreateFunction('function GetGroupExtPointsBuild(grhandle: Integer): Boolean)', @DScriptGetGroupExtPointsBuild);
  AUnit.CreateFunction('function GetGroupExtPointsMinDist(grhandle: Integer): Float)', @DScriptGetGroupExtPointsMinDist);
  AUnit.CreateFunction('function GetGroupExtPointsMaxDist(grhandle: Integer): Float)', @DScriptGetGroupExtPointsMaxDist);
  AUnit.CreateFunction('function GetGroupExtPointsAngle(grhandle: Integer): Float)', @DScriptGetGroupExtPointsAngle);
  AUnit.CreateFunction(' function GetGroupStretchBrushTrackMode(grhandle: Integer): Boolean', @DScriptGetGroupStretchBrushTrackMode);
  AUnit.CreateFunction('procedure GroupAddTrackPosition(grhandle: Integer)', @DScriptGroupAddTrackPosition);
  AUnit.CreateFunction('procedure GroupClearTrackPosition(grhandle: Integer)', @DScriptGroupClearTrackPosition);
  AUnit.CreateFunction(' function GroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az: Float): Boolean', @DScriptGroupGetTrackPositionByIndex);
  AUnit.CreateFunction(' function GroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle: Float): Boolean', @DScriptGroupGetTrackAngleByIndex);
  AUnit.CreateFunction(' function GroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols: Integer): Boolean', @DScriptGroupGetTrackColsByIndex);
  AUnit.CreateFunction(' function GroupGetTrackPositionCount(grhandle: Integer): Integer', @DScriptGroupGetTrackPositionCount);
  AUnit.CreateFunction('procedure GroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer)', @DScriptGroupDeleteTrackByIndex);
  AUnit.CreateFunction(' function GetGroupIsTrackMode(grhandle: Integer): Boolean', @DScriptGetGroupIsTrackMode);
  AUnit.CreateFunction('procedure GetGroupTrackTargetProp(grhandle: Integer; var ax, az: Float; var aangle: Float; var acols: Integer)', @DScriptGetGroupTrackTargetProp);
  AUnit.CreateFunction('procedure GetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Float; var x,y,z: Float)', @DScriptGetGroupRetreatVector);
  AUnit.CreateFunction('procedure GroupRebuildCmds(grhandle: Integer)', @DScriptGroupRebuildCmds);
  AUnit.CreateFunction(' function GetGroupActionsCount(grhandle: Integer):Integer', @DScriptGetGroupActionsCount);
  AUnit.CreateFunction('procedure GroupActionRemoveByIndex(grhandle: Integer; aaction: Integer)', @DScriptGroupActionRemoveByIndex);
  AUnit.CreateFunction('procedure GroupActionsClear(grhandle: Integer)', @DScriptGroupActionsClear);
  AUnit.CreateFunction(' function GetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String):String', @DScriptGetGroupActionValueByName);
  AUnit.CreateFunction(' function GetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String):Integer', @DScriptGetGroupActionIntValueByName);
  AUnit.CreateFunction(' function GetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String):Boolean', @DScriptGetGroupActionBoolValueByName);
  AUnit.CreateFunction(' function GetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String):Float', @DScriptGetGroupActionFloatValueByName);
  AUnit.CreateFunction('procedure SetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :String)', @DScriptSetGroupActionValueByName);
  AUnit.CreateFunction('procedure SetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Integer)', @DScriptSetGroupActionIntValueByName);
  AUnit.CreateFunction('procedure SetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Boolean)', @DScriptSetGroupActionBoolValueByName);
  AUnit.CreateFunction('procedure SetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Float)', @DScriptSetGroupActionFloatValueByName);
  AUnit.CreateFunction(' function GetGroupEndPointsCount(grhandle: Integer): Integer', @DScriptGetGroupEndPointsCount);
  AUnit.CreateFunction('procedure SetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean)', @DScriptSetGroupAlignmentToFlagmanByHandle);
  AUnit.CreateFunction(' function GetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean', @DScriptGetGroupAlignmentToFlagmanByHandle);
  AUnit.CreateFunction(' function GetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float): Boolean', @DScriptGetGroupUnitsMinMaxDistanceByHandle);
  AUnit.CreateFunction('procedure CalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float)', @DScriptCalcGroupUnitsMinMaxDistanceByHandle);
  AUnit.CreateFunction('procedure SetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer)', @DScriptSetGroupCollectingIndexByHandle);
  AUnit.CreateFunction(' function GetGroupCollectingIndexByHandle(grhandle: Integer): Integer', @DScriptGetGroupCollectingIndexByHandle);
  AUnit.CreateFunction('procedure GroupResetLastTimeFastCalcCentralPosition(grhandle: Integer)', @DScriptGroupResetLastTimeFastCalcCentralPosition);
  AUnit.CreateFunction('procedure GroupCalcCentralDirectionByHandle(grhandle: Integer)', @DScriptGroupCalcCentralDirectionByHandle);
  AUnit.CreateFunction('procedure GroupCalcCentralPositionAndDirection(grhandle: Integer)', @DScriptGroupCalcCentralPositionAndDirection);
  AUnit.CreateFunction(' function GetGroupControlModeIntByHandle(grhandle: Integer): Integer', @DScriptGetGroupControlModeIntByHandle);
  AUnit.CreateFunction(' function GetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer', @DScriptGetGroupBVRayCastIntersectedByHandle);
  AUnit.CreateFunction(' function GetGroupDelayExecuteStateNameByHandle(grhandle: Integer): String', @DScriptGetGroupDelayExecuteStateNameByHandle);
  AUnit.CreateFunction('procedure GroupDelayExecuteStateByHandle(grhandle: Integer; const state: String; ftime: Float)', @DScriptGroupDelayExecuteStateByHandle);
  AUnit.CreateFunction('procedure GroupCancelDelayExecuteStateByHandle(grhandle: Integer)', @DScriptGroupCancelDelayExecuteStateByHandle);
  AUnit.CreateFunction('procedure DoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: String)', @DScriptDoGroupProcLogic0);
  AUnit.CreateFunction('procedure GroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean)', @DScriptGroupSetStaticGridByHandle);
  AUnit.CreateFunction(' function GroupGetStaticGridByHandle(grhandle: Integer): Boolean', @DScriptGroupGetStaticGridByHandle);
  AUnit.CreateFunction('procedure GroupWidthReflectByHandle(grhandle: Integer)', @DScriptGroupWidthReflectByHandle);
  AUnit.CreateFunction('procedure GroupHeightReflectByHandle(grhandle: Integer)', @DScriptGroupHeightReflectByHandle);
  AUnit.CreateFunction(' function GetGroupIDByHandle(grhandle: Integer): Integer', @DScriptGetGroupIDByHandle);
  AUnit.CreateFunction('procedure GroupGameObjectsGridInitialize(grhandle: Integer; rows, cols: Integer)', @DScriptGroupGameObjectsGridInitialize);
  AUnit.CreateFunction('procedure SetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean)', @DScriptSetGroupNoRebuildCmdsByHandle);
  AUnit.CreateFunction(' function GetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean', @DScriptGetGroupNoRebuildCmdsByHandle);
  Result := True;
end;

function Sub_0065791C(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

end.
