unit XDScriptProject;
{$I oc3.inc}

{ Script API of the game project (native unit XDScriptProject, IDR _Unit393): the stdcall handlers the script
  engine calls and RegisterUnit (0x0069A70C), which registers them with a script unit through TDSUnit's virtual
  slot $30 (CreateFunction). Ported from this repository's decomp/ recovery (script carriers) with the game's
  class layouts (published RTTI and port/decl) and the disassembly of decomp/game-g/cossacks.exe.
  Handler names follow the routine names of the Linux build of the game (DScript...).

  Script handles are object references cast to Integer (as in the original 32-bit game). }

interface

uses
  dsUnit, OSWVectorTypes, XCollisionMask;

type
  { frame of AutoScanAIRegionEvadePortal (0x6A9744) shared with its nested routines 0x6A9360..0x6A96BC }
  TEvadePortalScan = record
    Notify: AnsiString;                   { +08 the parameter (sonnotify) }
    Collision: TXCollisionInterface;      { -04 collision interface of the world }
    Rows: Integer;                        { -08 world width div 2 }
    Cols: Integer;                        { -0C world height div 2 }
    Cells: array of array of Byte;        { -10 area labels, [Rows][Cols] }
  end;


function RegisterUnit(AUnit: TDSUnit): Boolean;
{ s9a: also called directly by frmConfig (0x8EB7B2) }
function DScriptGetAvailableResolutionsToActiveParser(Widescreen: Boolean; MinWidth, MinHeight: Integer): Boolean; stdcall;
{ PORT: the index of an option of the engine the scripts read and set by name (-1 for an unknown name) }
function ProjectOptionIndex(const Name: AnsiString): Integer;

function Sub_006A946C(var F: TEvadePortalScan; I, J: Integer): Boolean;
procedure Sub_006A94E0(var F: TEvadePortalScan);
procedure Sub_006A951C(var F: TEvadePortalScan; I, J: Integer; Value: Byte);
function Sub_006A9644(var F: TEvadePortalScan): Byte;
function Sub_006A96BC(var F: TEvadePortalScan; Count: Byte): Byte;

implementation

uses
  D7Math, D7Compare, D7StrFloat, OSWWin32Viewer,
  Windows, ShellApi, SysUtils, Classes, Math, Forms, Graphics,
  DDS,
  GameUnit245,
  OSWApplicationFileIO,
  OSWCadencer,
  OSWSound,
  OSWCrossPlatform,
  OSWFileOSM,
  OSWFullScreenViewer,
  OSWGeometry,
  OSWImposter,
  OSWMisc,
  OSWMod,
  OSWOpenGL,
  OSWPersistentClasses,
  OSWScene,
  OSWScreen,
  OSWSerializer,
  OSWTexture,
  OSWUtils,
  OSWVectorFileObjects,
  ValueReader,
  XAIRegion,
  XBaseActor,
  XCastleCollection,
  OSWContext,
  XSelectionBrush,
  GameUnit352,
  XCamera,
  XDScriptMisc,
  XDMScript,
  XDateTimeManager,
  XDecal,
  XDecalSet,
  XEnvironment,
  XFOWRender,
  XGameObject,
  XGlobalMap,
  XGroup,
  XHeightField,
  XHorizonRender,
  XLODActor,
  XLODActorLibrary,
  XLightShader,
  XLocaleTable,
  XManager,
  XMap,
  XMapCover,
  XMapGenerator,
  XMaterialLibraryInterface,
  XMath,
  XObjectCollection,
  XPHDR,
  XPattern,
  XPatternMask,
  XPerformanceView,
  XPicked,
  XPlayer,
  XProject,
  XProperty,
  XRace,
  XRecordManager,
  XRenderer,
  XResource,
  XScenario,
  XSeason,
  XShaderLOD,
  XShadowMap,
  XSpacePartition,
  XStretchBrush,
  XTerrain,
  XTerrainBorders,
  XTerrainData,
  XTopology,
  XViewer,
  XWallConstructor,
  XWaterField,
  XWorld,
  OC3Random;

{ typed views of the script manager's handle/object accessors (they return TObject; the native code uses the
  result directly as that class) }
function DateTimeMgr: TXDateTimeManager; inline;
begin
  Result := TXDateTimeManager(Sub_00705944.Sub_00705DB4);
end;

function AIRegionMgr: TXAIRegionManager; inline;
begin
  Result := TXAIRegionManager(Sub_00705944.Sub_00705DE0);
end;

function PlayersOf: TXPlayers; inline;
begin
  Result := TXPlayers(Sub_00705944.Sub_00705DBC);
end;

function AIRegionOf(Handle: Integer): TXAIRegion; inline;
var
  D: TXDMScript;
begin
  D := Sub_00705944;
  Result := TXAIRegion(D.Sub_0070631C(TObject(PtrInt(Handle))));
end;

function DecalOf(Handle: Integer): TXDecal; inline;
var
  D: TXDMScript;
begin
  D := Sub_00705944;
  Result := TXDecal(D.Sub_00706364(TObject(PtrInt(Handle))));
end;

function LODActorOf(Handle: Integer): TXLODActor; inline;
var
  D: TXDMScript;
begin
  D := Sub_00705944;
  Result := TXLODActor(D.Sub_007063F4(TObject(PtrInt(Handle))));
end;

function PlayerOf(Handle: Integer): TXPlayer; inline;
var
  D: TXDMScript;
begin
  D := Sub_00705944;
  Result := TXPlayer(D.Sub_00706180(TObject(PtrInt(Handle))));
end;

function GameObjectOf(Handle: Integer): TXGameObject; inline;
var
  D: TXDMScript;
begin
  D := Sub_00705944;
  Result := TXGameObject(D.Sub_00706090(TObject(PtrInt(Handle))));
end;

function GroupOf(Handle: Integer): TXGroup; inline;
var
  D: TXDMScript;
begin
  D := Sub_00705944;
  Result := TXGroup(D.Sub_007060D8(Handle));
end;

{ ValueReader 0x8484D0: split a 64-bit key into its high (A) and low (B) dwords (eax/edx = @A/@B, the Int64 on
  the stack); ValueReader's port declares this routine with Single parameters, so the unit uses its own copy }
procedure Sub_008484D0(var A, B: Integer; const X: Int64);
begin
  A := Int64Rec(X).Hi;
  B := Int64Rec(X).Lo;
end;

function DScriptSetProjectOptionAsString(const Name, Value: AnsiString): Boolean; stdcall; forward;
function DScriptGetProjectOptionAsString(const Name: AnsiString): AnsiString; stdcall; forward;
function DScriptGameManagerIsBrushMode: Boolean; stdcall; forward;

const
  XAxis: TAffineVector = (1, 0, 0);
  YAxis: TAffineVector = (0, 1, 0);

function MakeAffine3(X, Y, Z: Single): TAffineVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
end;

{ 0x6A903C }
function DScriptGetYear:Integer; stdcall;
begin if DateTimeMgr<>nil then Result:=DateTimeMgr.GetYear else Result:=0;
end;

{ 0x6A9060 }
procedure DScriptSetYear(year:Integer);stdcall;
var Obj: TXDateTimeManager;
begin
 Obj := DateTimeMgr;
 if Obj<>nil then DateTimeMgr.SetYear(Word(year));
end;

{ 0x6A9088 }
function DScriptGetMonth:Integer; stdcall;
begin if DateTimeMgr<>nil then Result:=DateTimeMgr.GetMonth else Result:=0;
end;

{ 0x6A90AC }
procedure DScriptSetMonth(month:Integer);stdcall;
var Obj: TXDateTimeManager;
begin
 Obj := DateTimeMgr;
 if Obj<>nil then DateTimeMgr.SetMonth(Word(month));
end;

{ 0x6A90D4 }
function DScriptGetDay:Integer; stdcall;
begin if DateTimeMgr<>nil then Result:=DateTimeMgr.GetDay else Result:=0;
end;

{ 0x6A90F8 }
procedure DScriptSetDay(day:Integer);stdcall;
var Obj: TXDateTimeManager;
begin
 Obj := DateTimeMgr;
 if Obj<>nil then DateTimeMgr.SetDay(Word(day));
end;

{ 0x6A9120 }
function DScriptGetHour:Integer; stdcall;
begin if DateTimeMgr<>nil then Result:=DateTimeMgr.GetHour else Result:=0;
end;

{ 0x6A9144 }
procedure DScriptSetHour(hour:Integer);stdcall;
var Obj: TXDateTimeManager;
begin
 Obj := DateTimeMgr;
 if Obj<>nil then DateTimeMgr.SetHour(Word(hour));
end;

{ 0x6A916C }
function DScriptGetMinute:Integer; stdcall;
begin if DateTimeMgr<>nil then Result:=DateTimeMgr.GetMinute else Result:=0;
end;

{ 0x6A9190 }
procedure DScriptSetMinute(minute:Integer);stdcall;
var Obj: TXDateTimeManager;
begin
 Obj := DateTimeMgr;
 if Obj<>nil then DateTimeMgr.SetMinute(Word(minute));
end;

{ 0x6A91B8 }
function DScriptGetSecond:Integer; stdcall;
begin if DateTimeMgr<>nil then Result:=DateTimeMgr.GetSecond else Result:=0;
end;

{ 0x6A91DC }
procedure DScriptSetSecond(second:Integer);stdcall;
var Obj: TXDateTimeManager;
begin
 Obj := DateTimeMgr;
 if Obj<>nil then DateTimeMgr.SetSecond(Word(second));
end;

{ 0x6A9204 }
procedure DScriptClearEditManagerPickedObjects();stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.EditManager.Field164.Sub_0075E0D0;
end;

{ 0x6A9228 }
function DScriptGetMapWidth():Integer;stdcall;
label Missing;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Result:=Sub_00705944.Project.Map.FWidth;
 Exit;
 Missing:
 Result:=1;
 ;
end;

{ 0x6A9248 }
function DScriptGetMapHeight():Integer;stdcall;
label Missing;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Result:=Sub_00705944.Project.Map.FHeight;
 Exit;
 Missing:
 Result:=1;
 ;
end;

{ 0x6A9268 }
function DScriptGetAIRegionManagerEnabled():Boolean;stdcall;
var Obj: TXAIRegionManager;
begin
 Obj := AIRegionMgr;
 if Obj<>nil then Result:=AIRegionMgr.Enabled else Result:=False;
end;

{ 0x6A9288 }
procedure DScriptSetAIRegionManager(enabled:Boolean);stdcall;
var Obj: TXAIRegionManager;
begin
 Obj := AIRegionMgr;
 if Obj<>nil then AIRegionMgr.Enabled := enabled;
end;

{ 0x6A92B0 }
function DScriptGetCurrentAIRegionName():AnsiString;stdcall;
begin

 if AIRegionMgr.CurrentAIRegion<>nil then Result:=AIRegionMgr.CurrentAIRegion.Name else Result:='';
end;

{ 0x6A92EC }
function DScriptGetCurrentAIRegionIncludeEvent():Boolean;stdcall;
begin

 if AIRegionMgr.CurrentAIRegion<>nil then Result:=AIRegionMgr.CurrentIncludeEv else Result:=False;
end;

{ 0x6A9360 (nested in 0x6A9744): the first AI region whose OnNotify is the scan's notify name and one of whose
  corners lies nearer than 10 to P (2D distance), nil if none }
function Sub_006A9360(var F: TEvadePortalScan; const P: TAffineVector): TXAIRegion;
var
  V, C: TAffineVector;
  I, N: Integer;
  Region: TXAIRegion;
begin
  V := P;
  N := TXAIRegionManager(Sub_00705944.Sub_00705DE0).FAIRegions.Count;
  for I := 0 to N - 1 do
  begin
    Region := TXAIRegionManager(Sub_00705944.Sub_00705DE0).FAIRegions.Sub_00768D30(I);
    if Region.FOnNotify = F.Notify then
    begin
      C := Sub_004A2144(Region.FMinX, 0, Region.FMinY);
      if NotTrue(Sub_005103E0(V, C) >= 10.0) then begin Result := Region; Exit; end;  { 6A93E1 }
      C := Sub_004A2144(Region.FMinX, 0, Region.FMaxY);
      if NotTrue(Sub_005103E0(V, C) >= 10.0) then begin Result := Region; Exit; end;  { 6A9407 }
      C := Sub_004A2144(Region.FMaxX, 0, Region.FMinY);
      if NotTrue(Sub_005103E0(V, C) >= 10.0) then begin Result := Region; Exit; end;  { 6A942D }
      C := Sub_004A2144(Region.FMaxX, 0, Region.FMaxY);
      if NotTrue(Sub_005103E0(V, C) >= 10.0) then begin Result := Region; Exit; end;  { 6A9453 }
    end;
  end;
  Result := nil;
end;

{ 0x6A946C (nested in 0x6A9744): the scan cell (I, J) is free: the four world cells of the 2x2 block pass the
  collision test }
function Sub_006A946C(var F: TEvadePortalScan; I, J: Integer): Boolean;
begin
  Result := F.Collision.Sub_0084A958(J * 2, I * 2) and F.Collision.Sub_0084A958(J * 2 + 1, I * 2) and
    F.Collision.Sub_0084A958(J * 2, I * 2 + 1) and F.Collision.Sub_0084A958(J * 2 + 1, I * 2 + 1);
end;

{ 0x6A94E0 (nested in 0x6A9744): clear all labels }
procedure Sub_006A94E0(var F: TEvadePortalScan);
var
  I, J: Integer;
begin
  for I := 0 to F.Rows - 1 do
    for J := 0 to F.Cols - 1 do
      F.Cells[I][J] := 0;
end;

{ 0x6A951C (nested in 0x6A9744): scanline flood fill of the free unlabelled area around (I, J) with Value }
procedure Sub_006A951C(var F: TEvadePortalScan; I, J: Integer; Value: Byte);
var
  K, Lo, Hi: Integer;
begin
  F.Cells[I][J] := Value;
  K := I - 1;
  while (K >= 0) and (F.Cells[K][J] = 0) and Sub_006A946C(F, K, J) do
  begin
    F.Cells[K][J] := Value;
    Dec(K);
  end;
  Lo := K + 1;
  K := I + 1;
  while (K < F.Rows) and (F.Cells[K][J] = 0) and Sub_006A946C(F, K, J) do
  begin
    F.Cells[K][J] := Value;
    Inc(K);
  end;
  Hi := K - 1;
  K := Lo;
  while K <= Hi do
  begin
    if (J > 0) and (F.Cells[K][J - 1] = 0) and Sub_006A946C(F, K, J - 1) then
      Sub_006A951C(F, K, J - 1, Value);
    if (J < F.Cols - 1) and (F.Cells[K][J + 1] = 0) and Sub_006A946C(F, K, J + 1) then
      Sub_006A951C(F, K, J + 1, Value);
    Inc(K);
  end;
end;

{ 0x6A9644 (nested in 0x6A9744): label every free area with its own number (1, 2, ...; Byte, wraps as the
  original); returns the last label }
function Sub_006A9644(var F: TEvadePortalScan): Byte;
var
  I, J: Integer;
begin
  Result := 0;
  for I := 0 to F.Rows - 1 do
    for J := 0 to F.Cols - 1 do
      if (F.Cells[I][J] = 0) and Sub_006A946C(F, I, J) then
      begin
        Inc(Result);
        Sub_006A951C(F, I, J, Result);
      end;
end;

{ 0x6A96BC (nested in 0x6A9744): the label 1..Count with the most cells (the last one on a tie), 0 if none }
function Sub_006A96BC(var F: TEvadePortalScan; Count: Byte): Byte;
var
  V, I, J, N, Best: Integer;
begin
  Result := 0;
  Best := 0;
  for V := 1 to Count do
  begin
    N := 0;
    for I := 0 to F.Rows - 1 do
      for J := 0 to F.Cols - 1 do
        if V = F.Cells[I][J] then
          Inc(N);
    if N >= Best then
    begin
      Best := N;
      Result := V;
    end;
  end;
end;

{ 0x6A9744 AutoScanAIRegionEvadePortal: label the free areas of the collision map (2x2 world cells per scan
  cell), take the largest one and, from each map corner, search the nearest scan cell of it inside the corner
  square (a quarter of the smaller world side); for each corner without an AI region of the same notify name
  nearby add a 12x12 AI region '@EvadePortal.<corner>' centred there (group scan, enabled). Returns the number
  of regions added.
  PORT: the nested routines of the original are unit routines taking the frame record (testable). }
function sub_006A9744(const S: AnsiString): Integer; stdcall;
var
  F: TEvadePortalScan;
  W: TXWorld;
  Q, I, J, Best, PRow, PCol: Integer;
  Found: Boolean;
  P: TAffineVector;

  procedure AddPortal(const AName: AnsiString);
  var
    Region: TXAIRegion;
  begin
    Region := TXAIRegionManager(Sub_00705944.Sub_00705DE0).FAIRegions.Sub_00768DEC;
    Region.FName := AName;
    Region.FOnNotify := S;
    Region.Sub_00767EA4(P[0] - 6.0, P[2] - 6.0, P[0] + 6.0, P[2] + 6.0);
    Region.FScanObjects := False;
    Region.FScanMode := airsmGroups;
    Region.FEnabled := True;
  end;

begin
  Result := 0;
  if S = '' then Exit;
  PRow := 0; PCol := 0;   { undefined in the original until a cell is found }
  F.Notify := S;
  W := Sub_00705944.Project.Map.FWorld;
  F.Collision := Sub_00705944.Project.Map.FWorld.FField0642;
  F.Cols := W.FHeight div 2;
  F.Rows := W.FWidth div 2;
  SetLength(F.Cells, F.Rows, F.Cols);
  Sub_006A94E0(F);
  Best := Sub_006A96BC(F, Sub_006A9644(F));
  if Best > 0 then
  begin
    if W.FWidth >= W.FHeight then Q := W.FHeight div 4 else Q := W.FWidth div 4;
    { left top }
    Found := False;
    I := 0;
    while (I < Q) and not Found do
    begin
      J := I;
      while (J < Q) and not Found do
      begin
        if F.Cells[I][J] = Best then begin Found := True; PRow := I; PCol := J; end
        else if F.Cells[J][I] = Best then begin Found := True; PRow := J; PCol := I; end;
        Inc(J);
      end;
      Inc(I);
    end;
    P := W.Sub_007D93CC(PRow * 2, PCol * 2);
    if Found and (Sub_006A9360(F, P) = nil) then
    begin
      Inc(Result);
      AddPortal('@EvadePortal.Left.Top');
    end;
    { right top }
    Found := False;
    I := 0;
    while (I < Q) and not Found do
    begin
      J := I;
      while (J < Q) and not Found do
      begin
        if F.Cells[I][F.Cols - 1 - J] = Best then begin Found := True; PRow := I; PCol := F.Cols - 1 - J; end
        else if F.Cells[J][F.Cols - 1 - I] = Best then begin Found := True; PRow := J; PCol := F.Cols - 1 - I; end;
        Inc(J);
      end;
      Inc(I);
    end;
    P := W.Sub_007D93CC(PRow * 2, PCol * 2);
    if Found and (Sub_006A9360(F, P) = nil) then
    begin
      Inc(Result);
      AddPortal('@EvadePortal.Right.Top');
    end;
    { left bottom }
    Found := False;
    I := 0;
    while (I < Q) and not Found do
    begin
      J := I;
      while (J < Q) and not Found do
      begin
        if F.Cells[F.Rows - 1 - I][J] = Best then begin Found := True; PRow := F.Rows - 1 - I; PCol := J; end
        else if F.Cells[F.Rows - 1 - J][I] = Best then begin Found := True; PRow := F.Rows - 1 - J; PCol := I; end;
        Inc(J);
      end;
      Inc(I);
    end;
    P := W.Sub_007D93CC(PRow * 2, PCol * 2);
    if Found and (Sub_006A9360(F, P) = nil) then
    begin
      Inc(Result);
      AddPortal('@EvadePortal.Left.Bottom');
    end;
    { right bottom (the original stores the first hit as (Height div 2 - I, Width div 2 - J)) }
    Found := False;
    I := 0;
    while (I < Q) and not Found do
    begin
      J := I;
      while (J < Q) and not Found do
      begin
        if F.Cells[F.Rows - 1 - I][F.Cols - 1 - J] = Best then
        begin
          Found := True;
          PRow := W.FHeight div 2 - I;
          PCol := W.FWidth div 2 - J;
        end
        else if F.Cells[F.Rows - 1 - J][F.Cols - 1 - I] = Best then
        begin
          Found := True;
          PRow := F.Rows - 1 - J;
          PCol := F.Cols - 1 - I;
        end;
        Inc(J);
      end;
      Inc(I);
    end;
    P := W.Sub_007D93CC(PRow * 2, PCol * 2);
    if Found and (Sub_006A9360(F, P) = nil) then
    begin
      Inc(Result);
      P := W.Sub_007D93CC(PRow * 2, PCol * 2);
      AddPortal('@EvadePortal.Right.Bottom');
    end;
  end;
  F.Cells := nil;
end;

{ 0x6A9D60 }
function DScriptCountOfAIRegions():Integer;stdcall;
var Obj: TXAIRegionManager;
begin
 Obj := AIRegionMgr;
 if Obj<>nil then Result:=AIRegionMgr.AIRegions.Count else Result:=0;
end;

{ 0x6A9D84 }
function DScriptGetAIRegionNameByIndex(index:Integer):AnsiString;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Owner1: TXAIRegion;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Owner1 := AIRegionMgr.AIRegions.Sub_00768D30(index);
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if Owner1=nil then goto Branch2;
 Result:=Owner1.Name;
 goto Branch3;
 Branch2:
 Result:='';
 Branch3:
 ;
end;

{ 0x6A9DD4 }
function DScriptGetAIRegionEnabled(const name:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;Selected2:Boolean;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2 := Selected1.Enabled;
 Result:=Selected2;
 goto Branch3;
 Branch2:
 Selected2 := False;
 Result:=Selected2;
 Branch3:
 ;
end;

{ 0x6A9E10 }
procedure DScriptSetAIRegionEnabled(const name:AnsiString;enabled:Boolean);stdcall;
label Missing,Branch1,Branch2;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected1.Enabled := enabled;
 Branch2:
 ;
end;

{ 0x6A9E48 }
function DScriptGetAIRegionCountOfGameObjects(const name:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;Selected2: Integer;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2 := Selected1.Sub_00767FF0;
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2 := 0;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{ 0x6A9E84 }
function DScriptGetAIRegionPlayerNameByIndex(const name: AnsiString; index: Integer): AnsiString; stdcall;
var
  Region: TXAIRegion;
  Item: TXGameObject;
begin
  if AIRegionMgr <> nil then
    Region := AIRegionMgr.AIRegions.Sub_00768E04(name)
  else
    Region := nil;
  if Region <> nil then
    Item := Region.Sub_00766CE0(index)
  else
    Item := nil;
  if Item <> nil then
    Result := Item.Sub_007C7E58
  else
    Result := '';
end;

{ 0x6A9EE4 }
function DScriptGetAIRegionCustomNameByIndex(const Name:AnsiString;
Index:Integer):AnsiString; stdcall;
var
  Region: TXAIRegion;
  Obj: TXGameObject;
begin if AIRegionMgr<>nil then Region:=AIRegionMgr.AIRegions.Sub_00768E04(Name)else Region:=nil;
if Region<>nil then Obj:=Region.Sub_00766CE0(Index)else Obj:=nil;
if Obj<>nil then Result:=Obj.Sub_007C7D48 else Result:='';
end;

{ 0x6A9F44 }
function DScriptAIRegionDoScanObjects(const name:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Owner1: TXAIRegion;Selected2: Integer;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Owner1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if Owner1=nil then goto Branch2;
 Sub_00768824(Owner1, Byte(1), 0);
 Selected2 := Owner1.Sub_00767FF0;
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2 := 0;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{ 0x6A9F90 }
procedure DScriptAIRegionDoClearObjects(const name:AnsiString);stdcall;
label Missing,Branch1,Branch2;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Sub_00767FDC(Selected1);
 Branch2:
 ;
end;

{ 0x6A9FC8 }
function DScriptGetArrowAngle(X0,Y0,Z0,X1,Y1,Z1,Speed:Single):Single; stdcall;
var
  Value: Single;
  First: TAffineVector;
  Last: TAffineVector;
begin First[0]:=X0;
First[1]:=Y0;
First[2]:=Z0;
Last[0]:=X1;
Last[1]:=Y1;
Last[2]:=Z1;
Value:=Sub_00847314(First, Last, Speed);
Result:=Value;
end;

{ 0x6AA014 }
function DScriptGetAIRegionCountOfGroups(const name:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;Selected2: Integer;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2 := Selected1.Sub_007680CC;
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2 := 0;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{ 0x6AA050 }
function DScriptGetAIRegionPlayerNameByGroupIndex(const name: AnsiString; index: Integer): AnsiString; stdcall;
var
  Region: TXAIRegion;
  Item: TXGroup;
begin
  if AIRegionMgr <> nil then
    Region := AIRegionMgr.AIRegions.Sub_00768E04(name)
  else
    Region := nil;
  if Region <> nil then
    Item := Sub_00766CFC(Region, index)
  else
    Item := nil;
  if Item <> nil then
    Result := Item.GetPlayerName
  else
    Result := '';
end;

{ 0x6AA0B0 }
function DScriptGetAIRegionGroupNameByGroupIndex(const name: AnsiString; index: Integer): AnsiString; stdcall;
var
  Region: TXAIRegion;
  Item: TXGroup;
begin
  if AIRegionMgr <> nil then
    Region := AIRegionMgr.AIRegions.Sub_00768E04(name)
  else
    Region := nil;
  if Region <> nil then
    Item := Sub_00766CFC(Region, index)
  else
    Item := nil;
  if Item <> nil then
    Result := Item.Name
  else
    Result := '';
end;

{ 0x6AA110 }
function DScriptGetAIRegionGRHandleByGroupIndex(const name:AnsiString;groupindex:Integer):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3,Branch4,Branch5;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;Selected2: TXGroup;Selected3: Integer;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2 := Sub_00766CFC(Selected1, groupindex);
 goto Branch3;
 Branch2:
 Selected2 := nil;
 Branch3:
 if (Selected2=nil) then goto Branch4;
 Selected3 := Selected2.Sub_007B03C0;
 Result:=Integer(Selected3);
 goto Branch5;
 Branch4:
 Selected3 := 0;
 Result:=Integer(Selected3);
 Branch5:
 ;
end;

{ 0x6AA15C }
function DScriptGetAIRegionObjectExists(const name:AnsiString;const playername:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;Selected2: Boolean;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2 := Selected1.Sub_00768AB4(playername);
 Result:=Selected2;
 goto Branch3;
 Branch2:
 Selected2 := False;
 Result:=Selected2;
 Branch3:
 ;
end;

{ 0x6AA19C }
function DScriptGetAIRegionObjectExists2(const name:AnsiString;const playername:AnsiString;const basename:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;Selected2: Boolean;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2 := Selected1.Sub_00768ACC(playername, basename);
 Result:=Selected2;
 goto Branch3;
 Branch2:
 Selected2 := False;
 Result:=Selected2;
 Branch3:
 ;
end;

{ 0x6AA1E0 }
function DScriptGetAIRegionObjectIndex(const name:AnsiString;const playername:AnsiString;const basename:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Result:=Selected1.Sub_00768B18(playername, basename);
 goto Branch3;
 Branch2:
 Result:=-1;
 Branch3:
 ;
end;

{ 0x6AA224 }
function DScriptGetAIRegionGroupExists(const name:AnsiString;const playername:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;Selected2: Boolean;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2 := Selected1.Sub_00768C08(playername);
 Result:=Selected2;
 goto Branch3;
 Branch2:
 Selected2 := False;
 Result:=Selected2;
 Branch3:
 ;
end;

{ 0x6AA264 }
function DScriptGetAIRegionGroupExists2(const name:AnsiString;const playername:AnsiString;const groupname:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;Selected2: Boolean;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2 := Selected1.Sub_00768C20(playername, groupname);
 Result:=Selected2;
 goto Branch3;
 Branch2:
 Selected2 := False;
 Result:=Selected2;
 Branch3:
 ;
end;

{ 0x6AA2A8 }
function DScriptGetAIRegionGroupIndex(const name:AnsiString;const playername:AnsiString;const groupname:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Selected1: TXAIRegion;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Selected1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Result:=Selected1.Sub_00768C6C(playername, groupname);
 goto Branch3;
 Branch2:
 Result:=-1;
 Branch3:
 ;
end;

{ 0x6AA2EC }
function DScriptGetAIRegionNotifyStateName(const name:AnsiString):AnsiString;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegionManager;Owner1: TXAIRegion;
begin
 Value0 := AIRegionMgr;
 if (Value0=nil) then goto Missing;
 Owner1 := AIRegionMgr.AIRegions.Sub_00768E04(name);
 goto Branch1;
 Missing:
 Owner1 := nil;
 Branch1:
 if Owner1=nil then goto Branch2;
 Result:=Owner1.OnNotify;
 goto Branch3;
 Branch2:
 Result:='';
 Branch3:
 ;
end;

{ 0x6AA33C }
procedure DScriptGetAIRegionExtends(const Name:AnsiString;
var MinX,MinY,MaxX,MaxY:Single); stdcall;
var
  Region: TXAIRegion;
begin if AIRegionMgr<>nil then Region:=AIRegionMgr.AIRegions.Sub_00768E04(Name)else Region:=nil;
if Region<>nil then begin MinX:=Region.MinX;
MinY:=Region.MinY;
MaxX:=Region.MaxX;
MaxY:=Region.MaxY;
end else begin MinX:=0;
MinY:=0;
MaxX:=0;
MaxY:=0;
end;
end;

{ 0x6AA3AC }
function DScriptGetViewerWidth():Integer;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.Viewer.GetWidth else Result:=0;
end;

{ 0x6AA3CC }
function DScriptGetViewerHeight():Integer;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.Viewer.GetHeight else Result:=0;
end;

{ 0x6AA3EC }
function DScriptGetProjectMode():AnsiString;stdcall;
label Missing,Branch1;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Sub_00789B54(Byte(Sub_00705944.Project.Mode), Result);
 goto Branch1;
 Missing:
 Sub_00789B54(0, Result);
 Branch1:
 ;
end;

{ 0x6AA420 }
function DScriptGetProjectModeInt():Integer;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Ord(Sub_00705944.Project.Mode) else Result:=0;
end;

{ 0x6AA43C }
procedure DScriptSetProjectMode(const Value:AnsiString); stdcall;
var
  Mode: Byte;
  Flag: Boolean;
begin if SameText(Value, 'pmNone')then Mode:=0 else if SameText(Value, 'pmEdit')then Mode:=1 else Mode:=2;
if Mode=2 then begin if Sub_00705944.Project.GameManager.FPlayer=nil then Sub_00705944.Project.GameManager.SetPlayer(Sub_00705944.Project.Players.Sub_007907EC(''));
Sub_00705944.Project.SetMode(TXProjectMode(Mode));
end else if Mode=1 then begin Flag:=Sub_00705944.Project.GetProgressPauseMode;
Sub_00705944.Project.SetMode(TXProjectMode(Mode));
Sub_00705944.Project.SetProgressPauseMode(Flag);
end else Sub_00705944.Project.SetMode(TXProjectMode(Mode));
end;

{ 0x6AA528 }
procedure DScriptSetProjectModeInt(Value:Integer); stdcall;
var
  Mode: Byte;
  Flag: Boolean;
begin Mode:=Byte(Value);
if Mode=2 then begin if Sub_00705944.Project.GameManager.FPlayer=nil then Sub_00705944.Project.GameManager.SetPlayer(Sub_00705944.Project.Players.Sub_007907EC(''));
Sub_00705944.Project.SetMode(TXProjectMode(Mode));
end else if Mode=1 then begin Flag:=Sub_00705944.Project.GetProgressPauseMode;
Sub_00705944.Project.SetMode(TXProjectMode(Mode));
Sub_00705944.Project.SetProgressPauseMode(Flag);
end else Sub_00705944.Project.SetMode(TXProjectMode(Mode));
end;

{ 0x6AA5CC }
procedure DScriptMapWorldUpdateTerrainData(tag:Integer;deltaheight:Single);stdcall;
label Missing;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Sub_00705944.Project.Map.FWorld.Sub_007D8A14(Sub_00705944.Project.Map);
 Missing:
 ;
end;

{ 0x6AA600 }
function DScriptGetCountOfRaces():Integer;stdcall;
label Missing;
var Value0:Integer;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Value0 := Sub_00705944.Project.GetRaces.Sub_00572EE0;
 Missing:
 Result:=Value0;
 ;
end;

{ 0x6AA624 }
function DScriptGetRaceNameByIndex(index:Integer):AnsiString;stdcall;
var Obj: TXRace;
begin
 Obj := Sub_00705944.Project.GetRaces.Sub_00572DDC(index);
 if Obj<>nil then Result:=Obj.Name else Result:='';
end;

{ 0x6AA660 }
function DScriptGetCountOfObjectsByRaceName(const racename:AnsiString):Integer;stdcall;
var Obj: TXRace;
begin
 Obj := Sub_00705944.Project.GetRaces.Sub_00572DF0(racename);
 if Obj<>nil then Result:=Obj.GetCountObjectCollection else Result:=0;
end;

{ 0x6AA68C }
function DScriptGetBaseNameOfObjectByIndex(const racename:AnsiString;index:Integer):AnsiString;stdcall;
var Obj: TXRace;
begin
 Obj := Sub_00705944.Project.GetRaces.Sub_00572DF0(racename);
 if Obj<>nil then Result:=Obj.Sub_00572AAC(index) else Result:='';
end;

{ 0x6AA6CC }
function DScriptGetRadiusBoxOfObjectByIndex(const RaceName:AnsiString;
Index:Integer):Single; stdcall;
var
  Race: TXRace;
  Entry: TXObjectItem;
  Size: TVector;
begin Race:=Sub_00705944.Project.GetRaces.Sub_00572DF0(RaceName);
if Race<>nil then Entry:=Race.Sub_00572ADC(Index)else Entry:=nil;
if Entry<>nil then begin Size:=Entry.GetLODActor.Sub_004CA690;
if Entry.GetProperties.FScaleProperty<>nil then begin Size[0]:=KeepExt(Size[0])*Entry.GetProperties.FScaleProperty.FDefaultScale[0]*Entry.GetProperties.FScaleProperty.FDefaultScaleFactor;
Size[1]:=KeepExt(Size[1])*Entry.GetProperties.FScaleProperty.FDefaultScale[1]*Entry.GetProperties.FScaleProperty.FDefaultScaleFactor;
Size[2]:=KeepExt(Size[2])*Entry.GetProperties.FScaleProperty.FDefaultScale[2]*Entry.GetProperties.FScaleProperty.FDefaultScaleFactor;
end;
Result:=Sub_004A6D7C(Size);
end else Result:=1;
end;

{ 0x6AA7BC }
function DScriptGetCountMeshesOfObjectByIndex(const RaceName:AnsiString;
Index:Integer):Integer; stdcall;
var
  Race: TXRace;
  Entry: TXObjectItem;
begin Race:=Sub_00705944.Project.GetRaces.Sub_00572DF0(RaceName);
if Race<>nil then Entry:=Race.Sub_00572ADC(Index)else Entry:=nil;
Result:=0;
if(Entry<>nil)and(Entry.GetProperties.FActorProperty<>nil)then Result:=Entry.GetProperties.FActorProperty.GetCountUseableMeshes;
end;

{ 0x6AA814 }
function DScriptGetIndexOfObjectByBaseName(const racename:AnsiString;const basename:AnsiString):Integer;stdcall;
label Missing,Branch1;
var Value0: TXRace;
begin
 Value0 := Sub_00705944.Project.GetRaces.Sub_00572DF0(racename);
 if (Value0=nil) then goto Missing;
 Result:=Value0.ObjectCollection.Sub_00573F18(basename);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ 0x6AA844 }
function DScriptGetMeshNameOfObjectByIndex(const RaceName:AnsiString;
Index:Integer;
MeshIndex:Integer):AnsiString; stdcall;
var
  Race: TXRace;
  Entry: TXObjectItem;
  LocalMesh: Integer;
begin Race:=Sub_00705944.Project.GetRaces.Sub_00572DF0(RaceName);
if Race<>nil then Entry:=Race.Sub_00572ADC(Index)else Entry:=nil;
LocalMesh:=MeshIndex;
Result:='';
if(Entry<>nil)and(Entry.GetLODActor.Sub_005658F4(LocalMesh)<>nil)then Result:=Entry.GetLODActor.Sub_005658F4(LocalMesh).FName;
end;

{ 0x6AA8B4 }
function DScriptGetMeshUseableOfObjectByIndex(const RaceName:AnsiString;
Index:Integer;
MeshIndex:Integer):Boolean; stdcall;
var
  Race: TXRace;
  Entry: TXObjectItem;
  LocalMesh: Integer;
begin Race:=Sub_00705944.Project.GetRaces.Sub_00572DF0(RaceName);
if Race<>nil then Entry:=Race.Sub_00572ADC(Index)else Entry:=nil;
LocalMesh:=MeshIndex;
Result:=False;
if(Entry<>nil)and(Entry.GetProperties.FActorProperty<>nil)then Result:=Entry.GetProperties.FActorProperty.Sub_0083E290(LocalMesh);
end;

{ 0x6AA914 }
function DScriptGetCountUseableMaterialsOfObjectByIndex(const RaceName:AnsiString;
Index:Integer;
MeshIndex:Integer):Integer; stdcall;
var
  Race: TXRace;
  Entry: TXObjectItem;
  LocalMesh: Integer;
begin Race:=Sub_00705944.Project.GetRaces.Sub_00572DF0(RaceName);
if Race<>nil then Entry:=Race.Sub_00572ADC(Index)else Entry:=nil;
LocalMesh:=MeshIndex;
Result:=0;
if(Entry<>nil)and(Entry.GetProperties.FMaterialProperty<>nil)and(Entry.GetProperties.FMaterialProperty.Sub_0083F060(LocalMesh)<>nil)then Result:=Entry.GetProperties.FMaterialProperty.Sub_0083F060(LocalMesh).GetUseableMaterials.Count;
end;

{ 0x6AA994 }
function DScriptGetUseableMaterialNameOfObjectByIndex(const RaceName:AnsiString;
Index:Integer;
MeshIndex,MaterialIndex:Integer):AnsiString; stdcall;
var
  Race: TXRace;
  Entry: TXObjectItem;
  LocalMesh: Integer;
  LocalMaterial: Integer;
begin Race:=Sub_00705944.Project.GetRaces.Sub_00572DF0(RaceName);
if Race<>nil then Entry:=Race.Sub_00572ADC(Index)else Entry:=nil;
LocalMesh:=MeshIndex;
LocalMaterial:=MaterialIndex;
Result:='';
if(Entry<>nil)and(Entry.GetProperties.FMaterialProperty<>nil)and(Entry.GetProperties.FMaterialProperty.Sub_0083F060(LocalMesh)<>nil)and(LocalMaterial>=0)and(LocalMaterial<Entry.GetProperties.FMaterialProperty.Sub_0083F060(LocalMesh).GetUseableMaterials.Count)then Result:=Entry.GetProperties.FMaterialProperty.Sub_0083F060(LocalMesh).GetUseableMaterials[LocalMaterial];
end;

{ 0x6AAA48 }
function DScriptGetVisibleAtDesignTimeOfObjectByIndex(const RaceName:AnsiString;
Index:Integer):Boolean; stdcall;
var
  Race: TXRace;
  Entry: TXObjectItem;
begin Race:=Sub_00705944.Project.GetRaces.Sub_00572DF0(RaceName);
if Race<>nil then Entry:=Race.Sub_00572ADC(Index)else Entry:=nil;
Result:=False;
if(Entry<>nil)and(Entry.GetProperties<>nil)and(Entry.GetProperties.FDesignProperty<>nil)then Result:=Entry.GetProperties.FDesignProperty.VisibleAtDesignTime;
end;

{ 0x6AAAA8 }
function DScriptGameObjectRayCast(x:Single;z:Single):Integer;stdcall;
begin
 Sub_00705944.F5C.Clear;
 Sub_00705944.Project.GetSpacePartition.QueryDecalsAt(Sub_00705944.F5C, x, z);
 Result:=Sub_00705944.F5C.Count;
 ;
end;

{ 0x6AAAEC }
function DScriptGameObjectRayCastByRadius(x:Single;y:Single;radius:Single):Integer;stdcall;
begin
 Sub_00705944.F5C.Clear;
 Sub_00705944.Project.GetSpacePartition.QueryDecalsCircle(Sub_00705944.F5C, x, y, radius);
 Result:=Sub_00705944.F5C.Count;
 ;
end;

{ 0x6AAB30 }
function DScriptGameObjectRayCastMouseRay:Integer; stdcall;
var
  Ray: TVector;
begin Sub_00705944.F5C.Clear;
Sub_00705944.Project.Sub_00717620(Ray);
Sub_00705944.Project.GetSpacePartition.RayCastObjects(Sub_00705944.F5C, Sub_004A215C(Sub_00705944.Project.GetCamera.Sub_004CA428), Sub_004A215C(Ray));
G0090448C:=Ray[0];
G00904490:=Ray[1];
G00904494:=Ray[2];
Result:=Sub_00705944.F5C.Count;
end;

{ 0x6AABD4 }
procedure DScriptScreenToWorldRayCast(X,Y:Integer;
var HitX,HitY,HitZ:Single); stdcall;
var
  Distance: Single;
  Direction: TVector;
  CameraPosition: TVector;
  Horizontal: TVector;
  Point: TAffineVector;
  Hit: TVector;
  Camera: TXCamera;
begin Camera:=Sub_00705944.Project.GetCamera;
Point:=Sub_00705944.Project.Sub_00716420(X, Y);
CameraPosition:=Camera.Sub_004CA428;
CameraPosition[2]:=-CameraPosition[2];
Direction:=Sub_004A257C(Sub_004A21C8(Point, 0), CameraPosition);
Sub_004A3418(Direction);
if not Sub_00705944.Project.GetTerrain.Sub_00810B70(CameraPosition, Direction, @Hit, nil)then begin Hit[2]:=-Hit[2];
Horizontal:=Sub_004A257C(Hit, Camera.Sub_004CA428);
Horizontal[1]:=0;
Sub_004A3418(Horizontal);
Distance:=Sub_005103E0(Sub_004A215C(Camera.Sub_004CA428), Sub_004A215C(Hit));
Distance:=Distance/Sub_004A29E8(Direction, Horizontal);
Hit:=Sub_004A238C(Camera.Sub_004CA428, Sub_004A36CC(Direction, Distance));
end else Hit[2]:=-Hit[2];
HitX:=Hit[0];
HitY:=Hit[1];
HitZ:=Hit[2];
end;

{ 0x6AAD2C }
procedure DScriptGameObjectSortRayCastList; stdcall;
begin Sub_00705944.Project.GetSpacePartition.SortByDistance(Sub_00705944.F5C, Sub_004A215C(Sub_00705944.Project.GetCamera.Sub_004CA428));
end;

{ 0x6AAD74 }
function DScriptGetGameObjectRayCastByIndex(index: Integer): Integer; stdcall;
begin
  if (index < 0) or (index >= Sub_00705944.F5C.Count) then
    Result := 0
  else
    Result := Integer(PtrInt(Sub_00705944.F5C.Sub_0089DF30(index)));
end;

{ 0x6AADA4 }
function DScriptGetGameObjectRayCastCount():Integer;stdcall;
begin

 Result:=Sub_00705944.F5C.Count;
end;

{ 0x6AADB0 }
procedure DScriptClearGameManagerPickedObjects();stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.GameManager.FPickedObjects.Sub_0075E0D0;
end;

{ 0x6AADD4 }
function DScriptGetRayCastIntersectGameObjectFromMouseRay:Integer; stdcall;
var
  Obj: TObject;
  Position: TAffineVector;
  Last: TAffineVector;
  Hit: TAffineVector;
begin if Sub_00705944.Project.GameManager<>nil then begin Position:=Sub_004A215C(Sub_00705944.Project.GetCamera.Sub_004CA428);
Last:=Sub_00705944.Project.Viewer.GetBuffer.Sub_004D1B94(Sub_00705944.Project.FMouseX, Sub_00705944.Project.FMouseY);
Last:=Sub_004A27A4(Position, Sub_00510528(Position, Last), Sub_00705944.Project.GetCamera.FDepthOfView);
Sub_00705944.Project.GameManager.Sub_0073FA38(Sub_00705944.F5C, Position, Last, Obj, Hit);
if Obj<>nil then Result:=Integer(PtrInt(Obj))else Result:=0;
end else Result:=0;
end;

{ 0x6AAED8 }
function DScriptGetRayCastIntersectGameObject(X0,Y0,Z0,X1,Y1,Z1:Single;
var HitX,HitY,HitZ:Single):Integer; stdcall;
var
  Obj: TObject;
  First: TAffineVector;
  Last: TAffineVector;
  Hit: TAffineVector;
begin if Sub_00705944.Project.GameManager<>nil then begin First[0]:=X0;
First[1]:=Y0;
First[2]:=Z0;
Last[0]:=X1;
Last[1]:=Y1;
Last[2]:=Z1;
Hit:=Last;
Sub_00705944.Project.GameManager.Sub_0073FA38(Sub_00705944.F5C, First, Last, Obj, Hit);
HitX:=Hit[0];
HitY:=Hit[1];
HitZ:=Hit[2];
if Obj<>nil then Result:=Integer(PtrInt(Obj))else Result:=0;
end else Result:=0;
end;

{ 0x6AAF80 }
function DScriptGetStretchGameObject():Integer;stdcall;
begin

 if Sub_00705944.Project.GameManager.FStretchGameObject<>nil then Result:=Integer(PtrInt(Pointer(Sub_00705944.Project.GameManager.FStretchGameObject))) else Result:=0;
end;

{ 0x6AAFAC }
procedure DScriptGetStretchCoord(var x:Single;var y:Single;var z:Single);stdcall;
begin
 x := Sub_00705944.Project.GameManager.FField0833[0];
 y := Sub_00705944.Project.GameManager.FField0833[1];
 z := Sub_00705944.Project.GameManager.FField0833[2];
 ;
end;

{ 0x6AAFF8 }
function DScriptGetStretchBrushFadeIn():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GameManager.GetStretchBrush.FFadeIn;
end;

{ 0x6AB010 }
procedure DScriptSetStretchBrushFadeIn(value:Boolean);stdcall;
begin

 Sub_00705944.Project.GameManager.GetStretchBrush.FFadeIn := value;
end;

{ 0x6AB030 }
function DScriptGetStretchBrushFadeTime():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GameManager.GetStretchBrush.FFadeTime;
end;

{ 0x6AB050 }
procedure DScriptSetStretchBrushFadeTime(value:Single);stdcall;
begin
 Sub_00705944.Project.GameManager.GetStretchBrush.Sub_00795D64(value);
 ;
end;

{ 0x6AB070 }
function DScriptGetStretchBrushFadeInTime():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GameManager.GetStretchBrush.FFadeInTime;
end;

{ 0x6AB090 }
procedure DScriptSetStretchBrushFadeInTime(value:Single);stdcall;
begin
 Sub_00705944.Project.GameManager.GetStretchBrush.Sub_00795DC0(value);
 ;
end;

{ 0x6AB0B0 }
function DScriptGetStretchBrushUseGrid():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GameManager.GetStretchBrush.FField0982;
end;

{ 0x6AB0C8 }
procedure DScriptSetStretchBrushUseGrid(value:Boolean);stdcall;
begin

 Sub_00705944.Project.GameManager.GetStretchBrush.FField0982 := value;
end;

{ 0x6AB0E8 }
procedure DScriptGetStretchBrushDirection(var dirx:Single;var diry:Single;var dirz:Single);stdcall;
label Missing;
var Data0: TXFormationLogicBase;
begin
 if (Sub_00705944.Project.GameManager.FField0829 = nil) then goto Missing;
 Data0 := Sub_00705944.Project.GameManager.FField0829;
 dirx := Data0.FDirection[0];
 diry := Data0.FDirection[1];
 dirz := Data0.FDirection[2];
 Missing:
 ;
end;

{ 0x6AB12C }
function DScriptGetStretchBrushAngleByDir(X,Y:Single):Single; stdcall;
var
  Direction: TAffineVector;
begin if Sub_00705944.Project.GameManager.FField0829<>nil then begin Direction:=MakeAffine3(X, 0, Y);
Result:=Sub_00792458(Sub_00705944.Project.GameManager.FField0829, Direction);
end else Result:=0;
end;

{ 0x6AB184 }
procedure DScriptGetStretchBrushDirByAngle(Angle:Single;
var X,Y:Single); stdcall;
var
  Direction: TAffineVector;
begin if Sub_00705944.Project.GameManager.FField0829<>nil then begin Direction:=Sub_007924E0(Sub_00705944.Project.GameManager.FField0829, Angle);
X:=Direction[0];
Y:=Direction[2];
end else begin X:=0;
Y:=0;
end;
end;

{ 0x6AB1E0 }
function DScriptGetStretchBrushCollisionPriority():Integer;stdcall;
begin

 if Sub_00705944.Project.GameManager.FField0829<>nil then Result:=Sub_00705944.Project.GameManager.FField0829.FCollisionInterface.FPriority else Result:=0;
end;

{ 0x6AB210 }
procedure DScriptSetStretchBrushCollisionPriority(val:Integer);stdcall;
begin

 if Sub_00705944.Project.GameManager.FField0829<>nil then Sub_00705944.Project.GameManager.FField0829.FCollisionInterface.FPriority := val;
end;

{ 0x6AB248 }
function DScriptGetStretchBrushTestPriorityOption:AnsiString; stdcall;
var
  Priority: Byte;
begin if Sub_00705944.Project.GameManager.FField0829<>nil then begin Priority:=Ord(Sub_00705944.Project.GameManager.FField0829.FCollisionInterface.FTestPriorityOption);
Result:=CollisionTestPriorityOptionNames[TXCollisionTestPriorityOption(Priority)];
end else Result:='';
end;

{ 0x6AB2A0 }
procedure DScriptSetStretchBrushTestPriorityOption(Value:AnsiString); stdcall;
begin if Sub_00705944.Project.GameManager.FField0829<>nil then with Sub_00705944.Project.GameManager.FField0829.FCollisionInterface do FTestPriorityOption:=TXCollisionTestPriorityOption(Sub_00895358(CollisionTestPriorityOptionNames, Value, Ord(FTestPriorityOption)));
end;

{ 0x6AB320 }
function DScriptGetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean; stdcall;
var
  Group: TXGroup;
  Brush: TXStretchBrush;
  I: Integer;
begin
  Result := False;
  Group := GroupOf(grhandle);
  if Group <> nil then
  begin
    Brush := Sub_00705944.Project.GameManager.GetStretchBrush;
    for I := 0 to Brush.FField0364.Count do
      if Brush.FField0364.Sub_0079AC88(I).FGroup = Group then
      begin
        if (row > -1) and (High(Brush.FField0364.Sub_0079AC88(I).Occupied) >= row) and
           (col > -1) and (High(Brush.FField0364.Sub_0079AC88(I).Occupied[row]) >= col) then
          Result := Brush.FField0364.Sub_0079AC88(I).Occupied[row][col];
        Break;
      end;
  end;
end;

{ 0x6AB3FC }
procedure DScriptSetStretchGridValueByGroupHandle(grhandle, row, col: Integer; value: Boolean); stdcall;
var
  Group: TXGroup;
  Brush: TXStretchBrush;
  I: Integer;
begin
  Group := GroupOf(grhandle);
  if Group <> nil then
  begin
    Brush := Sub_00705944.Project.GameManager.GetStretchBrush;
    for I := 0 to Brush.FField0364.Count do
      if Brush.FField0364.Sub_0079AC88(I).FGroup = Group then
      begin
        if (row > -1) and (High(Brush.FField0364.Sub_0079AC88(I).Occupied) >= row) and
           (col > -1) and (High(Brush.FField0364.Sub_0079AC88(I).Occupied[row]) >= col) then
          Brush.FField0364.Sub_0079AC88(I).Occupied[row][col] := value;
        Break;
      end;
  end;
end;

{ 0x6AB4CC }
function DScriptGetStretchBrushLocked():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GameManager.FStretchBrushLocked;
end;

{ 0x6AB4E0 }
procedure DScriptSetStretchBrushLocked(value:Boolean);stdcall;
begin

 Sub_00705944.Project.GameManager.FStretchBrushLocked := value;
end;

{ 0x6AB4FC }
procedure DScriptSetStretchBrushLockedStart(startx:Single;starty:Single;startz:Single);stdcall;
var Vector0: TAffineVector;Data1: TXGameManager;
begin
 Vector0 := MakeAffine3(startx, starty, startz);
 Data1 := Sub_00705944.Project.GameManager;
 Data1.FField0839[0]:=Vector0[0];
 Data1.FField0839[1]:=Vector0[1];
 Data1.FField0839[2]:=Vector0[2];
 ;
end;

{ 0x6AB540 }
procedure DScriptSetStretchBrushLockedEnd(endx:Single;endy:Single;endz:Single);stdcall;
var Vector0: TAffineVector;Data1: TXGameManager;
begin
 Vector0 := MakeAffine3(endx, endy, endz);
 Data1 := Sub_00705944.Project.GameManager;
 Data1.FField0837[0]:=Vector0[0];
 Data1.FField0837[1]:=Vector0[1];
 Data1.FField0837[2]:=Vector0[2];
 ;
end;

{ 0x6AB584 }
procedure DScriptSetStretchBrushLockedOffset(value:Single);stdcall;
begin

 Sub_00705944.Project.GameManager.FStretchBrushLockedOffset := value;
end;

{ 0x6AB5A0 }
procedure DScriptSetStretchBrushLockedOffsetDir(dirx:Single;diry:Single;dirz:Single);stdcall;
var Vector0: TAffineVector;Data1: TXGameManager;
begin
 Vector0 := MakeAffine3(dirx, diry, dirz);
 Data1 := Sub_00705944.Project.GameManager;
 Data1.FField0838[0]:=Vector0[0];
 Data1.FField0838[1]:=Vector0[1];
 Data1.FField0838[2]:=Vector0[2];
 ;
end;

{ 0x6AB5E4 }
function DScriptGetUserStretchGroupsCount():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.GameManager.FField0827.Sub_0079AF6C;
end;

{ 0x6AB5FC }
function DScriptGetUserStretchGroupByIndex(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Selected1: Integer;
begin
 Input0 := index;
 if (Input0<0) then goto Missing;
 if (Input0>=Sub_00705944.Project.GameManager.FField0827.Sub_0079AF6C) then goto Missing;
 Selected1 := Sub_00705944.Project.GameManager.FField0827.Infos.Sub_0079AC88(Input0).FGroup.Sub_007B03C0;
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1 := 0;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{ 0x6AB650 }
function DScriptGetUserStretchIntGameObjectHandleByIndex(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Selected1: Pointer;
begin
 Input0 := index;
 if (Input0<0) then goto Missing;
 if (Input0>=Sub_00705944.Project.GameManager.FField0827.Sub_0079AF6C) then goto Missing;
 Selected1 := Sub_00705944.Project.GameManager.FField0827.Infos.Sub_0079AC88(Input0).Member1264;
 Result:=Integer(PtrInt(Selected1));
 goto Branch1;
 Missing:
 Selected1 := nil;
 Result:=Integer(PtrInt(Selected1));
 Branch1:
 ;
end;

{ 0x6AB69C }
procedure DScriptGetUserStretchIntCoordByIndex(index:Integer;var x:Single;var y:Single;var z:Single);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0 := index;
 if (Input0<0) then goto Missing;
 if (Input0>=Sub_00705944.Project.GameManager.FField0827.Sub_0079AF6C) then goto Missing;
 x := Sub_00705944.Project.GameManager.FField0827.Infos.Sub_0079AC88(Input0).Member1262[0];
 y := Sub_00705944.Project.GameManager.FField0827.Infos.Sub_0079AC88(Input0).Member1262[1];
 z := Sub_00705944.Project.GameManager.FField0827.Infos.Sub_0079AC88(Input0).Member1262[2];
 Missing:
 ;
end;

{ 0x6AB734 }
procedure DScriptDeleteUserStretchGroupByGroupHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
  I: Integer;
begin
  Group := GroupOf(grhandle);
  if Group <> nil then
    for I := 0 to Sub_00705944.Project.GameManager.FField0827.Sub_0079AF6C - 1 do
      if Pointer(Group) = Pointer(Sub_00705944.Project.GameManager.FField0827.Sub_0079AF38(I)) then
      begin
        Sub_00705944.Project.GameManager.FField0827.Sub_0079AEBC(I);
        Break;
      end;
end;

{ 0x6AB7B0 }
procedure DScriptUserStretchGroupsCopyToTemporary();stdcall;
begin

 Sub_00705944.Project.GameManager.FField0827.Sub_0079B074;
end;

{ 0x6AB7C8 }
procedure DScriptSetPickedObjectsTargetPosition(x:Single;y:Single;z:Single);stdcall;
label Missing;
var Vector0: TAffineVector;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Vector0[0]:=x;
 Vector0[1]:=y;
 Vector0[2]:=z;
 Sub_005F2A70(Sub_00705944.Project.GameManager.FPickedObjects.FObjects, @Vector0);
 Missing:
 ;
end;

{ 0x6AB810 }
procedure DScriptLoadMapNeeded(const filename:AnsiString);stdcall;
begin
 Sub_00705944.Project.NeededMapFileName := filename;
 Sub_00705944.Project.NeededMap := True;
 ;
end;

{ 0x6AB83C }
procedure DScriptGenerateMapNeeded(const FileName,ZoneName,PresetName:AnsiString;
W,H,C,K0,K1:Integer;
SeasInd,WatInd:Integer;
const MapInfFile,TrigFile,SndVolFile,AmbSndFile,IniMachFile,IniMachState,GuiFile,GuiState,LightName:AnsiString); stdcall;
begin Sub_00705944.Project.NeededGenMap:=True;
Sub_00705944.Project.NeededGenMapFile:=FileName;
Sub_00705944.Project.NeededGenZone:=ZoneName;
Sub_00705944.Project.NeededGenPreset:=PresetName;
Sub_00705944.Project.NeededGenWidth:=W;
Sub_00705944.Project.NeededGenHeight:=H;
Sub_00705944.Project.NeededGenNumCells:=C;
Sub_00705944.Project.NeededGenRandKey:=Sub_008484AC(K0, K1);
Sub_00705944.Project.NeededGenSeasonSetLibInd:=Sub_00705944.Project.Resource.FSeasonSetLibrary.FDefaultIndex;
Sub_00705944.Project.NeededGenSeasonInd:=SeasInd;
Sub_00705944.Project.NeededGenWaterInd:=WatInd;
Sub_00705944.Project.NeededGenMapInfoFile:=MapInfFile;
Sub_00705944.Project.NeededGenTrigFile:=TrigFile;
Sub_00705944.Project.NeededGenSndVolFile:=SndVolFile;
Sub_00705944.Project.NeededGenAmbSndFile:=AmbSndFile;
Sub_00705944.Project.NeededGenInitMachineFile:=IniMachFile;
Sub_00705944.Project.NeededGenInitMachineState:=IniMachState;
Sub_00705944.Project.NeededGenGuiFile:=GuiFile;
Sub_00705944.Project.NeededGenGuiState:=GuiState;
Sub_00705944.Project.NeededGenLightName:=LightName;
Sub_00705944.Project.NeededGenCastleTypeName:='';
Sub_00705944.Project.NeededGenBorder:=True;
Sub_00705944.Project.NeededGenPostGenerationState:='';
end;

{ 0x6ABA18 }
procedure DScriptGenerateMapNeededExt(const FileName,ZoneName,PresetName:AnsiString;
W,H,C,K0,K1:Integer;
SetInd:Integer;
SeasInd,WatInd:Integer;
const MapInfFile,TrigFile,SndVolFile,AmbSndFile,IniMachFile,IniMachState,GuiFile,GuiState,LightName,CastType:AnsiString); stdcall;
begin Sub_00705944.Project.NeededGenMap:=True;
Sub_00705944.Project.NeededGenMapFile:=FileName;
Sub_00705944.Project.NeededGenZone:=ZoneName;
Sub_00705944.Project.NeededGenPreset:=PresetName;
Sub_00705944.Project.NeededGenWidth:=W;
Sub_00705944.Project.NeededGenHeight:=H;
Sub_00705944.Project.NeededGenNumCells:=C;
Sub_00705944.Project.NeededGenRandKey:=Sub_008484AC(K0, K1);
Sub_00705944.Project.NeededGenSeasonSetLibInd:=SetInd;
Sub_00705944.Project.NeededGenSeasonInd:=SeasInd;
Sub_00705944.Project.NeededGenWaterInd:=WatInd;
Sub_00705944.Project.NeededGenMapInfoFile:=MapInfFile;
Sub_00705944.Project.NeededGenTrigFile:=TrigFile;
Sub_00705944.Project.NeededGenSndVolFile:=SndVolFile;
Sub_00705944.Project.NeededGenAmbSndFile:=AmbSndFile;
Sub_00705944.Project.NeededGenInitMachineFile:=IniMachFile;
Sub_00705944.Project.NeededGenInitMachineState:=IniMachState;
Sub_00705944.Project.NeededGenGuiFile:=GuiFile;
Sub_00705944.Project.NeededGenGuiState:=GuiState;
Sub_00705944.Project.NeededGenLightName:=LightName;
Sub_00705944.Project.NeededGenCastleTypeName:=CastType;
Sub_00705944.Project.NeededGenBorder:=True;
Sub_00705944.Project.NeededGenPostGenerationState:='';
end;

{ 0x6ABBE8 }
procedure DScriptGenerateMapNeededExtBorder(const FileName,ZoneName,PresetName:AnsiString;
W,H,C,K0,K1:Integer;
SetInd:Integer;
SeasInd,WatInd:Integer;
const MapInfFile,TrigFile,SndVolFile,AmbSndFile,IniMachFile,IniMachState,GuiFile,GuiState,LightName,CastType:AnsiString;
const PostState:AnsiString;
Border:Boolean); stdcall;
begin Sub_00705944.Project.NeededGenMap:=True;
Sub_00705944.Project.NeededGenMapFile:=FileName;
Sub_00705944.Project.NeededGenZone:=ZoneName;
Sub_00705944.Project.NeededGenPreset:=PresetName;
Sub_00705944.Project.NeededGenWidth:=W;
Sub_00705944.Project.NeededGenHeight:=H;
Sub_00705944.Project.NeededGenNumCells:=C;
Sub_00705944.Project.NeededGenRandKey:=Sub_008484AC(K0, K1);
Sub_00705944.Project.NeededGenSeasonSetLibInd:=SetInd;
Sub_00705944.Project.NeededGenSeasonInd:=SeasInd;
Sub_00705944.Project.NeededGenWaterInd:=WatInd;
Sub_00705944.Project.NeededGenMapInfoFile:=MapInfFile;
Sub_00705944.Project.NeededGenTrigFile:=TrigFile;
Sub_00705944.Project.NeededGenSndVolFile:=SndVolFile;
Sub_00705944.Project.NeededGenAmbSndFile:=AmbSndFile;
Sub_00705944.Project.NeededGenInitMachineFile:=IniMachFile;
Sub_00705944.Project.NeededGenInitMachineState:=IniMachState;
Sub_00705944.Project.NeededGenGuiFile:=GuiFile;
Sub_00705944.Project.NeededGenGuiState:=GuiState;
Sub_00705944.Project.NeededGenLightName:=LightName;
Sub_00705944.Project.NeededGenCastleTypeName:=CastType;
Sub_00705944.Project.NeededGenBorder:=Border;
Sub_00705944.Project.NeededGenPostGenerationState:=PostState;
end;

{ 0x6ABDBC }
procedure DScriptGetMapNeeded(var FileName,ZoneName,PresetName:AnsiString;
var W,H,C,K0,K1,SetInd,SeasInd,WatInd:Integer;
var MapInfFile,TrigFile,SndVolFile,AmbSndFile,IniMachFile,IniMachState,GuiFile,GuiState,LightName,CastType,PostState:AnsiString;
var Border,Needed:Boolean); stdcall;
begin Needed:=Sub_00705944.Project.NeededGenMap;
FileName:=Sub_00705944.Project.NeededGenMapFile;
ZoneName:=Sub_00705944.Project.NeededGenZone;
PresetName:=Sub_00705944.Project.NeededGenPreset;
W:=Sub_00705944.Project.NeededGenWidth;
H:=Sub_00705944.Project.NeededGenHeight;
C:=Sub_00705944.Project.NeededGenNumCells;
Sub_008484D0(K0, K1, Sub_00705944.Project.NeededGenRandKey);
SetInd:=Sub_00705944.Project.NeededGenSeasonSetLibInd;
SeasInd:=Sub_00705944.Project.NeededGenSeasonInd;
WatInd:=Sub_00705944.Project.NeededGenWaterInd;
MapInfFile:=Sub_00705944.Project.NeededGenMapInfoFile;
TrigFile:=Sub_00705944.Project.NeededGenTrigFile;
SndVolFile:=Sub_00705944.Project.NeededGenSndVolFile;
AmbSndFile:=Sub_00705944.Project.NeededGenAmbSndFile;
IniMachFile:=Sub_00705944.Project.NeededGenInitMachineFile;
IniMachState:=Sub_00705944.Project.NeededGenInitMachineState;
GuiFile:=Sub_00705944.Project.NeededGenGuiFile;
GuiState:=Sub_00705944.Project.NeededGenGuiState;
LightName:=Sub_00705944.Project.NeededGenLightName;
CastType:=Sub_00705944.Project.NeededGenCastleTypeName;
Border:=Sub_00705944.Project.NeededGenBorder;
PostState:=Sub_00705944.Project.NeededGenPostGenerationState;
end;

{ 0x6ABFB0 }
procedure DScriptSetMapNeeded(FileName,ZoneName,PresetName:AnsiString;
W,H,C,K0,K1,SetInd,SeasInd,WatInd:Integer;
MapInfFile,TrigFile,SndVolFile,AmbSndFile,IniMachFile,IniMachState,GuiFile,GuiState,LightName,CastType,PostState:AnsiString;
Border,Needed:Boolean); stdcall;
begin Sub_00705944.Project.NeededGenMap:=Needed;
Sub_00705944.Project.NeededGenMapFile:=FileName;
Sub_00705944.Project.NeededGenZone:=ZoneName;
Sub_00705944.Project.NeededGenPreset:=PresetName;
Sub_00705944.Project.NeededGenWidth:=W;
Sub_00705944.Project.NeededGenHeight:=H;
Sub_00705944.Project.NeededGenNumCells:=C;
Sub_00705944.Project.NeededGenRandKey:=Sub_008484AC(K0, K1);
Sub_00705944.Project.NeededGenSeasonSetLibInd:=SetInd;
Sub_00705944.Project.NeededGenSeasonInd:=SeasInd;
Sub_00705944.Project.NeededGenWaterInd:=WatInd;
Sub_00705944.Project.NeededGenMapInfoFile:=MapInfFile;
Sub_00705944.Project.NeededGenTrigFile:=TrigFile;
Sub_00705944.Project.NeededGenSndVolFile:=SndVolFile;
Sub_00705944.Project.NeededGenAmbSndFile:=AmbSndFile;
Sub_00705944.Project.NeededGenInitMachineFile:=IniMachFile;
Sub_00705944.Project.NeededGenInitMachineState:=IniMachState;
Sub_00705944.Project.NeededGenGuiFile:=GuiFile;
Sub_00705944.Project.NeededGenGuiState:=GuiState;
Sub_00705944.Project.NeededGenLightName:=LightName;
Sub_00705944.Project.NeededGenCastleTypeName:=CastType;
Sub_00705944.Project.NeededGenBorder:=Border;
Sub_00705944.Project.NeededGenPostGenerationState:=PostState;
end;

{ 0x6AC234 }
procedure DScriptRegenerateMapNeeded();stdcall;
begin

 Sub_00705944.Project.NeededGenMap := True;
end;

{ 0x6AC244 }
procedure DScriptGenerateMapRandKey(var K0,K1:Integer); stdcall;
begin Sub_008484D0(K0, K1, Random($7FFFFFFF));
end;

{ 0x6AC264 }
procedure GetGeneratorRandomKey(var K0,K1:Integer); stdcall;
begin Sub_008484D0(K0, K1, Sub_00705944.Project.MapGen.FSeed);
end;

{ 0x6AC28C }
procedure SetGeneratorRandomKey(K0,K1:Integer); stdcall;
begin Sub_00705944.Project.MapGen.FSeed:=Sub_008484AC(K0, K1);
end;

{ 0x6AC2B4 }
procedure GetGlobalGeneratorRandomKey(var K0,K1:Integer); stdcall;
begin Sub_008484D0(K0, K1, Sub_00705944.Project.GlobalMapGen.FRandKey);
end;

{ 0x6AC2E0 }
procedure SetGlobalGeneratorRandomKey(K0,K1:Integer); stdcall;
begin Sub_00705944.Project.GlobalMapGen.FRandKey:=Sub_008484AC(K0, K1);
end;

{ 0x6AC310 }
procedure DScriptCloseQuery();stdcall;
begin

 Sub_00705944.Project.NeededClose := True;
end;

{ 0x6AC320 }
procedure DScriptSwitchApplication(const app, params: AnsiString); stdcall;
begin
  ShellExecuteA(0, 'open', PAnsiChar(app), PAnsiChar(params), nil, 1);
  Sub_00705944.Project.NeededClose := True;
end;

{ 0x6AC360 }
procedure DScriptRestartApplication();stdcall;
begin
 RestartRequested := True;
 Sub_00705944.Project.NeededClose := True;
 ;
end;

{ 0x6AC378 }
procedure DScriptRestartApplicationParam(const param: AnsiString); stdcall;
begin
  RestartRequested := True;
  RestartArguments := param;
  Sub_00705944.Project.NeededClose := True;
end;

{ 0x6AC3A4 }
function DScriptGetCurrentMapFileName: AnsiString; stdcall;
begin
  Sub_00846868(Application.ExeName, Sub_00705944.Project.FileNameGameMap, Result);
end;

{ 0x6AC400 }
function DScriptGetShadowEnabled():Boolean;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.GetRenderTree.ShadowEnable else Result:=False;
end;

{ 0x6AC424 }
procedure DScriptSetShadowEnabled(enabled:Boolean);stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.GetRenderTree.SetShadowEnable(enabled);
end;

{ 0x6AC44C }
function DScriptGetShadowMapSize():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.ShadowMap.DepthTextureWidth;
end;

{ 0x6AC468 }
procedure DScriptSetShadowMapSize(size:Integer);stdcall;
var Input0:Integer;
begin
 Input0 := size;
 begin Sub_00705944.Project.GetRenderTree.ShadowMap.SetDepthTextureWidth(Input0);Sub_00705944.Project.GetRenderTree.ShadowMap.SetDepthTextureHeight(Input0); end;
end;

{ 0x6AC4A8 }
function DScriptGetShadowMapScaleHeight():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.ShadowMap.SpaceHeightScale;
end;

{ 0x6AC4CC }
procedure DScriptSetShadowMapScaleHeight(val:Single);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.ShadowMap.SpaceHeightScale := val;
end;

{ 0x6AC4F0 }
function DScriptGetShadowMapAddHeight():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.ShadowMap.AddHeight;
end;

{ 0x6AC514 }
procedure DScriptSetShadowMapAddHeight(val:Single);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.ShadowMap.AddHeight := val;
end;

{ 0x6AC538 }
function DScriptGetShadowMapLightDepth():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.ShadowMap.LightDepth;
end;

{ 0x6AC55C }
procedure DScriptSetShadowMapLightDepth(val:Single);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.ShadowMap.LightDepth := val;
end;

{ 0x6AC580 }
procedure DScriptGetShadowMapPolygonOffset(var scale:Single;var bias:Single);stdcall;
begin
 scale := Sub_00705944.Project.GetRenderTree.ShadowMap.PolygonOffsetScale;
 bias := Sub_00705944.Project.GetRenderTree.ShadowMap.PolygonOffsetBias;
 ;
end;

{ 0x6AC5C4 }
procedure DScriptSetShadowMapPolygonOffset(scale:Single;bias:Single);stdcall;
begin
 Sub_00705944.Project.GetRenderTree.ShadowMap.PolygonOffsetScale := scale;
 Sub_00705944.Project.GetRenderTree.ShadowMap.PolygonOffsetBias := bias;
 ;
end;

{ 0x6AC604 }
procedure DScriptSetTimeSpeedFactor(Factor:Single); stdcall;
begin if Factor>0 then Sub_00705944.Project.GetEnvironment.DateTimeManager.SetSpeedFactor(Factor);
end;

{ 0x6AC638 }
function DScriptGetTimeSpeedFactor():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GetEnvironment.DateTimeManager.GetSpeedFactor;
end;

{ 0x6AC65C }
procedure DScriptGetPickPosition(var x:Single;var y:Single;var z:Single);stdcall;
begin
 x := Sub_00705944.Project.MouseRayX;
 y := Sub_00705944.Project.MouseRayY;
 z:=-(Sub_00705944.Project.MouseRayZ);
 ;
end;

{ 0x6AC6A0 }
function DScriptIsPositionInMapWorld(X,Y,Z:Single):Boolean; stdcall;
begin X:=X+Sub_00705944.Project.GetTerrain.Width div 2;
Z:=Z+Sub_00705944.Project.GetTerrain.Height div 2;
Result:=(X>=0)and(X<=Sub_00705944.Project.GetTerrain.Width)and(Z>=0)and(Z<=Sub_00705944.Project.GetTerrain.Height);
end;

{ 0x6AC754 }
function DScriptGetCurrentTime():Single;stdcall;
label Missing;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Result:=Sub_00705944.Project.Cadencer.CurrentTime;
 Missing:
 ;
end;

{ 0x6AC778 }
function DScriptGetTotalTime:Single; stdcall;
begin if Sub_00705944.Project<>nil then if Sub_00705944.Project.RecordManager.FField0328=1 then Result:=PDouble(@Sub_00705944.Project.RecordManager.FField0604)^/Sub_00872CE4.GetNormalSpeedFactor else Result:=Sub_00705944.Project.RecordManager.FField0680/Sub_00872CE4.GetNormalSpeedFactor;
end;

{ 0x6AC7F4 }
function DScriptGetGameTime:Single; stdcall;
begin if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.RecordManager.FField0680/Sub_00872CE4.GetNormalSpeedFactor;
end;

{ 0x6AC830 }
procedure DScriptSetGameTime(Value:Single); stdcall;
begin if Sub_00705944.Project<>nil then Sub_00705944.Project.RecordManager.FField0680:=Value*Sub_00872CE4.GetNormalSpeedFactor;
end;

{ 0x6AC864 }
function DScriptGetRealTime():Single;stdcall;
begin
 Result:=SysUtils.Time;
end;

{ 0x6AC874 }
function DScriptGetSeasonType():Integer;stdcall;
begin

 if Sub_00705944.Project.Map.FSeasonSet<>nil then Result:=Sub_00705944.Project.Map.FSeasonSet.FSeasonIndex else Result:=0;
end;

{ 0x6AC89C }
procedure DScriptSetSeasonType(Index:Integer); stdcall;
var
  OldSeason: Byte;
  Season: Byte;
begin if Sub_00705944.Project.Map.FSeasonSet<>nil then begin OldSeason:=Sub_00705944.Project.Map.FSeasonSet.FSeasonIndex;
Season:=Byte(Index);
if Season<>OldSeason then begin Sub_00705944.Project.Map.FSeasonSet.SetDefaultIndex(Season);
Sub_00705944.Project.Map.SetSeasonSet(Sub_00705944.Project.Map.FSeasonSet);
end;
end;
end;

{ 0x6AC904 }
procedure DScriptPlayerSwitchToByHandle(plhandle:Integer;const state:AnsiString);stdcall;
var Obj: TXPlayer;
begin
 Obj := PlayerOf(plhandle);
 if Obj<>nil then Obj.Sub_0078F664(state);
end;

{ 0x6AC924 }
procedure DScriptProjectLoadLodActor(const lodactorname:AnsiString);stdcall;
label Missing;
var Value0: TXLODActorLibItem;
begin
 Value0 := TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Sub_00567E5C(lodactorname);
 if (Value0=nil) then goto Missing;
 Value0.SetLODActorLoaded(True);
 Missing:
 ;
end;

{ 0x6AC950 }
procedure DScriptProjectLoadLodActorsAndMaterials(const RaceName,Base:AnsiString); stdcall;
var
  Race: TXRace;
  Entry: TXObjectItem;
  Material: TOSWLibMaterial;
  I: Integer;
  J: Integer;
begin Race:=Sub_00705944.Project.GetRaces.Sub_00572DF0(RaceName);
if Race<>nil then begin Entry:=Race.ObjectCollection.Sub_00573F58(Base);
if Entry<>nil then begin Entry.SetLODActorLoaded(True);
if Entry.GetProperties.FMaterialProperty<>nil then for I:=0 to Entry.GetProperties.FMaterialProperty.GetMeshMaterialsCount-1 do for J:=0 to Entry.GetProperties.FMaterialProperty.Sub_0083F060(I).GetUseableMaterials.Count-1 do begin Material:=Entry.GetLODActor.Material.MaterialLibrary.Sub_004F20B4(Entry.GetProperties.FMaterialProperty.Sub_0083F060(I).GetUseableMaterials[J]);
if Material<>nil then Material.Requested := True;
end;
end;
end;
end;

{ 0x6ACA88 }
procedure DScriptProjectLoadDecalMaterial(const libmat:AnsiString);stdcall;
label Missing;
var Value0: Pointer;
begin
 Value0 := TXDecalCollection(Sub_00705944.Project.Resource.FDecalCollection).MaterialLibraryInterface.Sub_00870B20(libmat);
 if (Value0=nil) then goto Missing;
 TOSWLibMaterial(Value0).Requested := True;
 Missing:
 ;
end;

{ 0x6ACAB4 }
procedure DScriptProjectLoadPFXMaterial(const Name:AnsiString); stdcall;
var
  I: Integer;
  Material: TOSWLibMaterial;
begin if Name=''then for I:=0 to Sub_00705944.Project.Resource.FPFXMaterialLibrary.GetCountMaterials-1 do Sub_00705944.Project.Resource.FPFXMaterialLibrary.MaterialLibrary.Materials.Sub_004F0BE4(I).Requested := True else begin Material:=Sub_00705944.Project.Resource.FPFXMaterialLibrary.Sub_00870B20(Name);
if Material<>nil then Material.Requested := True;
end;
end;

{ 0x6ACB34 }
procedure DScriptSetCurrentScenarioName(const name:AnsiString);stdcall;
var Obj: TXPlayers;
begin
 Obj := PlayersOf;
 if Obj<>nil then Sub_007A4C00(PlayersOf.FScenarios, name);
end;

{ 0x6ACB60 }
procedure DScriptSetCurrentScenarioIndex(index:Integer);stdcall;
var Obj: TXPlayers;
begin
 Obj := PlayersOf;
 if Obj<>nil then Sub_007A4BBC(PlayersOf.FScenarios, index);
end;

{ 0x6ACB8C }
procedure DScriptBeginPlayingCurrentScenario();stdcall;
var Obj: TXPlayers;Target1: Pointer;
begin
 Obj := PlayersOf;
 if Obj<>nil then begin Target1:=Sub_007A4B94(PlayersOf.FScenarios);if Target1<>nil then begin Sub_007A4B94(PlayersOf.FScenarios).Sub_007A4A74; end; end;
end;

{ 0x6ACBC8 }
procedure DScriptEndPlayingCurrentScenario();stdcall;
var Obj: TXPlayers;Target1: Pointer;
begin
 Obj := PlayersOf;
 if Obj<>nil then begin Target1:=Sub_007A4B94(PlayersOf.FScenarios);if Target1<>nil then begin Sub_007A4B94(PlayersOf.FScenarios).Sub_007A4A88; end; end;
end;

{ 0x6ACC04 }
procedure DScriptPlayCurrentScenarioImmediately; stdcall;
begin
  Sub_00705944.F6C := True;
  if (PlayersOf <> nil) and (Sub_007A4B94(PlayersOf.FScenarios) <> nil) then
    Sub_007A4B94(PlayersOf.FScenarios).Sub_007A4A90;
  Sub_00705944.F6C := False;
end;

{ 0x6ACC54 }
function DScriptIsPlayingCurrentScenarioImmediately():Boolean;stdcall;
begin

 Result:=Sub_00705944.F6C;
end;

{ 0x6ACC60 }
procedure DScriptDestroyEditManagerPickedObjects();stdcall;
begin

 Sub_00705944.Project.EditManager.Field164.Sub_0075E49C;
end;

{ 0x6ACC78 }
procedure DScriptDestroyGameManagerPickedObjects();stdcall;
begin

 Sub_00705944.Project.GameManager.FPickedObjects.Sub_0075E49C;
end;

{ 0x6ACC90 }
procedure DScriptSetProgressingPauseMode(value:Boolean);stdcall;
begin

 Sub_00705944.Project.SetProgressPauseMode(value);
end;

{ 0x6ACCA8 }
function DScriptGetProgressingPauseMode():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GetProgressPauseMode;
end;

{ 0x6ACCB8 }
function DScriptSetProjectOptionAsInteger(const aoption:AnsiString;avalue:Integer):Boolean;stdcall;
var Text1:AnsiString;Value1:Boolean;
begin
 Text1 := IntToStr(avalue);
 Value1 := DScriptSetProjectOptionAsString(aoption, Text1);
 Result:=Value1;
 ;
end;

{ 0x6ACD0C }
function DScriptSetProjectOptionAsBoolean(const aoption:AnsiString;avalue:Boolean):Boolean;stdcall;
var Text1:AnsiString;Value1:Boolean;
begin
 Text1 := BoolToStr(avalue, False);
 Value1 := DScriptSetProjectOptionAsString(aoption, Text1);
 Result:=Value1;
 ;
end;

{ 0x6ACD64 }
function DScriptSetProjectOptionAsFloat(const aoption: AnsiString; const avalue: Single): Boolean; stdcall;
var
  S: AnsiString;
begin
  S := Sub_0089A60C(avalue);
  Result := DScriptSetProjectOptionAsString(aoption, S);
end;

{ 0x6ACDC0 }
function DScriptGetProjectOptionAsInteger(const aoption: AnsiString): Integer; stdcall;
var
  S: AnsiString;
begin
  S := DScriptGetProjectOptionAsString(aoption);
  Result := D7StrToIntDef(S, -1);
end;

{ 0x6ACE14 }
function DScriptGetProjectOptionAsBoolean(const aoption: AnsiString): Boolean; stdcall;
var
  S: AnsiString;
begin
  S := DScriptGetProjectOptionAsString(aoption);
  Result := StrToBoolDef(S, False);
end;

{ 0x6ACE68 }
function DScriptGetProjectOptionAsFloat(const aoption: AnsiString): Single; stdcall;
var
  S: AnsiString;
begin
  S := DScriptGetProjectOptionAsString(aoption);
  Result := Sub_0089A5D4(S, -1.0);
end;

{ the options of the engine the scripts read and set by name (0x6ACECC, 0x6ADA80 test them in this order) }
const
  cProjectOptionNames: array[0..30] of AnsiString = (
    'ShaderType', 'HDRType', 'DOFEnable', 'SSAOEnable', 'FXAAEnable', 'AntiAliasing', 'VSyncMode',
    'WaterReflection', 'TextureFilteringQuality', 'DDSDetailLevel', 'ShadowMapEnabled', 'ShadowMap',
    'HorizonRenderEnabled', 'TerrainBordersEnabled', 'TerrainBordersVisible', 'PFX', 'CoverEnabled',
    'CoverPPLEnabled', 'SelfShadowingTerrain', 'svgMusic', 'svgAmbient', 'svgSFX', 'svgVoice', 'svgInterface',
    'Sound.Master', 'qual.tiles', 'qual.declas', 'qual.materials', 'qual.geometry', 'qual.grass',
    'UseMultithreadedMode');

{ the index of an option name (case-insensitive, as the game compares them), -1 for an unknown one }
function ProjectOptionIndex(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  for I := 0 to High(cProjectOptionNames) do
    if SameText(Name, cProjectOptionNames[I]) then
      Exit(I);
  Result := -1;
end;

{ the names of the enumerated project options (the game's tables 0x8F4D04, 0x8F4D1C, 0x8FAB7C, 0x8F59B0) }
const
  cOptAntiAliasing: array[0..5] of AnsiString = ('aaDefault', 'aaNone', 'aa2x', 'aa2xHQ', 'aa4x', 'aa4xHQ');
  cOptVSyncMode: array[0..1] of AnsiString = ('vsmSync', 'vsmNoSync');
  cOptWaterReflection: array[0..3] of AnsiString = ('wrmLow', 'wrmMedium', 'wrmHigh', 'wrmUltra');
  cOptTextureFiltering: array[0..5] of AnsiString = ('tfNone', 'tfIsotropic', 'tfAnisotropic', 'tfAnisotropic4x',
    'tfAnisotropic8x', 'tfAnisotropic16x');

{ 0x6ACECC: sets the option of the engine named by the scripts (the settings menu). The result is True only when
  a quality file name (qual.*) changes. PORT: written from the game binary; the port had no body, so the
  settings menu showed empty values and applied none (test port/tests/TestScriptFunctions.pas). }
function DScriptSetProjectOptionAsString(const Name, Value: AnsiString): Boolean; stdcall;
var
  P: TXProject;
  RT: TXRenderTree;
  B: Byte;

  function Sound: TOSWSoundManager;
  begin
    Result := P.SoundManager.GetActiveManager;
  end;

begin
  Result := False;
  P := Sub_00705944.Project;
  RT := P.GetRenderTree;
  case ProjectOptionIndex(Name) of
    0: { ShaderType }
      RT.ShadowMap.LightShader.SetShaderLevel(Sub_00858A40(Value));
    1: { HDRType }
      RT.SetHDRType(TXHDRType(Sub_005DA9FC(Value)));
    2: { DOFEnable }
      RT.DOFEnable := StrToBoolDef(Value, True);
    3: { SSAOEnable }
      RT.SSAOEnable := StrToBoolDef(Value, True);
    4: { FXAAEnable }
      RT.FXAAEnable := StrToBoolDef(Value, True);
    5: { AntiAliasing }
      P.SetAntiAliasing(TOSWAntiAliasing(Sub_00895358(cOptAntiAliasing, Value, Ord(P.GetAntiAliasing))));
    6: { VSyncMode }
      P.Viewer.SetVSyncMode(TVSyncMode(Sub_00895358(cOptVSyncMode, Value, Ord(P.Viewer.GetVSyncMode) and $7F)));
    7: { WaterReflection }
    begin
      P.Map.FWaterManager.Sub_00851D04(Sub_00895358(cOptWaterReflection, Value, P.Map.FWaterManager.FField04));
      RT.Terrain.HeightField.CacheDirty := True;
    end;
    8: { TextureFilteringQuality }
    begin
      B := Sub_00895358(cOptTextureFiltering, Value, Ord(P.Viewer.GetTextureFilteringQuality) and $7F);
      if Ord(P.Viewer.GetTextureFilteringQuality) <> B then
      begin
        P.Viewer.SetTextureFilteringQuality(TOSWTextureFilteringQuality(B));
        P.Resource.Sub_00754088(True);
      end;
    end;
    9: { DDSDetailLevel }
    begin
      B := D7StrToIntDef(Value, DDS.Sub_0088D8F0);
      if DDS.Sub_0088D8F0 <> B then
      begin
        DDS.Sub_0088D8E8(B);
        P.Resource.Sub_00754088(True);
      end;
    end;
    10: { ShadowMapEnabled }
      RT.SetShadowEnable(StrToBoolDef(Value, True));
    11: { ShadowMap }
    begin
      RT.ShadowMap.SetDepthTextureWidth(D7StrToIntDef(Value, 1024));
      RT.ShadowMap.SetDepthTextureHeight(D7StrToIntDef(Value, 1024));
    end;
    12: { HorizonRenderEnabled }
    begin
      RT.HorizonRender.Enabled := StrToBoolDef(Value, True);
      if RT.HorizonRender.Enabled then
        RT.HorizonRender.Sub_00778268;
    end;
    13: { TerrainBordersEnabled }
      RT.TerrainBorders.SetEnabled(StrToBoolDef(Value, True));
    14: { TerrainBordersVisible }
      RT.TerrainBorders.SetVisible(StrToBoolDef(Value, True));
    15: { PFX }
      P.Resource.FPFXCollection.Enabled := StrToBoolDef(Value, True);
    16: { CoverEnabled }
      RT.Terrain.HeightField.Flag180 := StrToBoolDef(Value, True);
    17: { CoverPPLEnabled }
      RT.Terrain.HeightField.Flag181 := StrToBoolDef(Value, True);
    18: { SelfShadowingTerrain }
      RT.Terrain.HeightField.Flag184 := StrToBoolDef(Value, False);
    19: { svgMusic }
    begin
      if Sound <> nil then Sound.Sub_005157E4(Sub_0089A5D4(Value, 0));
    end;
    20: { svgAmbient }
    begin
      if Sound <> nil then Sound.Sub_005157A0(Sub_0089A5D4(Value, 0));
    end;
    21: { svgSFX }
    begin
      if Sound <> nil then Sound.Sub_00515828(Sub_0089A5D4(Value, 0));
    end;
    22: { svgVoice }
    begin
      if Sound <> nil then Sound.Sub_0051586C(Sub_0089A5D4(Value, 0));
    end;
    23: { svgInterface }
    begin
      if Sound <> nil then Sound.Sub_0051572C(Sub_0089A5D4(Value, 0));
    end;
    24: { Sound.Master }
    begin
      if Sound <> nil then Sound.Sub_00515CB4(Sub_0089A5D4(Value, 0));
    end;
    25: { qual.tiles }
    begin
      Result := not SameText(P.Resource.FTileBlocksLibMatFileName, Value);
      P.Resource.SetTileBlocksLibMatFileName(Value);
    end;
    26: { qual.declas }
    begin
      Result := not SameText(P.Resource.FDecalCollectionMaterialFileName, Value);
      P.Resource.SetDecalCollectionMaterialFileName(Value);
    end;
    27: { qual.materials }
    begin
      Result := not SameText(P.Resource.FMaterialLibraryInterfaceCollectionFileName, Value);
      P.Resource.SetMaterialLibraryInterfaceCollectionFileName(Value);
    end;
    28: { qual.geometry }
    begin
      Result := not SameText(P.Resource.FLODActorLibraryFileName, Value);
      P.Resource.SetLODActorLibraryFileName(Value);
    end;
    29: { qual.grass }
    begin
      Result := not SameText(P.Resource.FCoverManagerFileName, Value);
      P.Resource.SetCoverManagerFileName(Value);
    end;
    30: { UseMultithreadedMode }
      P.SetUseMultithreadedMode(StrToBoolDef(Value, True));
  end;
end;

{ 0x6ADA80: the option of the engine named by the scripts, as text ('' for an unknown name); booleans as
  BoolToStr(B, False). PORT: written from the game binary (see the setter above). }
function DScriptGetProjectOptionAsString(const Name: AnsiString): AnsiString; stdcall;
var
  P: TXProject;
  RT: TXRenderTree;

  function Sound: TOSWSoundManager;
  begin
    Result := P.SoundManager.GetActiveManager;
  end;

begin
  Result := '';
  P := Sub_00705944.Project;
  RT := P.GetRenderTree;
  case ProjectOptionIndex(Name) of
    0: { ShaderType }
      Result := Sub_00858A24(RT.ShadowMap.LightShader.ShaderLevel);
    12: { HorizonRenderEnabled }
      Result := BoolToStr(RT.HorizonRender.Enabled, False);
    13: { TerrainBordersEnabled }
      Result := BoolToStr(RT.TerrainBorders.Enabled, False);
    14: { TerrainBordersVisible }
      Result := BoolToStr(RT.TerrainBorders.Visible, False);
    1: { HDRType }
      Result := Sub_005DA9DC(Ord(RT.HDRType));
    2: { DOFEnable }
      Result := BoolToStr(RT.DOFEnable, False);
    3: { SSAOEnable }
      Result := BoolToStr(RT.SSAOEnable, False);
    4: { FXAAEnable }
      Result := BoolToStr(RT.FXAAEnable, False);
    5: { AntiAliasing }
      Result := cOptAntiAliasing[Ord(P.GetAntiAliasing)];
    6: { VSyncMode }
      Result := cOptVSyncMode[Ord(P.Viewer.GetVSyncMode)];
    7: { WaterReflection }
      Result := cOptWaterReflection[P.Map.FWaterManager.FField04];
    8: { TextureFilteringQuality }
      Result := cOptTextureFiltering[Ord(P.Viewer.GetTextureFilteringQuality)];
    9: { DDSDetailLevel }
      Result := IntToStr(DDS.Sub_0088D8F0);
    10: { ShadowMapEnabled }
      Result := BoolToStr(RT.ShadowEnable, False);
    11: { ShadowMap }
      Result := IntToStr(RT.ShadowMap.DepthTextureWidth);
    15: { PFX }
      Result := BoolToStr(P.Resource.FPFXCollection.Enabled, False);
    16: { CoverEnabled }
      Result := BoolToStr(RT.Terrain.HeightField.Flag180, False);
    17: { CoverPPLEnabled }
      Result := BoolToStr(RT.Terrain.HeightField.Flag181, False);
    18: { SelfShadowingTerrain }
      Result := BoolToStr(RT.Terrain.HeightField.Flag184, False);
    19: { svgMusic }
    begin
      if Sound <> nil then Result := Sub_0089A60C(Sound.Sub_0051577C);
    end;
    20: { svgAmbient }
    begin
      if Sound <> nil then Result := Sub_0089A60C(Sound.Sub_00515770);
    end;
    21: { svgSFX }
    begin
      if Sound <> nil then Result := Sub_0089A60C(Sound.Sub_00515788);
    end;
    22: { svgVoice }
    begin
      if Sound <> nil then Result := Sub_0089A60C(Sound.Sub_00515794);
    end;
    23: { svgInterface }
    begin
      if Sound <> nil then Result := Sub_0089A60C(Sound.Sub_00515720);
    end;
    24: { Sound.Master }
    begin
      if Sound <> nil then Result := Sub_0089A60C(Sound.FMasterVolume);
    end;
    25: { qual.tiles }
      Result := P.Resource.FTileBlocksLibMatFileName;
    26: { qual.declas }
      Result := P.Resource.FDecalCollectionMaterialFileName;
    27: { qual.materials }
      Result := P.Resource.FMaterialLibraryInterfaceCollectionFileName;
    28: { qual.geometry }
      Result := P.Resource.FLODActorLibraryFileName;
    29: { qual.grass }
      Result := P.Resource.FCoverManagerFileName;
    30: { UseMultithreadedMode }
      Result := BoolToStr(P.UseMultithreadedMode, False);
  end;
end;

{ 0x6AE450 }
procedure DScriptProjectSaveOptions();stdcall;
begin

 Sub_00705944.Project.Sub_007110D0;
end;

{ 0x6AE460 }
procedure DScriptGameManagerCancelBrush; stdcall;
begin
  if DScriptGameManagerIsBrushMode then
    Sub_00705944.Project.GameManager.GetStretchBrush.Sub_00795CCC(True);
  Sub_00705944.Project.GameManager.Sub_00742890(True);
end;

{ 0x6AE494 }
function DScriptGameManagerIsStretchBrushMode():Boolean;stdcall;
label Missing,Branch1;
var Value0:Boolean;Value1:Boolean;
begin
 Value0 := Sub_00705944.Project.GameManager.Sub_007415A0(Byte(2));
 if not (Value0) then goto Missing;
 Value1 := Sub_00705944.Project.GameManager.Sub_00742A48;
 if (Value1) then goto Branch1;
 Missing:
 Result:=False;
 Exit;
 Branch1:
 Result:=Boolean(Byte(1));
 ;
end;

{ 0x6AE4C4 }
function DScriptGameManagerIsBrushMode():Boolean;stdcall;
label Missing;
var Value0:Boolean;Value1:Boolean;
begin
 Value0 := Sub_00705944.Project.GameManager.Sub_007415A0(Byte(2));
 if (Value0) then goto Missing;
 Value1 := Sub_00705944.Project.GameManager.Sub_007415A0(Byte(1));
 if (Value1) then goto Missing;
 Result:=False;
 Exit;
 Missing:
 Result:=Boolean(Byte(1));
 ;
end;

{ 0x6AE4F8 }
procedure DScriptGameManagerStartBrush();stdcall;
begin
 Sub_00705944.Project.GameManager.SetUseTargetBrush(False);
 Sub_00742688(Sub_00705944.Project.GameManager);
 ;
end;

{ 0x6AE51C }
procedure DScriptSetGameManagerStretchTargetMode(btargetmode:Boolean);stdcall;
begin

 Sub_00705944.Project.GameManager.SetUseTargetBrush(btargetmode);
end;

{ 0x6AE538 }
procedure DScriptGameManagerStartSelection(const smode:AnsiString);stdcall;
begin
 Sub_00742518(Sub_00705944.Project.GameManager, Sub_00846F5C(smode));
 ;
end;

{ 0x6AE55C }
procedure DScriptGameManagerCancelSelection();stdcall;
begin
 Sub_00705944.Project.GameManager.Sub_00742628(True);
 ;
end;

{ 0x6AE570 }
function DScriptGameManagerIsSelectionMode():Boolean;stdcall;
begin
 Result:=Sub_00705944.Project.GameManager.Sub_007415A0(Byte(3));
 ;
end;

{ 0x6AE584 }
procedure DScriptGameManagerBeginSelection();stdcall;
begin

 Sub_00705944.Project.GameManager.Sub_007425E0;
end;

{ 0x6AE598 }
procedure DScriptGameManagerEndSelection();stdcall;
begin

 Sub_00705944.Project.GameManager.Sub_00742600;
end;

{ 0x6AE5AC }
function DScriptGetGameManagerPickingMode():AnsiString;stdcall;
begin
 Result:=Sub_00846F3C(Sub_00705944.Project.GameManager.FField0600);
 ;
end;

{ 0x6AE5CC }
function DScriptGetGameManagerRestrictSelection():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GameManager.FRestrictSelection;
end;

{ 0x6AE5E0 }
procedure DScriptSetGameManagerRestrictSelection(value:Boolean);stdcall;
begin

 Sub_00705944.Project.GameManager.FRestrictSelection := value;
end;

{ 0x6AE5FC }
function DScriptGetGameManagerSelectionUseStep():Boolean;stdcall;
begin

 Result:=TXSelectionBrush(Sub_00705944.Project.GetRenderTree.SelectionBrush).FFollowTerrain;
end;

{ 0x6AE618 }
procedure DScriptSetGameManagerSelectionUseStep(value:Boolean);stdcall;
begin

 TXSelectionBrush(Sub_00705944.Project.GetRenderTree.SelectionBrush).FFollowTerrain := value;
end;

{ 0x6AE63C }
function DScriptGetLocaleTableFileName():AnsiString;stdcall;
begin
 Result:=Sub_00705944.Project.Resource.GetLocaleTableFileName;
 ;
end;

{ 0x6AE658 }
procedure DScriptSetLocaleTableFileName(const val:AnsiString);stdcall;
begin

 Sub_00705944.Project.Resource.SetLocaleTableFileName(val);
end;

{ 0x6AE674 }
function DScriptGetLocaleTableListFileName():AnsiString;stdcall;
begin
 Result:=Sub_00705944.Project.Resource.GetLocaleTableListFileName;
 ;
end;

{ 0x6AE690 }
procedure DScriptSetLocaleTableListFileName(const val:AnsiString);stdcall;
begin

 Sub_00705944.Project.Resource.SetLocaleTableListFileName(val);
end;

{ 0x6AE6AC }
function DScriptGetLocaleTableItem(const skey:AnsiString):AnsiString;stdcall;
begin
 Result:=Sub_005DDBE8(Sub_00705944.Project.Resource.FLocaleTable, skey);
 ;
end;

{ 0x6AE6D0 }
function DScriptGetLocaleTableListItemByIndex(Index:Integer;
const Key:AnsiString):AnsiString; stdcall;
begin Result:=TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Sub_005DE18C(Index, Key, TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Field10);
end;

{ 0x6AE70C }
function DScriptGetLocaleTableListItemByID(const Id,Key:AnsiString):AnsiString; stdcall;
begin Result:=TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Sub_005DE22C(Id, Key, TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Field10);
end;

{ 0x6AE748 }
function DScriptGetLocaleTableListUseTags():Boolean;stdcall;
begin

 Result:=TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Field10;
end;

{ 0x6AE760 }
procedure DScriptSetLocaleTableListUseTags(val:Boolean);stdcall;
begin

 TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Field10 := val;
end;

{ 0x6AE780 }
function DScriptCountLocaleTableList():Integer;stdcall;
begin

 Result:=TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Sub_005DE0BC;
end;

{ 0x6AE798 }
function DScriptAddLocaleTableList(const id:AnsiString;const filename:AnsiString):Integer;stdcall;
var Owner0: Integer;
begin
 Owner0 := TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Sub_005DE0BC;
 Sub_005DDFD0(TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList), id, filename);
 Result:=Owner0;
 ;
end;

{ 0x6AE7D8 }
procedure DScriptDeleteLocaleTableList(ind:Integer);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0 := ind;
 if (Input0<0) then goto Missing;
 if (Input0>=Sub_005DE0BC(TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList))) then goto Missing;
 Sub_005DE0B0(TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList), Input0);
 Missing:
 ;
end;

{ 0x6AE81C }
function DScriptIndexOfLocaleTableList(const id:AnsiString):Integer;stdcall;
begin

 Result:=Sub_005DE0D0(TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList), id);
end;

{ 0x6AE83C }
function DScriptIndexOfLocaleTableListByFile(const filename:AnsiString):Integer;stdcall;
begin

 Result:=Sub_005DE124(TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList), filename);
end;

{ 0x6AE85C }
procedure DScriptSaveLocaleTableList(Index:Integer;
const FileName:AnsiString); stdcall;
var
  Name: AnsiString;
begin if(Index>=0)and(Index<TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Sub_005DE0BC)then begin if FileName=''then Name:=TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Sub_005DE178(Index).FFileName else Name:=FileName;
if Name<>''then if SameText(Sub_008467EC(Name), 'txt')then TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Sub_005DE178(Index).Sub_005DDDB0(Name)else if SameText(Sub_008467EC(Name), 'csv')then TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Sub_005DE178(Index).Sub_005DDB8C(Name, True)else TXLocaleTableList(Sub_00705944.Project.Resource.FLocaleTableList).Sub_005DE178(Index).Sub_005DDAC8(Name);
end;
end;

{ 0x6AE9BC }
function DScriptGetCurrentGameMapType():Integer;stdcall;
begin

 Result:=Ord(Sub_00705944.Project.GameMapType);
end;

{ 0x6AE9CC }
procedure DScriptSetCurrentGameMapType(val:Integer);stdcall;
begin

 Sub_00705944.Project.GameMapType := TXGameMapType(Byte(val));
end;

{ 0x6AE9E4 }
procedure DScriptImportSnapShotToCurrentMap(const sfile: AnsiString); stdcall;
begin
  try
    if Sub_004C3618(sfile) then
      Sub_00705944.Project.SnapShotBitmap.LoadFromFile(sfile);
  except
  end;
end;

{ 0x6AEA38 }
procedure DScriptExprotSnapShotFromCurrentMap(const sfile: AnsiString); stdcall;
var
  Dir: AnsiString;
begin
  try
    Dir := ExtractFilePath(sfile);
    Sub_004C322C(Dir);
    Sub_00705944.Project.SnapShotBitmap.SaveToFile(sfile);
  except
  end;
end;

{ 0x6AEAC0 }
function DScriptGetAvailableResolutionsToActiveParser(Widescreen: Boolean; MinWidth, MinHeight: Integer): Boolean; stdcall;
const
  { Extended constants of the original (0x6AED14 / 0x6AED2C / 0x6AED20) }
  cRatio169: Extended = 16 / 9;
  cRatio1610: Extended = 1.6;
  cRatioEps: Extended = 0.01;
var
  I: Integer;
  Node: TOSWParserStruct;
  Accept: Boolean;
begin
  Result := False;
  if Sub_00705944.F74 <> nil then
  begin
    Sub_00705944.F74.Sub_00895878;
    Sub_0057A700;
    for I := 1 to vNumberVideoModes - 1 do
    begin
      if (vVideoModes[I].ColorDepth <> 32) or (vVideoModes[I].Width < MinWidth) or
        (vVideoModes[I].Height < MinHeight) then
        Continue;
      if Widescreen then
        Accept := (cRatioEps >= Abs(vVideoModes[I].Width / vVideoModes[I].Height - cRatio169)) or
          (cRatioEps >= Abs(vVideoModes[I].Width / vVideoModes[I].Height - cRatio1610))
      else
        Accept := NotTrue(cRatioEps > Abs(vVideoModes[I].Width / vVideoModes[I].Height - cRatio169)) and
          NotTrue(cRatioEps > Abs(vVideoModes[I].Width / vVideoModes[I].Height - cRatio1610));
      if not Accept then
        Continue;
      Node := Sub_00705944.F74.Sub_00895430('*');
      Node.Sub_008970B0('index', I);
      Node.Sub_008970B0('Width', vVideoModes[I].Width);
      Node.Sub_008970B0('Height', vVideoModes[I].Height);
      Node.Sub_008970B0('ColorDepth', vVideoModes[I].ColorDepth);
      Node.Sub_008970B0('MaxFrequency', vVideoModes[I].MaxFrequency);
      Node.Sub_008971C4('Description', vVideoModes[I].Description);
      if (Screen.Width = vVideoModes[I].Width) and (Screen.Height = vVideoModes[I].Height) then
        Node.Sub_00896E90('Default', True);
    end;
    Result := True;
  end;
end;

{ 0x6AEDC4 }
procedure DScriptSetFullScreenMode(amode:Integer);stdcall;
begin

 Sub_0057B1C4(Sub_00705944.Project.Viewer.FullScreenViewer, amode);
end;

{ 0x6AEDE4 }
function DScriptGetCurrentResolutionMode():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.Viewer.FullScreenViewer.ScreenMode;
end;

{ 0x6AEDFC }
procedure DScriptSetDisplayMode(const Value:AnsiString); stdcall;
var
  Mode: Byte;
begin Mode:=Sub_00895358(G008F5E90, Value, Ord(Sub_00705944.Project.Resource.FDisplayMode));
Sub_00705944.Project.Sub_00717B9C(Mode);
end;

{ 0x6AEE3C }
function DScriptGetDisplayMode:AnsiString; stdcall;
begin Result:=G008F5E90[Ord(Sub_00705944.Project.Resource.FDisplayMode)];
end;

{ 0x6AEE68 }
procedure DScriptCleanRecordManager();stdcall;
begin

 Sub_00705944.Project.RecordManager.Sub_00735BF0;
end;

{ 0x6AEE7C }
procedure DScriptClearRecordManager();stdcall;
begin

 Sub_00705944.Project.RecordManager.FField0684.Sub_0089E1A0;
end;

{ 0x6AEE94 }
procedure DScriptEnvironmentLoadLensFlareFromFile(const afile:AnsiString);stdcall;
begin

 Sub_00705944.Project.GetEnvironment.Sub_0059EA68(afile);
end;

{ 0x6AEEB0 }
procedure DScriptEnvironmentSetSkyDomeMaterial(const amatname:AnsiString);stdcall;
begin

 Sub_00705944.Project.GetEnvironment.SkyDome.Material.SetLibMaterialName(amatname);
end;

{ 0x6AEED8 }
function DScriptEnvironmentGetSkyDomeMaterial():AnsiString;stdcall;
begin

 Result:=Sub_00705944.Project.GetEnvironment.SkyDome.Material.LibMaterialName;
end;

{ 0x6AEF04 }
procedure DScriptEnvironmentSetFogDensity(avalue:Single);stdcall;
begin

 Sub_00705944.Project.GetEnvironment.CloudsBlock.FogDensity := avalue;
end;

{ 0x6AEF28 }
function DScriptGetCurrentAIRegionHandle:Integer; stdcall;
begin if AIRegionMgr.CurrentAIRegion<>nil then Result:=Integer(AIRegionMgr.CurrentAIRegion)else Result:=0;
end;

{ 0x6AEF4C }
procedure DScriptSetAIRegionNameByHandle(reghnd:Integer;name:AnsiString);stdcall;
label Missing;
var Owner0: TXAIRegion;
begin
 Owner0 := AIRegionOf(reghnd);
 if Owner0<>nil then begin
 Owner0.Name := name;
 end;
 Missing:
 ;
end;

{ 0x6AEFA8 }
function DScriptGetAIRegionNameByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.Name else Result:='';
end;

{ 0x6AEFDC }
function DScriptGetAIRegionHandleByName(const name:AnsiString):Integer;stdcall;
begin

 Result:=Integer(PtrInt(AIRegionMgr.AIRegions.Sub_00768E04(name)));
end;

{ 0x6AEFF8 }
function DScriptGetAIRegionHandleByIndex(index:Integer):Integer;stdcall;
begin

 Result:=Integer(PtrInt(AIRegionMgr.AIRegions.Sub_00768D30(index)));
end;

{ 0x6AF014 }
function DScriptGetAIRegionIndexByHandle(reghnd:Integer):Integer;stdcall;
label Missing,Branch1;
var Value0: TXAIRegion;
begin
 Value0 := AIRegionOf(reghnd);
 if (Value0=nil) then goto Missing;
 Result:=TCollectionItem(Value0).Index;
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ 0x6AF038 }
function DScriptCreateAIRegion(const name:AnsiString):Integer;stdcall;
var Owner0: TXAIRegion;
begin
 Owner0 := AIRegionMgr.AIRegions.Sub_00768DEC;
 Owner0.Name:=name;
 Result:=Integer(PtrInt(Owner0));
 ;
end;

{ 0x6AF064 }
function DScriptGetAIRegionEnabledByHandle(reghnd:Integer):Boolean;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.Enabled else Result:=False;
end;

{ 0x6AF084 }
procedure DScriptSetAIRegionEnabledByHandle(reghnd:Integer;enabled:Boolean);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.Enabled := enabled;
end;

{ 0x6AF0A4 }
function DScriptGetAIRegionCountOfGroupsByHandle(reghnd:Integer):Integer;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.Sub_007680CC else Result:=0;
end;

{ 0x6AF0C8 }
function DScriptGetAIRegionGRHandleByGroupIndexByHandle(reghnd:Integer;groupindex:Integer):Integer;stdcall;
label Missing,Branch1,Branch2,Branch3;
var Value0: TXAIRegion;Selected1: TXGroup;Selected2: Integer;
begin
 Value0 := AIRegionOf(reghnd);
 if (Value0=nil) then goto Missing;
 Selected1 := Sub_00766CFC(Value0, groupindex);
 goto Branch1;
 Missing:
 Selected1 := nil;
 Branch1:
 if (Selected1=nil) then goto Branch2;
 Selected2 := Selected1.Sub_007B03C0;
 Result:=Integer(Selected2);
 goto Branch3;
 Branch2:
 Selected2 := 0;
 Result:=Integer(Selected2);
 Branch3:
 ;
end;

{ 0x6AF0FC }
function DScriptGetAIRegionCountOfGameObjectsByHandle(reghnd:Integer):Integer;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.Sub_00767FF0 else Result:=0;
end;

{ 0x6AF120 }
function DScriptGetAIRegionGOHandleByGOIndexByHandle(Handle,Index:Integer):Integer; stdcall;
var
  Region: TXAIRegion;
begin Region:=AIRegionOf(Handle);
if Region<>nil then Result:=Integer(Region.Sub_00766CE0(Index))else Result:=0;
end;

{ 0x6AF14C }
function DScriptAIRegionDoScanObjectsByHandle(reghnd:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0: TXAIRegion;Selected1: Integer;
begin
 Owner0 := AIRegionOf(reghnd);
 if Owner0=nil then goto Missing;
 Sub_00768824(Owner0, Byte(1), 0);
 Selected1 := Owner0.Sub_00767FF0;
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1 := 0;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{ 0x6AF180 }
function DScriptAIRegionDoScanObjectsExtByHandle(reghnd:Integer;clear:Boolean;notify:Boolean):Integer;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then begin Sub_00768824(Obj, Byte(clear), Byte(notify));Result:=Obj.Sub_00767FF0; end else Result:=0;
end;

{ 0x6AF1B4 }
procedure DScriptAIRegionDoUpdateObject(reghnd:Integer;gohnd:Integer;notify:Boolean);stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1: TXGameObject;Value1: TXAIRegion;
begin
 Input0 := Ord(notify);
 Owner1 := GameObjectOf(gohnd);
 Value1 := AIRegionOf(reghnd);
 if (Value1=nil) then goto Missing;
 Value1.Sub_0076857C(Owner1, Boolean(Input0));
 goto Branch1;
 Missing:
 AIRegionMgr.Sub_007693AC(Owner1, Boolean(Input0));
 Branch1:
 ;
end;

{ 0x6AF200 }
procedure DScriptAIRegionDoClearObjectsByHandle(reghnd:Integer);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Sub_00767FDC(Obj);
end;

{ 0x6AF220 }
function DScriptGetAIRegionNotifyStateNameByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.OnNotify else Result:='';
end;

{ 0x6AF254 }
procedure DScriptSetAIRegionNotifyStateNameByHandle(reghnd:Integer;state:AnsiString);stdcall;
label Missing;
var Owner0: TXAIRegion;
begin
 Owner0 := AIRegionOf(reghnd);
 if Owner0<>nil then begin
 Owner0.OnNotify := state;
 end;
 Missing:
 ;
end;

{ 0x6AF2B0 }
procedure DScriptGetAIRegionExtendsByHandle(Handle:Integer;
var MinX,MinY,MaxX,MaxY:Single); stdcall;
var
  Region: TXAIRegion;
begin Region:=AIRegionOf(Handle);
if Region<>nil then begin MinX:=Region.MinX;
MinY:=Region.MinY;
MaxX:=Region.MaxX;
MaxY:=Region.MaxY;
end else begin MinX:=0;
MinY:=0;
MaxX:=0;
MaxY:=0;
end;
end;

{ 0x6AF304 }
procedure DScriptSetAIRegionExtendsByHandle(reghnd:Integer;minx:Single;miny:Single;maxx:Single;maxy:Single);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then begin Obj.SetMinX(minx);Obj.SetMinY(miny);Obj.SetMaxX(maxx);Obj.SetMaxY(maxy); end;
end;

{ 0x6AF348 }
procedure DScriptDeleteAIRegionByHandle(reghnd:Integer);stdcall;
label Missing;
var Owner0: TXAIRegion;
begin
 Owner0 := AIRegionOf(reghnd);
 if Owner0=nil then goto Missing;
 TCollection(AIRegionMgr.AIRegions).Delete(TCollectionItem(Owner0).Index);
 Missing:
 ;
end;

{ 0x6AF380 }
procedure DScriptDeleteAIRegionByIndex(airegind:Integer);stdcall;
begin

 TCollection(AIRegionMgr.AIRegions).Delete(airegind);
end;

{ 0x6AF39C }
procedure DScriptAIRegionSaveToTextFile(const filename:AnsiString);stdcall;
begin

 AIRegionMgr.Sub_00769188(filename);
end;

{ 0x6AF3B8 }
procedure DScriptAIRegionLoadFromTextFile(const filename:AnsiString);stdcall;
begin

 AIRegionMgr.Sub_007691D0(filename);
end;

{ 0x6AF3D4 }
procedure DScriptAIRegionFromParserStruct(parser:Integer);stdcall;
begin

 AIRegionMgr.Sub_00769228(TOSWParserStruct(PtrInt(parser)));
end;

{ 0x6AF3F0 }
procedure DScriptAIRegionToParserStruct(parser:Integer);stdcall;
begin

 AIRegionMgr.Sub_00769284(TOSWParserStruct(PtrInt(parser)));
end;

{ 0x6AF40C }
function DScriptGetAIRegionStateMachineHandle(reghnd:Integer):Integer;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Integer(PtrInt(Pointer(Obj.StateMachine))) else Result:=0;
end;

{ 0x6AF42C }
function DScriptGetAIRegionStateMachineHandleByName(const regname:AnsiString):Integer;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionMgr.AIRegions.Sub_00768E04(regname);
 if Obj<>nil then Result:=Integer(PtrInt(Pointer(Obj.StateMachine))) else Result:=0;
end;

{ 0x6AF454 }
function DScriptGetAIRegionScanObjectsByHandle(reghnd:Integer):Boolean;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.ScanObjects else Result:=False;
end;

{ 0x6AF474 }
procedure DScriptSetAIRegionScanObjectsByHandle(reghnd:Integer;scanobj:Boolean);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.ScanObjects := scanobj;
end;

{ 0x6AF494 }
function DScriptGetAIRegionOnProgressByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.GetOnProgress else Result:='';
end;

{ 0x6AF4C8 }
procedure DScriptSetAIRegionOnProgressByHandle(reghnd:Integer;const onprogress:AnsiString);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.SetOnProgress(onprogress);
end;

{ 0x6AF4E8 }
function DScriptGetAIRegionIntervalByHandle(reghnd:Integer):Integer;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.Interval else Result:=0;
end;

{ 0x6AF508 }
procedure DScriptSetAIRegionIntervalByHandle(reghnd:Integer;interval:Integer);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.Interval := interval;
end;

{ 0x6AF528 }
function DScriptGetAIRegionScanPlayerByHandle(reghnd:Integer):Integer;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Integer(PtrInt(Pointer(Obj.ScanPlayer))) else Result:=0;
end;

{ 0x6AF548 }
procedure DScriptSetAIRegionScanPlayerByHandle(reghnd:Integer;plhnd:Integer);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.SetScanPlayer(PlayerOf(plhnd));
end;

{ 0x6AF57C }
function DScriptGetAIRegionScanModeByHandle(reghnd:Integer):Integer;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Ord(Obj.ScanMode) else Result:=0;
end;

{ 0x6AF59C }
procedure DScriptSetAIRegionScanModeByHandle(reghnd:Integer;scanmode:Integer);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.ScanMode := TXAIRegionScanMode(scanmode);
end;

{ 0x6AF5BC }
function DScriptGetAIRegionOnIncludeByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.OnInclude else Result:='';
end;

{ 0x6AF5F0 }
procedure DScriptSetAIRegionOnIncludeByHandle(reghnd:Integer;const oninclude:AnsiString);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.SetOnInclude(oninclude);
end;

{ 0x6AF610 }
function DScriptGetAIRegionOnDecludeByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.OnDeclude else Result:='';
end;

{ 0x6AF644 }
procedure DScriptSetAIRegionOnDecludeByHandle(reghnd:Integer;const ondeclude:AnsiString);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.SetOnDeclude(ondeclude);
end;

{ 0x6AF664 }
function DScriptGetAIRegionOnNotifyByHandle(reghnd:Integer):AnsiString;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.OnNotify else Result:='';
end;

{ 0x6AF698 }
procedure DScriptSetAIRegionOnNotifyByHandle(reghnd:Integer;const onnotify:AnsiString);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.OnNotify := onnotify;
end;

{ 0x6AF6C0 }
function DScriptGetAIRegionExecuteAsFuncByHandle(reghnd:Integer):Boolean;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.ExecuteAsFunc else Result:=False;
end;

{ 0x6AF6E0 }
procedure DScriptSetAIRegionExecuteAsFuncByHandle(reghnd:Integer;execasfunc:Boolean);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.ExecuteAsFunc := execasfunc;
end;

{ 0x6AF700 }
function DScriptGetAIRegionUseCollisionByHandle(reghnd:Integer):Boolean;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.UseCollision else Result:=False;
end;

{ 0x6AF720 }
procedure DScriptSetAIRegionUseCollisionByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.UseCollision := val;
end;

{ 0x6AF740 }
function DScriptGetAIRegionUseScanPlayerByHandle(reghnd:Integer):Boolean;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.UseScanPlayer else Result:=False;
end;

{ 0x6AF760 }
procedure DScriptSetAIRegionUseScanPlayerByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.UseScanPlayer := val;
end;

{ 0x6AF780 }
function DScriptGetAIRegionUseInitializedByHandle(reghnd:Integer):Boolean;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.UseInitialized else Result:=False;
end;

{ 0x6AF7A0 }
procedure DScriptSetAIRegionUseInitializedByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.UseInitialized := val;
end;

{ 0x6AF7C0 }
function DScriptGetAIRegionUsePlayableObjByHandle(reghnd:Integer):Boolean;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.UsePlayableObj else Result:=False;
end;

{ 0x6AF7E0 }
procedure DScriptSetAIRegionUsePlayableObjByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.UsePlayableObj := val;
end;

{ 0x6AF800 }
function DScriptGetAIRegionUseVisibleByHandle(reghnd:Integer):Boolean;stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Result:=Obj.UseVisible else Result:=False;
end;

{ 0x6AF820 }
procedure DScriptSetAIRegionUseVisibleByHandle(reghnd:Integer;val:Boolean);stdcall;
var Obj: TXAIRegion;
begin
 Obj := AIRegionOf(reghnd);
 if Obj<>nil then Obj.UseVisible := val;
end;

{ 0x6AF840 }
procedure DScriptSetTerrainBordersStep(step:Single);stdcall;
begin
 Sub_00705944.Project.GetTerrain.FieldE8.Sub_007790BC(step);
 ;
end;

{ 0x6AF864 }
function DScriptGetTerrainBordersStep():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GetTerrain.FieldE8.FSamplingStep;
end;

{ 0x6AF888 }
procedure DScriptTerrainBordersSmooth();stdcall;
begin

 begin Sub_00705944.Project.GetTerrain.FieldE8.Sub_0077B6E4;Sub_00705944.Project.GetTerrain.FieldE8.Sub_0077AA2C; end;
end;

{ 0x6AF8BC }
procedure DScriptTerrainBordersNormalize();stdcall;
begin

 Sub_00705944.Project.GetTerrain.FieldE8.Sub_007893C8;
end;

{ 0x6AF8D8 }
procedure DScriptSetTerrainBordersEnabled(enabled:Boolean);stdcall;
begin

 Sub_00705944.Project.GetTerrain.FieldE8.Sub_007790E4(enabled);
end;

{ 0x6AF8FC }
function DScriptGetTerrainBordersEnabled():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GetTerrain.FieldE8.FEnabled;
end;

{ 0x6AF918 }
procedure DScriptSetCurrentHDRIndex(hdrindex:Integer);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.PHDR.Presets.SetCurrentHDRIndex(hdrindex);
end;

{ 0x6AF940 }
function DScriptGetCurrentHDRIndex():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.PHDR.Presets.FCurrentHDRIndex;
end;

{ 0x6AF95C }
procedure DScriptSetCurrentPHDRIndex(phdrindex:Integer);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.PHDR.Presets.SetCurrentHDRIndex(phdrindex);
end;

{ 0x6AF984 }
function DScriptGetCurrentPHDRIndex():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.PHDR.Presets.FCurrentHDRIndex;
end;

{ 0x6AF9A0 }
procedure DScriptSetDateTimeManagerEnabled(Enabled:Boolean); stdcall;
begin Sub_00872CE4.FEnabled:=Enabled;
end;

{ 0x6AF9B4 }
function DScriptGetDateTimeManagerEnabled:Boolean; stdcall;
begin Result:=Sub_00872CE4.FEnabled;
end;

{ 0x6AF9C0 }
procedure DScriptImportCameras(const filename: AnsiString; clear: Boolean); stdcall;
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(filename, 0, False);
  try
    Sub_00705944.Project.GetCameraList.Sub_007AA8AC(Stream, clear);
  finally
    Stream.Free;
  end;
end;

{ 0x6AFA1C }
procedure DScriptExportCameras(const filename: AnsiString); stdcall;
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(filename, $FFFF, False);
  try
    Sub_00705944.Project.GetCameraList.Sub_007AA644(Stream);
  finally
    Stream.Free;
  end;
end;

{ 0x6AFA78 }
procedure DScriptImportTextCameras(const filename: AnsiString; clear: Boolean); stdcall;
begin
  try
    Sub_00705944.Project.GetCameraList.Sub_007AA9D0(filename, clear);
  finally
  end;
end;

{ 0x6AFABC }
procedure DScriptExportTextCameras(const filename: AnsiString); stdcall;
begin
  try
    Sub_00705944.Project.GetCameraList.Sub_007AA988(filename);
  finally
  end;
end;

{ 0x6AFAFC }
function DScriptGetDOFEnable():Boolean;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.GetRenderTree.DOFEnable else Result:=False;
end;

{ 0x6AFB20 }
procedure DScriptSetDOFEnable(val:Boolean);stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.GetRenderTree.DOFEnable := val;
end;

{ 0x6AFB48 }
function DScriptGetSSAOEnable():Boolean;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.GetRenderTree.SSAOEnable else Result:=False;
end;

{ 0x6AFB6C }
procedure DScriptSetSSAOEnable(val:Boolean);stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.GetRenderTree.SSAOEnable := val;
end;

{ 0x6AFB94 }
function DScriptGetFXAAEnable():Boolean;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.GetRenderTree.FXAAEnable else Result:=False;
end;

{ 0x6AFBB8 }
procedure DScriptSetFXAAEnable(val:Boolean);stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.GetRenderTree.FXAAEnable := val;
end;

{ 0x6AFBE0 }
procedure DScriptSetTextureFilteringQuality(const Value:AnsiString); stdcall;
var
  Mode: Byte;
begin if Sub_00705944.Project<>nil then begin Mode:=Sub_00895358(cOSWTextureFilteringQualityNames, Value, Ord(Sub_00705944.Project.Viewer.GetTextureFilteringQuality) and $7F);
if Mode<>Ord(Sub_00705944.Project.Viewer.GetTextureFilteringQuality) then begin Sub_00705944.Project.Viewer.SetTextureFilteringQuality(TOSWTextureFilteringQuality(Mode));
Sub_00705944.Project.Resource.Sub_00754088(True);
end;
end;
end;

{ 0x6AFC54 }
procedure DScriptSetAntiAliasing(const Value:AnsiString); stdcall;
begin if Sub_00705944.Project<>nil then Sub_00705944.Project.SetAntiAliasing(TOSWAntiAliasing(Sub_00895358(G008F4D04, Value, 0)));
end;

{ 0x6AFC8C }
function DScriptGetTextureFilteringQuality:AnsiString; stdcall;
begin if Sub_00705944.Project<>nil then Result:=cOSWTextureFilteringQualityNames[TOSWTextureFilteringQuality(Ord(Sub_00705944.Project.Viewer.GetTextureFilteringQuality) and $7F)]else Result:=cOSWTextureFilteringQualityNames[tfNone];
end;

{ 0x6AFCD8 }
function DScriptGetAntiAliasing:AnsiString; stdcall;
begin if Sub_00705944.Project<>nil then Result:=G008F4D04[TOSWAntiAliasing(Ord(Sub_00705944.Project.GetAntiAliasing) and $7F)]else Result:=G008F4D04[Low(TOSWAntiAliasing)];
end;

{ 0x6AFD20 }
procedure DScriptSetVSyncMode(const Value:AnsiString); stdcall;
begin if Sub_00705944.Project<>nil then Sub_00705944.Project.Viewer.SetVSyncMode(TVSyncMode(Sub_00895358(G008F4D1C, Value, 1)));
end;

{ 0x6AFD58 }
function DScriptGetVSyncMode:AnsiString; stdcall;
begin if Sub_00705944.Project<>nil then Result:=G008F4D1C[Ord(Sub_00705944.Project.Viewer.GetVSyncMode) and $7F]else Result:=G008F4D1C[1];
end;

{ 0x6AFDA4 }
function DScriptRayCastHeight(X,Y:Single):Single; stdcall;
begin Sub_00705944.Project.Sub_007175F0(Result, X, Y);
end;

{ 0x6AFDC8 }
function DScriptRayCastTerrain(X1,Y1,Z1,X2,Y2,Z2:Single;
var RX,RY,RZ:Single):Boolean; stdcall;
var
  Start: TVector;
  Target: TVector;
  Direction: TVector;
  Hit: TVector;
begin Start:=Sub_004A21E8(X1, Y1, -Z1, 0);
Target:=Sub_004A21E8(X2, Y2, -Z2, 0);
Direction:=Sub_004A257C(Target, Start);
if Sub_004A3224(Direction)>0 then begin Result:=Sub_00705944.Project.GetTerrain.Sub_00810B70(Start, Direction, @Hit, nil);
RX:=Hit[0];
RY:=Hit[1];
RZ:=Hit[2];
end else begin Result:=False;
RX:=0;
RY:=0;
RZ:=0;
end;
end;

{ 0x6AFE80 }
function DScriptRayCastWater(X,Y:Single;
var Height:Single):Boolean; stdcall;
var
  Floor: Single;
begin Floor:=-3.4E38;
Height:=Sub_00705944.Project.GetTerrain.Sub_00811F68(X, Floor, Y, 0);
if Height>Floor then Result:=True else begin Height:=0;
Result:=False;
end;
end;

{ 0x6AFEF4 }
function DScriptGetMapMostFrequentTile(X,Y:Integer;
Radius:Single):AnsiString; stdcall;
var
  Map: TXMap;
  Terrain: TXTerrain;
  Counts: array of Integer;
  CX, CY, I, J, Best, TileIndex: Integer;
  R2: Extended;
  Tile: TTile;
begin
  if Sub_00705944.Project <> nil then
  begin
    Map := Sub_00705944.Project.Map;
    if not (Sub_004A6B30(X, -Map.FWidth div 2, Map.FWidth div 2) and
      Sub_004A6B30(Y, -Map.FHeight div 2, Map.FHeight div 2)) then
    begin
      Result := '';
      Exit;
    end;
    SetLength(Counts, Map.FSeasonSet.GetDefaultSeason.Sub_0082E3DC);
    for I := 0 to Map.FSeasonSet.GetDefaultSeason.Sub_0082E3DC - 1 do
      Counts[I] := 0;
    CX := X + Map.FWidth div 2;
    CY := -Y + Map.FHeight div 2;
    Terrain := TXTerrain(Map.GetTerrain);
    for I := -Ceil(Radius) to Ceil(Radius) do
      for J := -Ceil(Radius) to Ceil(Radius) do
      begin
        R2 := Radius;
        R2 := R2 * R2;   { fld/fmul st(0): the square stays in extended precision }
        if (I * I + J * J <= R2) and Sub_004A6B30(CX + I, 0, Terrain.FD4 - 1) and
          Sub_004A6B30(CY + J, 0, Terrain.FD8 - 1) then
        begin
          Terrain.FC8.Sub_0082EC5C(CX + I, CY + J, Tile);
          TileIndex := Tile.Types[0, 0];
          if TileIndex < Length(Counts) then
            Inc(Counts[TileIndex]);
        end;
      end;
    Best := 0;
    TileIndex := -1;
    for I := 0 to Map.FSeasonSet.GetDefaultSeason.Sub_0082E3DC - 1 do
      if Counts[I] > Best then
      begin
        Best := Counts[I];
        TileIndex := I;
      end;
    Result := Map.FSeasonSet.GetDefaultSeason.Sub_0082E2F4(TileIndex).FTileBlockName;
    Counts := nil;
  end
  else
    Result := '';
end;

{ 0x6B0268 }
function DScriptGetMapAverageHeight(X,Y:Integer;
Radius:Single):Single; stdcall;
var
  I: Integer;
  J: Integer;
  N: Integer;
  CX: Integer;
  CY: Integer;
  Sum: Single;
  Terrain: TXTerrain;
begin if Sub_00705944.Project<>nil then begin if not(Sub_004A6B30(X, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(Y, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2))then begin Result:=0;
Exit end;
CX:=X+Sub_00705944.Project.Map.FWidth div 2;
CY:=-Y+Sub_00705944.Project.Map.FHeight div 2;
Sum:=0;
N:=0;
Terrain:=TXTerrain(Sub_00705944.Project.Map.GetTerrain);
for I:=-Ceil(Radius)to Ceil(Radius)do for J:=-Ceil(Radius)to Ceil(Radius)do if(Sqr(I)+Sqr(J)<=Sqr(Radius))and Sub_004A6B30(CX+I, 0, Terrain.Width-1)and Sub_004A6B30(CY+J, 0, Terrain.Height-1)then begin Inc(N);
Sum:=Sum+Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J);
end;
Result:=Sum/N;
end else Result:=0;
end;

{ 0x6B04CC }
function DScriptGetMapMinHeight(X,Y:Integer;
Radius:Single):Single; stdcall;
var
  I: Integer;
  J: Integer;
  CX: Integer;
  CY: Integer;
  Terrain: TXTerrain;
begin if Sub_00705944.Project<>nil then begin if not(Sub_004A6B30(X, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(Y, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2))then begin Result:=0;
Exit end;
CX:=X+Sub_00705944.Project.Map.FWidth div 2;
CY:=-Y+Sub_00705944.Project.Map.FHeight div 2;
Result:=3.4E38;
Terrain:=TXTerrain(Sub_00705944.Project.Map.GetTerrain);
for I:=-Ceil(Radius)to Ceil(Radius)do for J:=-Ceil(Radius)to Ceil(Radius)do if(Sqr(I)+Sqr(J)<=Sqr(Radius))and Sub_004A6B30(CX+I, 0, Terrain.Width-1)and Sub_004A6B30(CY+J, 0, Terrain.Height-1)then begin if Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J)<Result then Result:=Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J);
end;
end else Result:=0;
end;

{ 0x6B0738 }
function DScriptGetMapMaxHeight(X,Y:Integer;
Radius:Single):Single; stdcall;
var
  I: Integer;
  J: Integer;
  CX: Integer;
  CY: Integer;
  Terrain: TXTerrain;
begin if Sub_00705944.Project<>nil then begin if not(Sub_004A6B30(X, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(Y, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2))then begin Result:=0;
Exit end;
CX:=X+Sub_00705944.Project.Map.FWidth div 2;
CY:=-Y+Sub_00705944.Project.Map.FHeight div 2;
Result:=-3.4E38;
Terrain:=TXTerrain(Sub_00705944.Project.Map.GetTerrain);
for I:=-Ceil(Radius)to Ceil(Radius)do for J:=-Ceil(Radius)to Ceil(Radius)do if(Sqr(I)+Sqr(J)<=Sqr(Radius))and Sub_004A6B30(CX+I, 0, Terrain.Width-1)and Sub_004A6B30(CY+J, 0, Terrain.Height-1)then begin if Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J)>Result then Result:=Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J);
end;
end else Result:=0;
end;

{ 0x6B09A4 }
procedure DScriptGetMapMinMaxHeight(X,Y:Integer;
Radius:Single;
var MinH,MaxH:Single); stdcall;
var
  I: Integer;
  J: Integer;
  CX: Integer;
  CY: Integer;
  Terrain: TXTerrain;
begin if Sub_00705944.Project<>nil then begin if not(Sub_004A6B30(X, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(Y, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2))then begin MinH:=0;
MaxH:=0;
Exit end;
CX:=X+Sub_00705944.Project.Map.FWidth div 2;
CY:=-Y+Sub_00705944.Project.Map.FHeight div 2;
MaxH:=-3.4E38;
MinH:=3.4E38;
Terrain:=TXTerrain(Sub_00705944.Project.Map.GetTerrain);
for I:=-Ceil(Radius)to Ceil(Radius)do for J:=-Ceil(Radius)to Ceil(Radius)do if(Sqr(I)+Sqr(J)<=Sqr(Radius))and Sub_004A6B30(CX+I, 0, Terrain.Width-1)and Sub_004A6B30(CY+J, 0, Terrain.Height-1)then begin if Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J)>MaxH then MaxH:=Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J);
if Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J)<MinH then MinH:=Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J);
end;
end else begin MinH:=0;
MaxH:=0;
end;
end;

{ 0x6B0C6C }
function DScriptGetMapAverageAngle(X,Y:Integer;
Radius:Single):Single; stdcall;
var
  AngleA: Single;
  Dot: Single;
  AngleB: Single;
  N: Integer;
  CX: Integer;
  CY: Integer;
  I: Integer;
  J: Integer;
  A: TAffineVector;
  B: TAffineVector;
  Terrain: TXTerrain;
begin Result:=0;
if(Sub_00705944.Project<>nil)and(Sub_004A6B30(X, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(Y, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2))then begin CX:=X+Sub_00705944.Project.Map.FWidth div 2;
CY:=-Y+Sub_00705944.Project.Map.FHeight div 2;
N:=0;
Terrain:=TXTerrain(Sub_00705944.Project.Map.GetTerrain);
for I:=-Ceil(Radius)to Ceil(Radius)do for J:=-Ceil(Radius)to Ceil(Radius)do if(Sqr(I)+Sqr(J)<=Sqr(Radius))and Sub_004A6B30(CX+I, 1, Terrain.Width-1)and Sub_004A6B30(CY+J, 1, Terrain.Height-1)then begin Inc(N);
A:=MakeAffine3(-1, Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J)-Terrain.TerrainData.Sub_0082EDCC(CX+I+1, CY+J), 0);
B:=MakeAffine3(0, Terrain.TerrainData.Sub_0082EDCC(CX+I+1, CY+J-1)-Terrain.TerrainData.Sub_0082EDCC(CX+I+1, CY+J), -1);
A:=Sub_004A2A60(A, B);
Sub_004A328C(A);
A[1]:=Abs(A[1]);
Dot:=Sub_004A29D0(A, YAxis);
AngleA:=Sub_004A6520(Sub_004A67B8(Dot));
A:=MakeAffine3(0, Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J)-Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J-1), -1);
B:=MakeAffine3(1, Terrain.TerrainData.Sub_0082EDCC(CX+I+1, CY+J-1)-Terrain.TerrainData.Sub_0082EDCC(CX+I, CY+J-1), 0);
A:=Sub_004A2A60(A, B);
Sub_004A328C(A);
A[1]:=Abs(A[1]);
Dot:=Sub_004A29D0(A, YAxis);
AngleB:=Sub_004A6520(Sub_004A67B8(Dot));
Result:=Result+Sub_004A6BEC(AngleA, AngleB);
end;
if N>0 then Result:=Result/N;
end;
end;

{ 0x6B10AC }
function DScriptGetMapAverageHeightInRect(MinX,MinY,MaxX,MaxY:Single):Single; stdcall;
var
  I: Integer;
  J: Integer;
  N: Integer;
  Sum: Single;
  Grid: TXMap;
begin Result:=0;
if Sub_00705944.Project<>nil then begin Sum:=0;
N:=0;
Grid:=Sub_00705944.Project.Map;
for I:=Sub_004A6AA0(MinX)to Ceil(MaxX)do for J:=Sub_004A6AA0(MinY)to Ceil(MaxY)do if Sub_004A6B30(I, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(J, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2)then begin Inc(N);
Sum:=Sum+TXTerrain(Grid.GetTerrain).TerrainData.Sub_0082EDCC(I+Grid.FWidth div 2, -J+Grid.FHeight div 2);
end;
if N>0 then Result:=Sum/N;
end;
end;

{ 0x6B1254 }
function DScriptGetMapMinHeightInRect(MinX,MinY,MaxX,MaxY:Single):Single; stdcall;
var
  I: Integer;
  J: Integer;
  Grid: TXMap;
begin if Sub_00705944.Project<>nil then begin Result:=3.4E38;
Grid:=Sub_00705944.Project.Map;
for I:=Sub_004A6AA0(MinX)to Ceil(MaxX)do for J:=Sub_004A6AA0(MinY)to Ceil(MaxY)do if Sub_004A6B30(I, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(J, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2)then begin if TXTerrain(Grid.GetTerrain).TerrainData.Sub_0082EDCC(I+Grid.FWidth div 2, -J+Grid.FHeight div 2)<Result then Result:=TXTerrain(Grid.GetTerrain).TerrainData.Sub_0082EDCC(I+Grid.FWidth div 2, -J+Grid.FHeight div 2);
end;
if Result>=3.4E38then Result:=0;
end else Result:=0;
end;

{ 0x6B1434 }
function DScriptGetMapMaxHeightInRect(MinX,MinY,MaxX,MaxY:Single):Single; stdcall;
var
  I: Integer;
  J: Integer;
  Grid: TXMap;
begin if Sub_00705944.Project<>nil then begin Result:=-3.4E38;
Grid:=Sub_00705944.Project.Map;
for I:=Sub_004A6AA0(MinX)to Ceil(MaxX)do for J:=Sub_004A6AA0(MinY)to Ceil(MaxY)do if Sub_004A6B30(I, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(J, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2)then begin if TXTerrain(Grid.GetTerrain).TerrainData.Sub_0082EDCC(I+Grid.FWidth div 2, -J+Grid.FHeight div 2)>Result then Result:=TXTerrain(Grid.GetTerrain).TerrainData.Sub_0082EDCC(I+Grid.FWidth div 2, -J+Grid.FHeight div 2);
end;
if Result<=-3.4E38then Result:=0;
end else Result:=0;
end;

{ 0x6B1614 }
procedure DScriptGetMapMinMaxHeightInRect(MinX,MinY,MaxX,MaxY:Single;
var MinH,MaxH:Single); stdcall;
var
  CX: Integer;
  CY: Integer;
  Terrain: TXTerrain;
  I: Integer;
  J: Integer;
  Grid: TXMap;
begin
CX := 0;  { CX/CY are never set in the native either (stack garbage there) }
CY := 0;
if Sub_00705944.Project<>nil then begin MaxH:=-3.4E38;
MinH:=3.4E38;
Terrain:=TXTerrain(Sub_00705944.Project.Map.GetTerrain);
Grid:=Sub_00705944.Project.Map;
for I:=Sub_004A6AA0(MinX)to Ceil(MaxX)do for J:=Sub_004A6AA0(MinY)to Ceil(MaxY)do if Sub_004A6B30(I, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(J, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2)then begin if TXTerrain(Grid.GetTerrain).TerrainData.Sub_0082EDCC(I+Grid.FWidth div 2, -J+Grid.FHeight div 2)>MaxH then MaxH:=Terrain.TerrainData.Sub_0082EDCC(I+Grid.FWidth div 2, -J+Grid.FHeight div 2);
if TXTerrain(Grid.GetTerrain).TerrainData.Sub_0082EDCC(I+Grid.FWidth div 2, -J+Grid.FHeight div 2)<MinH then MinH:=TXTerrain(Grid.GetTerrain).TerrainData.Sub_0082EDCC(I+CX, J+CY);
end;
if MaxH<=-3.4E38 then MaxH:=0;
if MinH>=3.4E38 then MinH:=0;
end else begin MinH:=0;
MaxH:=0;
end;
end;

{ 0x6B189C }
function DScriptGetClimaticZoneIndexByParams(tile:Integer):Integer;stdcall;
label Missing,Branch1;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Result:=Sub_00705944.Project.MapGen.FClimaticZoneParams.Sub_00731C38(tile);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ 0x6B18CC }
procedure DScriptGetGameObjectsInArea(X,Y:Integer;
Radius:Single;
PlayerName:AnsiString); stdcall;
var
  Player: TXPlayer;
begin Sub_00705944.F54.Clear;
if Sub_00705944.Project<>nil then begin Player:=Sub_00705944.Project.Players.Sub_0078F90C(PlayerName);
Sub_00705944.Project.GetSpacePartition.QueryObjects(Sub_00705944.F54, False, X+0.5, Y+0.5, Radius, True, Player);
end;
end;

{ 0x6B1980 }
procedure DScriptGetGameObjectsInAreaFloat(x:Single;y:Single;rad:Single;playername:AnsiString);stdcall;
label Missing;
var Owner0: TXPlayer;
begin
 Sub_00705944.F54.Clear;
 Owner0 := Sub_00705944.Project.Players.Sub_0078F90C(playername);
 if Owner0<>nil then begin
 Sub_00705944.Project.GetSpacePartition.QueryObjects(Sub_00705944.F54, False, x, y, rad, True, Owner0);
 end;
 Missing:
 ;
end;

{ 0x6B1A0C }
procedure DScriptGetGameObjectsInAreaByHandle(x:Single;y:Single;rad:Single;plhnd:Integer);stdcall;
label Missing;
var Owner0: TXPlayer;
begin
 Sub_00705944.F54.Clear;
 Owner0 := PlayerOf(plhnd);
 if Owner0=nil then goto Missing;
 Sub_00705944.Project.GetSpacePartition.QueryObjects(Sub_00705944.F54, False, x, y, rad, True, Owner0);
 Missing:
 ;
end;

{ 0x6B1A60 }
procedure DScriptGetGameObjectsInRadius(x:Single;y:Single;r:Single;justcollision:Boolean;justvisible:Boolean;justplayerhnd:Integer;justracetag:Integer;justsrcplayerhnd:Integer;justenemy:Boolean;justfriend:Boolean;justneutral:Boolean;justnotenemy:Boolean;justnotfriend:Boolean;justnotneutral:Boolean);stdcall;
var Owner0: TXPlayer;Owner1: TXPlayer;
begin
 Sub_00705944.F64.Clear;
 Owner0 := PlayerOf(justplayerhnd);
 Owner1 := PlayerOf(justsrcplayerhnd);
 Sub_00705944.Project.GetSpacePartition.QueryActors(Sub_00705944.F64, justcollision, x, y, r, justvisible, Owner0, justracetag, Owner1, justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral);
 ;
end;

{ 0x6B1AE0 }
function DScriptGetGameObjectListByIndex(index: Integer): Integer; stdcall;
begin
  if (index >= 0) and (index < Sub_00705944.F64.Count) then
    Result := Integer(PtrInt(Sub_00705944.F64.Sub_0089DF30(index)))
  else
    Result := 0;
end;

{ 0x6B1B10 }
function DScriptGetGameObjectListCount():Integer;stdcall;
begin

 Result:=Sub_00705944.F64.Count;
end;

{ 0x6B1B1C }
procedure DScriptGetDecalsInArea(X,Y:Integer;
Radius:Single); stdcall;
var
  I: Integer;
begin if Sub_00705944.Project<>nil then begin Sub_00705944.F54.Clear;
Sub_00705944.Project.GetSpacePartition.QueryDecalsCircle(Sub_00705944.F54, X+0.5, Y+0.5, Radius);
for I:=Sub_00705944.F54.Count-1 downto 0 do if(Sub_00705944.F54.Sub_0089DF30(I)=nil)or not(Sub_00705944.F54.Sub_0089DF30(I)is TXDecal)then Sub_00705944.F54.Sub_0089DE54(I);
end else Sub_00705944.F54.Clear;
end;

{ 0x6B1BEC }
function DScriptIsChildInCircle(X,Y,Radius:Single;
const PlayerName,Base:AnsiString):Boolean; stdcall;
var
  Player: TXPlayer;
begin Player:=Sub_00705944.Project.Players.Sub_0078F90C(PlayerName);
Result:=Sub_00705944.Project.GetSpacePartition.HasObjectNear(Player, Base, X+0.5, Y+0.5, Radius);
end;

{ 0x6B1C48 }
function DScriptIsDecalInCircle(X,Y,Radius:Single;
const Material:AnsiString):Boolean; stdcall;
begin Result:=Sub_00705944.Project.GetSpacePartition.HasDecalNear(Material, X+0.5, Y+0.5, Radius);
end;

{ 0x6B1C8C }
function DScriptGetPresetByParams(zoneindex:Integer;minheight:Single;maxheight:Single;angle:Single):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0: TXClimaticZoneParams;
begin
 if (Sub_00705944.Project = nil) then goto Branch1;
 Value0 := Sub_00705944.Project.MapGen.FClimaticZoneParams.Sub_00731B48(zoneindex);
 if (Value0=nil) then goto Missing;
 Result:=Value0.Sub_007319C0(minheight, maxheight, angle);
 goto Branch2;
 Missing:
 Result:=-1;
 goto Branch2;
 Branch1:
 Result:=-1;
 Branch2:
 ;
end;

{ 0x6B1CD4 }
function DScriptGetDecalMaterialNameByHandle(handle:Integer):AnsiString;stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(handle);
 if Obj<>nil then Result:=Obj.SummerLibMaterialName else Result:='';
end;

{ 0x6B1D0C }
function DScriptGetTileIndex(I,J:Integer):Integer; stdcall;
begin if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.GetTerrain.TerrainData.Sub_0082EC5C(I, J).Types[0, 0] else Result:=0;
end;

{ 0x6B1D50 }
procedure DScriptSetTileIndex(i:Integer;j:Integer;tile:Integer);stdcall;
label Missing;
var Value0: TXDMScript;
begin
 Value0 := Sub_00705944;
 if (Value0.Project = nil) then goto Missing;
 Sub_00705944.Project.GetTerrain.TerrainData.Sub_008326B8(i, j, tile);
 Missing:
 ;
end;

{ 0x6B1D84 }
function DScriptGetTileName(I,J:Integer):AnsiString; stdcall;
var
  TileIndex: Integer;
begin if Sub_00705944.Project<>nil then begin TileIndex:=Sub_00705944.Project.GetTerrain.TerrainData.Sub_0082EC5C(I, J).Types[0, 0];
Result:=Sub_00705944.Project.Map.FSeasonSet.GetDefaultSeason.Sub_0082E2F4(TileIndex).FTileBlockName;
end else Result:='';
end;

{ 0x6B1DF8 }
function DScriptGetWater(I,J:Integer):Boolean; stdcall;
var
  K: Integer;
  Water: TXWaterFields;
begin if(Sub_00705944.Project<>nil)and(I>-1)and(I<Sub_00705944.Project.Map.FWidth)and(J>-1)and(J<Sub_00705944.Project.Map.FHeight)then begin Water:=TXWaterFields(Sub_00705944.Project.Map.FWaterFields);
for K:=0 to Water.Sub_0073B8DC-1 do if (KeepExt(Water.Sub_0073B9F8(K).FPosition.FCoords[0])-Water.Sub_0073B9F8(K).FFieldA8/2<=I-Sub_00705944.Project.Map.FWidth div 2)and(KeepExt(Water.Sub_0073B9F8(K).FPosition.FCoords[0])+Water.Sub_0073B9F8(K).FFieldA8/2>=I-Sub_00705944.Project.Map.FWidth div 2)and(KeepExt(Water.Sub_0073B9F8(K).FPosition.FCoords[2])-Water.Sub_0073B9F8(K).FFieldA4/2<=-J+Sub_00705944.Project.Map.FHeight div 2)and(KeepExt(Water.Sub_0073B9F8(K).FPosition.FCoords[2])+Water.Sub_0073B9F8(K).FFieldA4/2>=-J+Sub_00705944.Project.Map.FHeight div 2)then begin if Sub_00705944.Project.GetTerrain.TerrainData.Sub_0082EDCC(I, J)<Water.Sub_0073B9F8(K).Sub_0073B660 then Result:=True else Result:=False;
Exit end;
end;
Result:=False;
end;

{ 0x6B2048 }
function DScriptGetWaterExt(X,Y:Single;
var Offset:Single):Boolean; stdcall;
var
  K: Integer;
  Height: Single;
  Water: TXWaterFields;
begin Offset:=0;
if(Sub_00705944.Project<>nil)and(X>-Sub_00705944.Project.Map.FWidth div 2)and(X<Sub_00705944.Project.Map.FWidth div 2)and(Y>-Sub_00705944.Project.Map.FHeight div 2)and(Y<Sub_00705944.Project.Map.FHeight div 2)then begin Water:=TXWaterFields(Sub_00705944.Project.Map.FWaterFields);
for K:=0 to Water.Sub_0073B8DC-1 do if (KeepExt(Water.Sub_0073B9F8(K).FPosition.FCoords[0])-Water.Sub_0073B9F8(K).FFieldA8/2<=X)and(KeepExt(Water.Sub_0073B9F8(K).FPosition.FCoords[0])+Water.Sub_0073B9F8(K).FFieldA8/2>=X)and(KeepExt(Water.Sub_0073B9F8(K).FPosition.FCoords[2])-Water.Sub_0073B9F8(K).FFieldA4/2<=Y)and(KeepExt(Water.Sub_0073B9F8(K).FPosition.FCoords[2])+Water.Sub_0073B9F8(K).FFieldA4/2>=Y)then begin Height:=Sub_00705944.Project.GetTerrain.Sub_0080FFE0(X, -Y);
if Water.Sub_0073B9F8(K).Sub_0073B660>Height then begin Result:=True;
Offset:=Water.Sub_0073B9F8(K).Sub_0073B660;
end else Result:=False;
Exit end;
end;
Result:=False;
end;

{ 0x6B2284 }
function DScriptGetRiverMapValue(I,J:Integer):Boolean; stdcall;
begin if Sub_00705944.Project<>nil then begin if(I>-1)and(I<Sub_00705944.Project.Map.FWidth)and(J>-1)and(J<Sub_00705944.Project.Map.FHeight)then Result:=Sub_00705944.Project.GlobalMapGen.Sub_0071B8DC(I, J)>-1 else Result:=True;
end else Result:=True;
end;

{ 0x6B22F0 }
function DScriptGetPointDecalDistance(Handle:Integer;X,Z:Single):Single; stdcall;
var
  Decal: TXDecal;
  First, Direction, Scaled, A, B, Point: TAffineVector;
  Angle, Half: Single;
begin
  { the result stays undefined without a project or decal, as in the original }
  if Sub_00705944.Project <> nil then
  begin
    Decal := DecalOf(Handle);
    if Decal <> nil then
    begin
      First := Decal.Position.Sub_00890D28;
      Angle := Sub_004A64E4(Decal.GetTexRollAngle);
      Direction := Sub_004A3C30(Decal.Direction.Sub_00890D28, Angle);
      Half := Decal.FScale[0] * Decal.FHeight / 2;
      Scaled := Sub_004A368C(Direction, Half);
      A := Sub_004A2338(First, Scaled);
      Half := Decal.FScale[0] * Decal.FHeight / 2;
      Scaled := Sub_004A368C(Direction, Half);
      B := Sub_004A2504(First, Scaled);
      Point := Sub_004A2144(X, 0, Z);
      Result := Sub_004A5AD4(Point, A, B);
    end;
  end;
end;

{ 0x6B23EC }
procedure DScriptBreakWallByGOHandle(const gohandle: Integer); stdcall;
var
  Obj: TXGameObject;
  S: AnsiString;
begin
  if Sub_00705944.Project = nil then Exit;
  Obj := GameObjectOf(gohandle);
  if Obj = nil then Exit;
  S := Obj.Sub_007C7D48;
  Sub_00705944.Project.WallConstructor.Sub_00747A50(S);
end;

{ 0x6B2464 }
procedure DScriptPrepareSpaceChildren();stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.GetSpacePartition.UpdateMaxHeightProc;
end;

{ 0x6B2484 }
function DScriptGetWallCount():Integer;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.WallConstructor.Member0045.Count;
end;

{ 0x6B24A8 }
function DScriptGetWallExtentsByIndex(Index:Integer;
var LX,LZ,RX,RZ:Single):Boolean; stdcall;
var
  Manager: TXWallConstructor;
begin Result:=False;
LX:=0;
LZ:=0;
RX:=0;
RZ:=0;
if Sub_00705944.Project<>nil then begin Manager:=Sub_00705944.Project.WallConstructor;
if Sub_004A6B30(Index, 0, Manager.Member0045.Count-1)then begin Result:=True;
LX:=TXCastleWall(Manager.Member0045.Sub_0089DF30(Index)).FStart[0];
LZ:=TXCastleWall(Manager.Member0045.Sub_0089DF30(Index)).FStart[2];
RX:=TXCastleWall(Manager.Member0045.Sub_0089DF30(Index)).FEnd[0];
RZ:=TXCastleWall(Manager.Member0045.Sub_0089DF30(Index)).FEnd[2];
end;
end;
end;

{ 0x6B2574 }
function DScriptIsSegmentWallsIntersect(X0,Y0,X1,Y1:Single;
var RX,RY:Single):Boolean; stdcall;
var
  First: TAffineVector;
  Last: TAffineVector;
  Hit: TAffineVector;
begin if Sub_00705944.Project<>nil then begin First:=MakeAffine3(X0, 0, Y0);
Last:=MakeAffine3(X1, 0, Y1);
Result:=Sub_00705944.Project.WallConstructor.Sub_00747610(First, Last, Hit);
RX:=Hit[0];
RY:=Hit[2];
end;
end;

{ 0x6B25E0 }
procedure DScriptGetWallNearestPoint(X,Y:Single;
var RX,RY:Single); stdcall;
var
  Minimum: Single;
  Distance: Single;
  First: TAffineVector;
  Last: TAffineVector;
  Point: TAffineVector;
  Hit: TAffineVector;
  Manager: TXWallConstructor;
  I: Integer;
begin RX:=0;
RY:=0;
Minimum:=3.4E38;
Point:=MakeAffine3(X, 0, Y);
Manager:=Sub_00705944.Project.WallConstructor;
for I:=0 to Manager.Member0045.Count-1 do begin First:=TXCastleWall(Manager.Member0045.Sub_0089DF30(I)).FStart;
Last:=TXCastleWall(Manager.Member0045.Sub_0089DF30(I)).FEnd;
Hit:=Sub_004A5A20(Point, First, Last);
Distance:=Sub_004A3910(Point, Hit);
if NotTrue(Distance >= Minimum) then begin Minimum:=Distance;  { 6B2690 }
RX:=Hit[0];
RY:=Hit[2];
end;
end;
end;

{ 0x6B26B8 }
procedure DScriptGetWallNearestPointAndIndex(X,Y:Single;
var RX,RY:Single;
var Index:Integer); stdcall;
var
  Minimum: Single;
  Distance: Single;
  First: TAffineVector;
  Last: TAffineVector;
  Point: TAffineVector;
  Hit: TAffineVector;
  Manager: TXWallConstructor;
  I: Integer;
begin RX:=0;
RY:=0;
Index:=-1;
Minimum:=3.4E38;
Point:=MakeAffine3(X, 0, Y);
Manager:=Sub_00705944.Project.WallConstructor;
for I:=0 to Manager.Member0045.Count-1 do begin First:=TXCastleWall(Manager.Member0045.Sub_0089DF30(I)).FStart;
Last:=TXCastleWall(Manager.Member0045.Sub_0089DF30(I)).FEnd;
Hit:=Sub_004A5A20(Point, First, Last);
Distance:=Sub_004A3910(Point, Hit);
if NotTrue(Distance >= Minimum) then begin Minimum:=Distance;  { 6B2771 }
Index:=I;
RX:=Hit[0];
RY:=Hit[2];
end;
end;
end;

{ 0x6B27A0 }
function DScriptIsPointInsideCastle(X,Y:Single):Boolean; stdcall;
var
  Point: TAffineVector;
begin Point:=MakeAffine3(X, 0, Y);
if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.WallConstructor.Sub_0074797C(Point);
end;

{ 0x6B27E4 }
procedure DScriptLoadPatterns(binload:Boolean;objload:Boolean);stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D81C(binload, objload);
end;

{ 0x6B2814 }
procedure DScriptUnloadPatterns(binunload:Boolean;objunload:Boolean);stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.Resource.FPatternCollection.Sub_0075DBC4(binunload, objunload);
end;

{ 0x6B2844 }
procedure DScriptMapGeneratorSmoothTiles();stdcall;
label Missing;
var Owner0: TXMapGenerator;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Owner0 := Sub_00705944.Project.MapGen;
 Owner0.Sub_0071DE84;
 Owner0.Sub_00722610;
 Owner0.Sub_0071E06C;
 Missing:
 ;
end;

{ 0x6B2878 }
procedure DScriptStandPatternWithAngle(Handle:Integer;
const PatternName:AnsiString;
X,Z,Angle,MinAngle,MaxAngle:Single); stdcall;
var
  Pattern: TXPattern;
  Player: TXPlayer;
begin if Sub_00705944.Project<>nil then begin Pattern:=Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(PatternName);
Player:=PlayerOf(Handle);
if(Pattern<>nil)and(Player<>nil)then Pattern.Sub_00755F30(Player, X, Z, Angle, MinAngle, MaxAngle, False);
end;
end;

{ 0x6B28D8 }
procedure DScriptStandPattern(plhandle:Integer;const patternname:AnsiString;standx:Single;standz:Single;rotangle:Single);stdcall;
label Missing;
var Owner0: TXPattern;Value1: TXPlayer;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Owner0 := Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(patternname);
 Value1 := PlayerOf(plhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Owner0.Sub_0075C228(Value1, standx, standz, rotangle, False);
 Missing:
 ;
end;

{ 0x6B2930 }
function DScriptStandPatternAdv(Handle:Integer;
const PatternName:AnsiString;
X,Z,Angle:Single;
MakeGroup,MoveToParent:Boolean;
GroupName,ParentBase:AnsiString;
ParentIndex:Integer):Integer; stdcall;
var
  First: Integer;
  Group: TXGroup;
  Name: AnsiString;
  Parent: TXGameObject;
  Child: TXGameObject;
  Pattern: TXPattern;
  Player: TXPlayer;
  I: Integer;
  Index: Integer;
begin Result:=0;
if Sub_00705944.Project<>nil then begin Pattern:=Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(PatternName);
Player:=PlayerOf(Handle);
if(Pattern<>nil)and(Player<>nil)then begin First:=Player.Sub_0078EDEC;
Pattern.Sub_0075C228(Player, X, Z, Angle, False);
if MakeGroup then begin if GroupName=''then Name:='group.'+IntToStr(Player.FGroups.Count)else Name:=GroupName;
Group:=Player.Sub_0078EE04;
Group.Name:=Name;
for I:=Player.Sub_0078EDEC-1 downto First do Group.Sub_007B1D74(Player.Sub_0078E3E8(I));
Result:=Integer(PtrInt(Group));
end;
if MoveToParent then begin Parent:=nil;
if ParentBase<>''then for I:=Player.Sub_0078EDEC-1 downto First do if SameText(Player.Sub_0078E3E8(I).Sub_007C7DB8, ParentBase)then begin Parent:=Player.Sub_0078E3E8(I);
Break end;
if Parent=nil then begin Index:=ParentIndex+First;
if(Index>=First)and(Index<Player.Sub_0078EDEC)then Parent:=Player.Sub_0078E3E8(Index)else Parent:=Player.Sub_0078E3E8(First);
end;
if Parent<>nil then begin for I:=Player.Sub_0078EDEC-1 downto First do begin Child:=Player.Sub_0078E3E8(I);
if Child<>Parent then Child.Sub_007CFED0(Parent);
end;
end;
Result:=Integer(PtrInt(Parent));
end;
end;
end;
end;

{ 0x6B2B60 }
function DScriptStandPatternWithAngleAdv(Handle:Integer;
const PatternName:AnsiString;
X,Z,Angle,MinAngle,MaxAngle:Single;
MakeGroup,MoveToParent:Boolean;
GroupName,ParentBase:AnsiString;
ParentIndex:Integer):Integer; stdcall;
var
  First: Integer;
  Group: TXGroup;
  Name: AnsiString;
  Parent: TXGameObject;
  Child: TXGameObject;
  Pattern: TXPattern;
  Player: TXPlayer;
  I: Integer;
  Index: Integer;
begin Result:=0;
if Sub_00705944.Project<>nil then begin Pattern:=Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(PatternName);
Player:=PlayerOf(Handle);
if(Pattern<>nil)and(Player<>nil)then begin First:=Player.Sub_0078EDEC;
Pattern.Sub_00755F30(Player, X, Z, Angle, MinAngle, MaxAngle, False);
if MakeGroup then begin if GroupName=''then Name:='group.'+IntToStr(Player.FGroups.Count)else Name:=GroupName;
Group:=Player.Sub_0078EE04;
Group.Name:=Name;
for I:=Player.Sub_0078EDEC-1 downto First do Group.Sub_007B1D74(Player.Sub_0078E3E8(I));
Result:=Integer(PtrInt(Group));
end;
if MoveToParent then begin Parent:=nil;
if ParentBase<>''then for I:=Player.Sub_0078EDEC-1 downto First do if SameText(Player.Sub_0078E3E8(I).Sub_007C7DB8, ParentBase)then begin Parent:=Player.Sub_0078E3E8(I);
Break end;
if Parent=nil then begin Index:=ParentIndex+First;
if(Index>=First)and(Index<Player.Sub_0078EDEC)then Parent:=Player.Sub_0078E3E8(Index)else Parent:=Player.Sub_0078E3E8(First);
end;
if Parent<>nil then begin for I:=Player.Sub_0078EDEC-1 downto First do begin Child:=Player.Sub_0078E3E8(I);
if Child<>Parent then Child.Sub_007CFED0(Parent);
end;
end;
Result:=Integer(PtrInt(Parent));
end;
end;
end;
end;

{ 0x6B2D98 }
function DScriptGetPatternMaskWidth(const patternname:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0: TXPattern;Selected1:Integer;
begin
 if (Sub_00705944.Project = nil) then goto Branch1;
 Value0 := Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(patternname);
 if (Value0=nil) then goto Missing;
 Result:=Value0.FWidth;
 goto Branch2;
 Missing:
 Selected1 := 0;
 Result:=Selected1;
 goto Branch2;
 Branch1:
 Selected1 := 0;
 Result:=Selected1;
 Branch2:
 ;
end;

{ 0x6B2DD4 }
function DScriptGetPatternMaskHeight(const patternname:AnsiString):Integer;stdcall;
label Missing,Branch1,Branch2;
var Value0: TXPattern;Selected1:Integer;
begin
 if (Sub_00705944.Project = nil) then goto Branch1;
 Value0 := Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(patternname);
 if (Value0=nil) then goto Missing;
 Result:=Value0.FHeight;
 goto Branch2;
 Missing:
 Selected1 := 0;
 Result:=Selected1;
 goto Branch2;
 Branch1:
 Selected1 := 0;
 Result:=Selected1;
 Branch2:
 ;
end;

{ 0x6B2E10 }
function DScriptGetPatternMaskValue(const patternname:AnsiString;i:Integer;j:Integer):Boolean;stdcall;
label Missing,Branch1,Branch2;
var Value0: TXPattern;Selected1:Integer;
begin
 if (Sub_00705944.Project = nil) then goto Branch1;
 Value0 := Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(patternname);
 if (Value0=nil) then goto Missing;
 Result:=Value0.Sub_00755B88(i, j);
 goto Branch2;
 Missing:
 Selected1 := 0;
 Result:=Boolean(Selected1);
 goto Branch2;
 Branch1:
 Selected1 := 0;
 Result:=Boolean(Selected1);
 Branch2:
 ;
end;

{ 0x6B2E54 }
function DScriptGetPatternOffsetX(const patternname:AnsiString):Single;stdcall;
label Missing,Branch1,Branch2;
var Value0: TXPattern;
begin
 if (Sub_00705944.Project = nil) then goto Branch1;
 Value0 := Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(patternname);
 if (Value0=nil) then goto Missing;
 Result := Value0.FOffsetX;
 goto Branch2;
 Missing:
 Result := 0;
 goto Branch2;
 Branch1:
 Result := 0;
 Branch2:
 ;
end;

{ 0x6B2E9C }
function DScriptGetPatternOffsetZ(const patternname:AnsiString):Single;stdcall;
label Missing,Branch1,Branch2;
var Value0: TXPattern;
begin
 if (Sub_00705944.Project = nil) then goto Branch1;
 Value0 := Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(patternname);
 if (Value0=nil) then goto Missing;
 Result := Value0.FOffsetZ;
 goto Branch2;
 Missing:
 Result := 0;
 goto Branch2;
 Branch1:
 Result := 0;
 Branch2:
 ;
end;

{ 0x6B2EE4 }
function DScriptGetPatternMaskStand(const patternname:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2;
var Value0: TXPattern;Selected1:Integer;
begin
 if (Sub_00705944.Project = nil) then goto Branch1;
 Value0 := Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(patternname);
 if (Value0=nil) then goto Missing;
 Result:=Value0.FPatternMaskStand;
 goto Branch2;
 Missing:
 Selected1 := 0;
 Result:=Boolean(Selected1);
 goto Branch2;
 Branch1:
 Selected1 := 0;
 Result:=Boolean(Selected1);
 Branch2:
 ;
end;

{ 0x6B2F24 }
function DScriptGetPatternInvMaskStand(const patternname:AnsiString):Boolean;stdcall;
label Missing,Branch1,Branch2;
var Value0: TXPattern;Selected1:Integer;
begin
 if (Sub_00705944.Project = nil) then goto Branch1;
 Value0 := Sub_00705944.Project.Resource.FPatternCollection.Sub_0075D11C(patternname);
 if (Value0=nil) then goto Missing;
 Result:=Value0.FPatternMaskReverceStand;
 goto Branch2;
 Missing:
 Selected1 := 0;
 Result:=Boolean(Selected1);
 goto Branch2;
 Branch1:
 Selected1 := 0;
 Result:=Boolean(Selected1);
 Branch2:
 ;
end;

{ 0x6B2F64 }
function DScriptGetPatternMapValue(i:Integer;j:Integer):Boolean;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00764DD4(TXPatternMask(Sub_00705944.Project.Resource.FPatternCollection.FField0603), i, j) else Result:=False;
end;

{ 0x6B2F9C }
procedure DScriptResetPatternMap(Value:Boolean); stdcall;
var
  Map: TXPatternMask;
  X: Integer;
  Y: Integer;
begin if Sub_00705944.Project<>nil then begin Map:=TXPatternMask(Sub_00705944.Project.Resource.FPatternCollection.FField0603);
for Y:=0 to Map.FieldA4-1 do for X:=0 to Map.FieldA0-1 do Map.Sub_00764E04(Y, X, Byte(Value));
end;
end;

{ 0x6B3010 }
procedure DScriptMapGeneratorSmoothTerrain(x:Integer;y:Integer;passes:Integer;radius:Single);stdcall;
label Missing;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Sub_00705944.Project.MapGen.Sub_00726AE8(x, y, passes, radius);
 Missing:
 ;
end;

{ 0x6B3044 }
procedure DScriptRaiseTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;delta:Single);stdcall;
label Missing;
var Value0: TXDMScript;
begin
 Value0 := Sub_00705944;
 if (Value0.Project = nil) then goto Missing;
 Sub_00705944.Project.GetTerrain.Sub_0080F4A8(x, y, round, mb, delta);
 Missing:
 ;
end;

{ 0x6B307C }
procedure DScriptLowerTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;delta:Single);stdcall;
label Missing;
var Value0: TXDMScript;
begin
 Value0 := Sub_00705944;
 if (Value0.Project = nil) then goto Missing;
 Sub_00705944.Project.GetTerrain.Sub_0080F5DC(x, y, round, mb, delta);
 Missing:
 ;
end;

{ 0x6B30B4 }
procedure DScriptPlateauTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;reproduce:Boolean);stdcall;
label Missing;
var Value0: TXDMScript;
begin
 Value0 := Sub_00705944;
 if (Value0.Project = nil) then goto Missing;
 Sub_00705944.Project.GetTerrain.Sub_0080F710(x, y, round, mb, reproduce);
 Missing:
 ;
end;

{ 0x6B30EC }
procedure DScriptSmoothTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer);stdcall;
label Missing;
var Value0: TXDMScript;
begin
 Value0 := Sub_00705944;
 if (Value0.Project = nil) then goto Missing;
 Sub_00705944.Project.GetTerrain.Sub_0080F848(x, y, round, mb);
 Missing:
 ;
end;

{ 0x6B3120 }
procedure DScriptRandomHeightTerrain(x:Integer;y:Integer;round:Boolean;mb:Integer;delta:Single);stdcall;
label Missing;
var Value0: TXDMScript;
begin
 Value0 := Sub_00705944;
 if (Value0.Project = nil) then goto Missing;
 Sub_00705944.Project.GetTerrain.Sub_0080F978(x, y, round, mb, delta);
 Missing:
 ;
end;

{ 0x6B3158 }
procedure DScriptPaintTerrain(X,Y:Single;
Tile,Cliff,Water:Integer;
Ramp:Boolean;
CliffApply,Level,Size:Integer;
Round,Reproduce:Boolean); stdcall;
var
  Settings: TMapTerrainPaint;
begin if Sub_00705944.Project<>nil then begin Settings.Field0:=Tile;
Settings.Field2:=Cliff;
Settings.Field4:=Water;
Settings.Field6:=Ramp;
Settings.Field7:=CliffApply;
Settings.Field8:=Level;
Settings.Field9:=Size;
Settings.FieldA:=Round;
Sub_00705944.Project.GetTerrain.Sub_0080EF04(Settings, Reproduce, X, Y);
end;
end;

{ 0x6B31C4 }
function DScriptGetHeightData(X,Y:Integer):Single; stdcall;
var
  CX: Integer;
  CY: Integer;
begin if Sub_00705944.Project<>nil then begin if not(Sub_004A6B30(X, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(Y, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2))then begin Result:=0;
Exit end;
CX:=X+Sub_00705944.Project.Map.FWidth div 2;
CY:=-Y+Sub_00705944.Project.Map.FHeight div 2;
Result:=Sub_00705944.Project.GetTerrain.TerrainData.Sub_0082EDCC(CX, CY);
end;
end;

{ 0x6B3300 }
procedure DScriptSetHeightData(const x, y: Integer; const cheightvalue: Single); stdcall;
var
  A, B: Integer;
begin
  if Sub_00705944.Project = nil then Exit;
  if Sub_004A6B30(x, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2) and
     Sub_004A6B30(y, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2) then
  begin
    A := Sub_00705944.Project.Map.FWidth div 2 + x;
    B := Sub_00705944.Project.Map.FHeight div 2 + -y;
    Sub_00705944.Project.GetTerrain.TerrainData.Sub_0082EE04(A, B, cheightvalue);
  end;
end;

{ 0x6B3428 }
function DScriptGetTerrainColorMode():Integer;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Ord(Sub_00705944.Project.GetTerrain.HeightField.FColorMode) else Result:=0;
end;

{ 0x6B3454 }
procedure DScriptSetTerrainColorMode(mode:Integer);stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.GetTerrain.HeightField.Sub_00818690(THeightFieldColorMode(mode));
end;

{ 0x6B3484 }
procedure DScriptGetTerrainColorData(X,Y:Integer;
var R,G,B,A:Single); stdcall;
var
  CX: Integer;
  CY: Integer;
  Color: TVector;
begin if(Sub_00705944.Project<>nil)and(Sub_004A6B30(X, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(Y, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2))then begin CX:=X+Sub_00705944.Project.Map.FWidth div 2;
CY:=-Y+Sub_00705944.Project.Map.FHeight div 2;
Color:=Sub_00705944.Project.GetTerrain.TerrainData.Sub_0082EBC0(CX, CY);
R:=Color[0];
G:=Color[1];
B:=Color[2];
A:=Color[3];
end;
end;

{ 0x6B35D8 }
procedure DScriptSetTerrainColorData(X,Y:Integer;
R,G,B,A:Single); stdcall;
var
  CX: Integer;
  CY: Integer;
  Color: TVector;
begin if(Sub_00705944.Project<>nil)and(Sub_004A6B30(X, -Sub_00705944.Project.Map.FWidth div 2, Sub_00705944.Project.Map.FWidth div 2)and Sub_004A6B30(Y, -Sub_00705944.Project.Map.FHeight div 2, Sub_00705944.Project.Map.FHeight div 2))then begin CX:=X+Sub_00705944.Project.Map.FWidth div 2;
CY:=-Y+Sub_00705944.Project.Map.FHeight div 2;
Sub_004A225C(Color, R, G, B, A);
Sub_00705944.Project.GetTerrain.TerrainData.Sub_0082EC0C(CX, CY, Color);
end;
end;

{ 0x6B3720 }
procedure DScriptTerrainUpdate(terrainupdate:Boolean;horizontexture:Boolean);stdcall;
label Missing,Branch1;
begin
 if (Sub_00705944.Project = nil) then goto Branch1;
 if (terrainupdate=False) then goto Missing;
 Sub_00705944.Project.GetRenderTree.Terrain.Sub_0080D024;
 Missing:
 if (horizontexture=False) then goto Branch1;
 if (Byte(Sub_00705944.Project.GetRenderTree.HorizonRender.Enabled)=0) then goto Branch1;
 Sub_00705944.Project.GetRenderTree.Terrain.HeightField.FCacheDirty := True;
 Sub_00778268(Sub_00705944.Project.GetRenderTree.HorizonRender);
 Branch1:
 ;
end;

{ 0x6B37AC }
function DScriptFindUniqIdByGameObject(gohnd:Integer):Integer;stdcall;
begin

 Result:=Sub_00705944.Project.Players.Sub_0078FA0C(TObject(PtrInt(gohnd)));
end;

{ 0x6B37C8 }
function DScriptFindGameObjectByUniqId(id:Integer):Integer;stdcall;
begin

 Result:=Integer(PtrInt(Sub_00705944.Project.Players.Sub_0078FA24(id)));
end;

{ 0x6B37E4 }
function DScriptPutDecalByName(X,Z:Single;
const Name:AnsiString):Integer; stdcall;
var
  Decal: TXDecal;
begin Decal:=Sub_00705944.Project.GetDecalManager.Sub_0080C680(Name);
if Decal<>nil then Decal.Position.Sub_00890D00(MakeAffine3(X, 0, Z));
Result:=Integer(PtrInt(Decal));
end;

{ 0x6B382C }
procedure DScriptDestroyDecalByHandle(Handle:Integer); stdcall;
var
  Decal: TXDecal;
begin Decal:=DecalOf(Handle);
if Decal<>nil then Decal.Destroy;
end;

{ 0x6B384C }
procedure DScriptSetVisibilityCulling(val:Boolean);stdcall;
label Missing,Branch1;
begin
 if (val=False) then goto Missing;
 Sub_00705944.Project.GetSpacePartition.SetSectorCulling(1);
 goto Branch1;
 Missing:
 Sub_00705944.Project.GetSpacePartition.SetSectorCulling(0);
 Branch1:
 ;
end;

{ 0x6B3884 }
function DScriptGetVisibilityCulling():Boolean;stdcall;
begin

 Result:=(Sub_00705944.Project.GetSpacePartition.FSectorCulling=1);
end;

{ 0x6B389C }
procedure DScriptSetObjectBasedVisibilityCulling(val:Boolean);stdcall;
label Missing,Branch1;
begin
 if (val=False) then goto Missing;
 Sub_00705944.Project.GetSpacePartition.SetSectorCulling(2);
 goto Branch1;
 Missing:
 Sub_00705944.Project.GetSpacePartition.SetSectorCulling(1);
 Branch1:
 ;
end;

{ 0x6B38D4 }
function DScriptGetObjectBasedVisibilityCulling():Boolean;stdcall;
begin

 Result:=(Sub_00705944.Project.GetSpacePartition.FSectorCulling=2);
end;

{ 0x6B38EC }
procedure DScriptSetTerrainBordersVisible(val:Boolean);stdcall;
begin

 Sub_00705944.Project.GetTerrain.FieldE8.SetVisible(val);
end;

{ 0x6B3910 }
function DScriptGetTerrainBordersVisible():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GetTerrain.FieldE8.Visible;
end;

{ 0x6B3928 }
procedure DScriptSetTerrainVisible(val:Boolean);stdcall;
label Missing,Branch1;
begin
 if (val=False) then goto Missing;
 Sub_00705944.Project.GetTerrain.HeightField.FDrawMode := 0;
 Sub_00705944.Project.GetTerrain.HeightField.SetVisible(True);
 goto Branch1;
 Missing:
 Sub_00705944.Project.GetTerrain.HeightField.FTriangleCount := 0;
 Sub_00705944.Project.GetTerrain.HeightField.FDrawMode := 2;
 Sub_00705944.Project.GetTerrain.HeightField.SetVisible(False);
 Branch1:
 ;
end;

{ 0x6B39BC }
function DScriptGetTerrainVisible():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GetTerrain.HeightField.Visible;
end;

{ 0x6B39D4 }
procedure DScriptSetTerrainRayCastPrecison(val:Single);stdcall;
begin

 Sub_00705944.Project.GetTerrain.RayCastPrecision := val;
end;

{ 0x6B39F4 }
function DScriptGetTerrainRayCastPrecison():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GetTerrain.RayCastPrecision;
end;

{ 0x6B3A10 }
procedure DScriptViewerBufferRender; stdcall;
begin
  try
    if Sub_00705944.Project <> nil then
      Sub_00705944.Project.Viewer.Sub_0057D3B0(nil);
  except
    Sub_00705944.Project.Sub_0071749C;
  end;
end;

{ 0x6B3A68 }
procedure DScriptViewerBufferInvalidate; stdcall;
begin
  try
    if Sub_00705944.Project <> nil then
      Sub_00705944.Project.Viewer.Sub_0057D060;
  except
    Sub_00705944.Project.Sub_0071749C;
  end;
end;

{ 0x6B3AC0 }
procedure DScriptViewerBufferUpdate; stdcall;
begin
  try
    if Sub_00705944.Project <> nil then
      Sub_00705944.Project.Viewer.Sub_0057D2F4;
  except
    Sub_00705944.Project.Sub_0071749C;
  end;
end;

{ 0x6B3B18 }
procedure DScriptCadencerProgressDeltaTime; stdcall;
begin
  try
    if Sub_00705944.Project <> nil then
      Sub_00705944.Project.Cadencer.Sub_0050AE4C;
  except
    Sub_00705944.Project.Sub_0071749C;
  end;
end;

{ 0x6B3B70 }
procedure DScriptCadencerReset; stdcall;
begin
  try
    if Sub_00705944.Project <> nil then
      Sub_00705944.Project.Cadencer.Sub_0050B6F8;
  except
    Sub_00705944.Project.Sub_0071749C;
  end;
end;

{ 0x6B3BC8 }
procedure DScriptCadencerProgress; stdcall;
begin
  try
    if Sub_00705944.Project <> nil then
      Sub_00705944.Project.Cadencer.Sub_0050B090;
  except
    Sub_00705944.Project.Sub_0071749C;
  end;
end;

{ 0x6B3C20 }
function DScriptGetCadencerSleepLength():Integer;stdcall;
label Missing;
begin
 if (Sub_00705944.Project = nil) then goto Missing;
 Result:=Sub_00705944.Project.Cadencer.SleepLength;
 Exit;
 Missing:
 Result:=-1;
 ;
end;

{ 0x6B3C40 }
procedure DScriptSetCadencerSleepLength(v:Integer);stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.Cadencer.SleepLength := v;
end;

{ 0x6B3C64 }
function DScriptGetCadencerTimeMultiplier:Single; stdcall;
begin if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.Cadencer.TimeMultiplier else Result:=1;
end;

{ 0x6B3C90 }
procedure DScriptSetCadencerTimeMultiplier(Value:Single); stdcall;
begin if Sub_00705944.Project<>nil then Sub_00705944.Project.Cadencer.TimeMultiplier := Value;
end;

{ 0x6B3CBC }
function DScriptGetCadencerMode:Integer; stdcall;
begin if Sub_00705944.Project<>nil then Result:=Ord(Sub_00705944.Project.Cadencer.Mode) else Result:=1;
end;

{ 0x6B3CE0 }
procedure DScriptSetCadencerMode(v:Integer);stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.Cadencer.Mode := TOSWCadencerMode(Byte(v));
end;

{ 0x6B3D08 }
procedure DScriptCadencerRestart();stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.Cadencer.Sub_0050B72C;
end;

{ 0x6B3D24 }
function DScriptASAPCadencerCount():Integer;stdcall;
begin
 Result:=Sub_0050A70C;
end;

{ 0x6B3D2C }
procedure DScriptUnlockUpdating();stdcall;
begin

 if Sub_00705944.Project<>nil then Sub_00705944.Project.Sub_0071749C;
end;

{ 0x6B3D48 }
function DScriptFramesPerSecond():Single;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.Viewer.Sub_0057D10C else Result:=0.0;
end;

{ 0x6B3D74 }
function DScriptFramesPerSecondText(decimals:Integer):AnsiString;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.Viewer.Sub_0057D15C(decimals) else Result:='';
end;

{ 0x6B3DAC }
procedure DScriptGetPerformanceView(var OutTotal,OutRender,OutProgress,OutSend,OutReceive:Boolean); stdcall;
begin with Sub_00705944.Project.GetRender.FRenderTree do begin OutTotal:=FPerfView.Visible;
OutRender:=FPerfViewRender.Visible;
OutProgress:=FPerfViewProgress.Visible;
if FPerfViewLanSend<>nil then OutSend:=FPerfViewLanSend.Visible else OutSend:=False;
if FPerfViewLanRecv<>nil then OutReceive:=FPerfViewLanRecv.Visible else OutReceive:=False;
end;
end;

{ 0x6B3E20 }
procedure DScriptSetPerformanceView(atotal:Boolean;arender:Boolean;aprogress:Boolean;alansend:Boolean;alanrecv:Boolean);stdcall;
begin
 Sub_00705944.Project.Sub_00717D8C(atotal, arender, aprogress, alansend, alanrecv);
 ;
end;

{ 0x6B3E48 }
procedure DScriptDecalSetManagerBuildConnections(Name:AnsiString;
Switched,ModifyPattern,UpdateHorizon:Boolean;
Key:Integer); stdcall;
begin if Sub_00705944.Project<>nil then begin if Key<>0 then Sub_00705944.Project.GlobalMapGen.FRandKey:=Key;
Sub_00705944.Project.DecalSetManager.Sub_00808580(Name, Sub_00705944.F58, nil, nil, Switched, ModifyPattern);
if UpdateHorizon then Sub_00705944.Project.GetRenderTree.HorizonRender.Sub_00778268;
end;
end;

{ 0x6B3EFC }
procedure DScriptDecalSetManagerBuildConnections64(Name:AnsiString;
Switched,ModifyPattern,UpdateHorizon:Boolean;
Low,High:Integer); stdcall;
begin if Sub_00705944.Project<>nil then begin if (Low<>0)and(High<>0) then Sub_00705944.Project.GlobalMapGen.FRandKey:=Sub_008484AC(Low, High);
Sub_00705944.Project.DecalSetManager.Sub_00808580(Name, Sub_00705944.F58, nil, nil, Switched, ModifyPattern);
if UpdateHorizon then Sub_00705944.Project.GetRenderTree.HorizonRender.Sub_00778268;
end;
end;

{ 0x6B3FC0 }
function DScriptAddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle: Single;
  const libdecalname, decalname: AnsiString): Integer; stdcall;
var
  Decal: TXDecal;
  Obj: TXGameObject;
  V: TAffineVector;
begin
  if libdecalname <> '' then
    Decal := Sub_00705944.Project.GetDecalManager.Sub_0080C680(libdecalname)
  else
    Decal := Sub_00705944.Project.GetDecalManager.Sub_0080C5D0;
  if Decal <> nil then
  begin
    if decalname <> '' then
      Decal.Name := decalname;
    Decal.SetTexRollAngle(texrollangle);
    V := MakeAffine3(x, 0, z);
    Decal.Position.Sub_00890D00(V);
    if parenthnd <> 0 then
    begin
      Obj := GameObjectOf(parenthnd);
      if Obj <> nil then
      begin
        Obj.FDecal := Decal;
        Decal.Tag := Integer(PtrInt(Obj));
        Obj.Sub_007C7FE8(Obj.Position);
      end;
    end;
  end;
  Result := Integer(PtrInt(Decal));
end;

{ 0x6B406C }
procedure DScriptGetDecalDataByHandle(Handle:Integer;
var W,H,OutX,OutZ,OffsetX,OffsetY,ScaleX,ScaleY,TextureX,TextureY,Angle,Epsilon:Single;
var Rotate,Scaling,Offset,OffsetRotation:Boolean;
var MaterialName,Name:AnsiString); stdcall;
var
  Decal: TXDecal;
begin Decal:=DecalOf(Handle);
if Decal<>nil then begin W:=Decal.Width;
H:=Decal.Height;
begin OutX:=Decal.Position.FCoords[0];
OutZ:=Decal.Position.FCoords[2];
end;
OffsetX:=Decal.FTexOffset[0];
OffsetY:=Decal.FTexOffset[1];
ScaleX:=Decal.FScale[0];
ScaleY:=Decal.FScale[1];
TextureX:=Decal.FTexScale[0];
TextureY:=Decal.FTexScale[1];
Angle:=Decal.GetTexRollAngle;
Epsilon:=Decal.Epsilon;
Rotate:=Decal.TexRotateEnable;
Scaling:=Decal.TexScaleEnable;
Offset:=Decal.TexOffsetEnable;
OffsetRotation:=Decal.TexOffsetByRotate;
MaterialName:=Decal.Material.LibMaterialName;
Name:=Decal.Name;
end;
end;

{ 0x6B415C }
procedure DScriptSetDecalDataByHandle(Handle:Integer;
W,H,X,Z,OffsetX,OffsetY,ScaleX,ScaleY,TextureX,TextureY,Angle,Epsilon:Single;
Rotate,Scaling,Offset,OffsetRotation:Boolean;
MaterialName,Name:AnsiString); stdcall;
var
  Decal: TXDecal;
begin Decal:=DecalOf(Handle);
if Decal<>nil then begin Decal.SetWidth(W);
Decal.SetHeight(H);
Decal.Position.Sub_00890D34(0, X);
Decal.Position.Sub_00890D34(2, Z);
Decal.FTexOffset:=MakeAffine3(OffsetX, OffsetY, Decal.FTexOffset[2]);
Decal.Sub_0080B208(MakeAffine3(ScaleX, ScaleY, Decal.FScale[2]));
Decal.FTexScale:=MakeAffine3(TextureX, TextureY, Decal.FTexScale[2]);
Decal.SetTexRollAngle(Angle);
Decal.SetEpsilon(Epsilon);
Decal.TexRotateEnable:=Rotate;
Decal.TexScaleEnable:=Scaling;
Decal.TexOffsetEnable:=Offset;
Decal.TexOffsetByRotate:=OffsetRotation;
Decal.Material.SetLibMaterialName(MaterialName);
Decal.Name:=Name;
end;
end;

{ 0x6B42C4 }
function DScriptGetDecalNameByHandle(dechnd:Integer):AnsiString;stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Result:=Obj.Name else Result:='';
end;

{ 0x6B42FC }
procedure DScriptSetDecalNameByHandle(dechnd:Integer;decname:AnsiString);stdcall;
label Missing;
var Owner0: TXDecal;
begin
 Owner0 := DecalOf(dechnd);
 if Owner0<>nil then begin
 Owner0.Name := decname;
 end;
 Missing:
 ;
end;

{ 0x6B435C }
procedure DScriptGetDecalPositionByHandle(Handle:Integer;
var OutX,OutZ:Single); stdcall;
var
  Decal: TXDecal;
begin Decal:=DecalOf(Handle);
if Decal<>nil then begin OutX:=Decal.Position.FCoords[0];
OutZ:=Decal.Position.FCoords[2];
end;
end;

{ 0x6B438C }
procedure DScriptSetDecalPositionByHandle(Handle:Integer;
X,Z:Single); stdcall;
var
  Decal: TXDecal;
begin Decal:=DecalOf(Handle);
if Decal<>nil then Decal.Position.Sub_00890D00(MakeAffine3(X, Decal.Position.FCoords[1], Z));
end;

{ 0x6B43D0 }
function DScriptGetDecalTexRollAngleByHandle(dechnd:Integer):Single;stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Result:=Obj.GetTexRollAngle else Result:=0.0;
end;

{ 0x6B4400 }
procedure DScriptSetDecalTexRollAngleByHandle(dechnd:Integer;texrollangle:Single);stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Obj.SetTexRollAngle(texrollangle);
end;

{ 0x6B4420 }
function DScriptGetDecalTexFlipVerticalByHandle(dechnd:Integer):Boolean;stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Result:=Obj.TexFlipVertical else Result:=False;
end;

{ 0x6B4444 }
procedure DScriptSetDecalTexFlipVerticalByHandle(dechnd:Integer;texflipvertical:Boolean);stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Obj.TexFlipVertical := texflipvertical;
end;

{ 0x6B4468 }
function DScriptGetDecalParentHndByHandle(dechnd:Integer):Integer;stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Result:=Obj.Tag else Result:=0;
end;

{ 0x6B4488 }
procedure DScriptSetDecalParentHndByHandle(Handle,ParentHandle:Integer); stdcall;
var
  Decal: TXDecal;
  OldParent: TXGameObject;
  NewParent: TXGameObject;
begin Decal:=DecalOf(Handle);
if Decal<>nil then begin OldParent:=GameObjectOf(Integer(Decal.Tag));
NewParent:=GameObjectOf(ParentHandle);
if OldParent<>nil then begin OldParent.FDecal:=nil;
Decal.Tag:=0;
end;
if NewParent<>nil then begin NewParent.FDecal:=Decal;
Decal.Tag:=PtrInt(NewParent);
end;
end;
end;

{ 0x6B44E0 }
procedure DScriptDoDecalPositionChangedByHandle(dechnd:Integer);stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Obj.Sub_004CB948(Obj.Position);
end;

{ 0x6B4504 }
procedure DScriptDoDecalSeasonChangedByHandle(dechnd:Integer);stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Obj.Sub_0080B0CC;
end;

{ 0x6B4524 }
function DScriptDecalManagerGetDecalIndexByHandle(dechnd:Integer):Integer;stdcall;
label Missing,Branch1;
var Owner0: TXDecal;
begin
 Owner0 := DecalOf(dechnd);
 if Owner0=nil then goto Missing;
 Result:=Sub_00705944.Project.GetDecalManager.Sub_0080C9CC(Owner0);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{ 0x6B455C }
function DScriptDecalManagerGetDecalHandleByName(decname:AnsiString):Integer;stdcall;
var Value0:Integer;
begin
 Value0 := Integer(PtrInt(Sub_00705944.Project.GetDecalManager.Sub_0080C874(decname)));
 Result:=Value0;
 ;
end;

{ 0x6B45B4 }
function DScriptDecalManagerGetDecalHandleByNameExt(decname:AnsiString;libmatname:AnsiString):Integer;stdcall;
var Value0:Integer;
begin
 Value0 := Integer(PtrInt(Sub_00705944.Project.GetDecalManager.Sub_0080C904(decname, libmatname)));
 Result:=Value0;
 ;
end;

{ 0x6B461C }
function DScriptDecalManagerGetDecalHandleByIndex(decindex:Integer):Integer;stdcall;
begin

 Result:=Integer(PtrInt(Sub_00705944.Project.GetDecalManager.Sub_0080C858(decindex)));
end;

{ 0x6B4638 }
function DScriptDecalManagerGetDecalCount():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.GetDecalManager.GetCount;
end;

{ 0x6B464C }
procedure DScriptDecalManagerClear();stdcall;
begin

 Sub_00705944.Project.GetDecalManager.Sub_0080C5C4;
end;

{ 0x6B4660 }
procedure DScriptAddObjectToDestroyList(handle:Integer);stdcall;
begin

 Sub_00705944.Project.GetSpacePartition.QueueFree(TObject(PtrInt(handle)));
end;

{ 0x6B467C }
function DScriptIsEditor: Boolean; stdcall;
begin
  Result := False;
end;

{ 0x6B4680 }
function DScriptIsEngine: Boolean; stdcall;
begin
  Result := True;
end;

{ 0x6B4684 }
function DScriptIsEditorAIX: Boolean; stdcall;
begin
  Result := False;
end;

{ 0x6B4688 }
function DScriptApplicationInvalidate(FramesPerSecond:Single):Boolean; stdcall;
begin if Sub_00705944.Project.Viewer.Sub_0057D10C<FramesPerSecond then begin Sub_00705944.Project.Cadencer.Sub_0050B090;
Sub_00705944.Project.Viewer.Sub_0057D060;
Result:=True;
end else begin Sub_00705944.Project.Viewer.Sub_0057D1EC(0);
Result:=False;
end;
end;

{ 0x6B46E0 }
procedure DScriptApplicationProcessMessages();stdcall;
begin

 Sub_00705944.Project.Sub_00718044;
end;

{ 0x6B46F0 }
function DScriptFrameCount():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.Viewer.Sub_0057D080;
end;

{ 0x6B4704 }
function DScriptLastFrameTime():Single;stdcall;
begin

 Result:=Sub_00705944.Project.Viewer.Sub_0057D0BC;
end;

{ 0x6B4720 }
procedure DScriptResetPerformanceMonitor();stdcall;
begin

 Sub_00705944.Project.Viewer.Sub_0057D1B8;
end;

{ 0x6B4734 }
function DScriptGetAppSaveDirectoryPath():AnsiString;stdcall;
begin
 Result:=Sub_00891EE0;
end;

{ 0x6B4744 }
function DScriptGetFogEnable():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.Viewer.GetBuffer.FogEnable;
end;

{ 0x6B475C }
procedure DScriptSetFogEnable(val:Boolean);stdcall;
begin

 Sub_00705944.Project.Viewer.GetBuffer.SetFogEnable(val);
end;

{ 0x6B477C }
procedure DScriptResourceLODActorLibraryFullRequestPools; stdcall;
var
  I: Integer;
  J: Integer;
begin for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do begin Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDB4;
Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CED7C;
end;
end;

{ 0x6B4804 }
procedure DScriptResourceLODActorLibraryFullReload; stdcall;
var
  I: Integer;
  J: Integer;
  K: Integer;
begin for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDB4;
for K:=0 to TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Count-1 do if TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Sub_00567E34(K).GetLODActorLoaded then begin TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Sub_00567E34(K).Sub_00567E0C;
TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Sub_00567E34(K).Sub_00567DB0;
end;
for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CED7C;
end;

{ 0x6B4950 }
procedure DScriptResourceLODActorLibraryDestroyImposterHandles();stdcall;
begin

 TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Sub_005682EC;
end;

{ 0x6B4968 }
function DScriptGetResourceLODActorLibraryCount():Integer;stdcall;
begin

 Result:=TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Count;
end;

{ 0x6B4980 }
function DScriptGetResourceLODActorLibraryLibActorNameByIndex(index:Integer):AnsiString;stdcall;
var Obj: TXLODActorLibItem;
begin
 Obj := TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Sub_00567E34(index);
 if Obj<>nil then Result:=Obj.GetLibActorName else Result:='';
end;

{ 0x6B49C0 }
function DScriptGetResourceLODActorLibraryLibActorHandleByIndex(index:Integer):Integer;stdcall;
var Obj: TXLODActorLibItem;
begin
 Obj := TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Sub_00567E34(index);
 if Obj<>nil then Result:=Integer(PtrInt(Pointer(Obj.LODActor))) else Result:=0;
end;

{ 0x6B49EC }
procedure DScriptResourceTexturesReload();stdcall;
begin
 Sub_00705944.Project.Resource.Sub_00754088(True);
 ;
end;

{ 0x6B4A00 }
procedure DScriptGetResourceTexturesLODBias(Name,LibraryName:AnsiString;
Handle:Integer;
var Enabled:Boolean;
var Minimum,Maximum:Single;
var BaseLevel,MaxLevel:Integer); stdcall;
var
  Obj: TXGameObject;
  Material: TOSWLibMaterial;
begin if Handle<>0 then Obj:=GameObjectOf(Handle)else Obj:=nil;
if Obj<>nil then Material:=TOSWLibMaterial(Obj.Sub_007CCF9C) else Material:=TXMaterialLibraryInterfaceCollection(Sub_00705944.Project.Resource.FMaterialLibraryInterfaceCollection).Sub_00871580(Name, LibraryName);
if Material<>nil then begin Enabled:=Material.Material.GetTexture.MipmapControlEnabled;
Minimum:=Material.Material.GetTexture.MipmapControlMinLOD;
Maximum:=Material.Material.GetTexture.MipmapControlMaxLOD;
BaseLevel:=Material.Material.GetTexture.MipmapControlBaseLevel;
MaxLevel:=Material.Material.GetTexture.MipmapControlMaxLevel;
end;
end;

{ 0x6B4AEC }
procedure DScriptSetResourceTexturesLODBias(Name,LibraryName:AnsiString;
Handle:Integer;
Enabled:Boolean;
Minimum,Maximum:Single;
BaseLevel,MaxLevel:Integer); stdcall;
var
  Obj: TXGameObject;
  Material: TOSWLibMaterial;
begin if Handle<>0 then Obj:=GameObjectOf(Handle)else Obj:=nil;
if Obj<>nil then Material:=TOSWLibMaterial(Obj.Sub_007CCF9C) else Material:=TXMaterialLibraryInterfaceCollection(Sub_00705944.Project.Resource.FMaterialLibraryInterfaceCollection).Sub_00871580(Name, LibraryName);
if Material<>nil then begin Material.Material.GetTexture.MipmapControlEnabled := Enabled;
Material.Material.GetTexture.MipmapControlMinLOD := Minimum;
Material.Material.GetTexture.MipmapControlMaxLOD := Maximum;
Material.Material.GetTexture.MipmapControlBaseLevel := BaseLevel;
Material.Material.GetTexture.MipmapControlMaxLevel := MaxLevel;
Material.Material.GetTexture.Sub_004ED22C;
Material.Requested := False;
end;
end;

{ 0x6B4BE4 }
function DScriptGetOGLTextureLODBias():Single;stdcall;
begin
 Result:=G008F4C90;
 ;
end;

{ 0x6B4BF4 }
procedure DScriptSetOGLTextureLODBias(bias:Single);stdcall;
begin
 G008F4C90 := bias;
 ;
end;

{ 0x6B4C08 }
function DScriptGetLibActorHandleByLibActorName(Name:AnsiString):Integer; stdcall;
var
  Entry: TXLODActorLibItem;
begin Entry:=TXLODActorLibrary(Sub_00705944.Project.Resource.FLODActorLibrary).Sub_00567E5C(Name);
if Entry<>nil then Result:=Integer(PtrInt(Entry.LODActor)) else Result:=0;
end;

{ 0x6B4C6C }
procedure DScriptLibActorReloadByHandle(Handle:Integer); stdcall;
var
  Actor: TXLODActor;
  I: Integer;
  J: Integer;
begin Actor:=LODActorOf(Handle);
if Actor<>nil then begin for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEE34(Actor);
TXLODActorLibItem(Actor.LibItemOwner).Sub_00567E0C;
TXLODActorLibItem(Actor.LibItemOwner).Sub_00567DB0;
for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDEC(Actor);
end;
end;

{ 0x6B4D84 }
procedure DScriptLibActorRequestPoolsByHandle(Handle:Integer); stdcall;
var
  Actor: TXLODActor;
  I: Integer;
  J: Integer;
begin Actor:=LODActorOf(Handle);
if Actor<>nil then begin for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEE34(Actor);
for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDEC(Actor);
end;
end;

{ 0x6B4E80 }
procedure DScriptLibActorLoadByHandle(Handle:Integer;
FileName:AnsiString); stdcall;
var
  Actor: TXLODActor;
  I: Integer;
  J: Integer;
begin Actor:=LODActorOf(Handle);
if Actor<>nil then begin for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEE34(Actor);
TXLODActorLibItem(Actor.LibItemOwner).Sub_00567E0C;
TXLODActorLibItem(Actor.LibItemOwner).LODActorFileName := FileName;
TXLODActorLibItem(Actor.LibItemOwner).Sub_00567DB0;
for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDEC(Actor);
end;
end;

{ 0x6B4FDC }
procedure DScriptLibActorSaveByHandle(libactorhandle:Integer;filename:AnsiString);stdcall;
label Missing;
var Value0: TXLODActor;
begin
 Value0 := LODActorOf(libactorhandle);
 if (Value0=nil) then goto Missing;
 Value0.Sub_00564518(filename);
 Missing:
 ;
end;

{ 0x6B5034 }
procedure DScriptLibActorGetMeshPoolDistIMByHandle(libactorhandle:Integer);stdcall;
var Obj: TXLODActor;
begin
 Obj := LODActorOf(libactorhandle);
 if Obj<>nil then Obj.Sub_00567064;
end;

{ 0x6B5054 }
procedure DScriptLibActorPrepareDistanceMaxByHandle(libactorhandle:Integer);stdcall;
var Obj: TXLODActor;
begin
 Obj := LODActorOf(libactorhandle);
 if Obj<>nil then Obj.Sub_00567430;
end;

{ 0x6B5074 }
procedure DScriptLibActorDestroyImposterHandlesByHandle(libactorhandle:Integer);stdcall;
var Obj: TXLODActor;
begin
 Obj := LODActorOf(libactorhandle);
 if Obj<>nil then Obj.Sub_005673D0;
end;

{ 0x6B5094 }
procedure DScriptLibActorShaderLODListCalcMinMaxByHandle(libactorhandle:Integer;var min:Single;var max:Single;var minim:Single;var maxim:Single);stdcall;
var Obj: TXLODActor;
begin
 Obj := LODActorOf(libactorhandle);
 if Obj<>nil then Obj.ShaderLODList.Sub_00546C34;
end;

{ 0x6B50B8 }
function DScriptGetLibActorDistanceMaxByHandle(libactorhandle:Integer):Single;stdcall;
var Obj: TXLODActor;
begin
 Obj := LODActorOf(libactorhandle);
 if Obj<>nil then Result:=Obj.DistanceMax else Result:=0.0;
end;

{ 0x6B50E8 }
procedure DScriptSetLibActorDistanceMaxByHandle(libactorhandle:Integer;distmax:Single);stdcall;
var Obj: TXLODActor;
begin
 Obj := LODActorOf(libactorhandle);
 if Obj<>nil then Obj.SetDistanceMax(distmax);
end;

{ 0x6B5108 }
procedure DScriptGetLibActorMeshPoolDataByHandle(Handle:Integer;
var Pooled:Boolean;
var ChildPooled:Integer;
var MinDistance,MaxDistance,ChildMaxDistance:Single); stdcall;
var
  Actor: TXLODActor;
begin Actor:=LODActorOf(Handle);
if Actor<>nil then begin Pooled:=Actor.MeshPooled;
ChildPooled:=Ord(Actor.MeshChildPooled);
MinDistance:=Actor.MeshPoolMinDist;
MaxDistance:=Actor.MeshPoolMaxDist;
ChildMaxDistance:=Actor.MeshChildPoolMaxDist;
end;
end;

{ 0x6B515C }
procedure DScriptSetLibActorMeshPoolDataByHandle(Handle:Integer;
Pooled:Boolean;
ChildPooled:Integer;
MinDistance,MaxDistance,ChildMaxDistance:Single); stdcall;
var
  Actor: TXLODActor;
  I: Integer;
  J: Integer;
begin Actor:=LODActorOf(Handle);
if Actor<>nil then begin for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEE34(Actor);
Actor.MeshPooled:=Pooled;
Actor.MeshChildPooled:=TXPoolOption(Byte(ChildPooled));
Actor.SetMeshPoolMinDist(MinDistance);
Actor.SetMeshPoolMaxDist(MaxDistance);
Actor.SetMeshChildPoolMaxDist(ChildMaxDistance);
for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDEC(Actor);
end;
end;

{ 0x6B5290 }
procedure DScriptGetLibActorShaderLODListDataByHandle(Handle:Integer;
var OutEnabled:Boolean;
var OutChildPooled:Integer;
var OutChildMaxDistance:Single); stdcall;
var
  Actor: TXLODActor;
begin Actor:=LODActorOf(Handle);
if Actor<>nil then with Actor do begin OutEnabled:=FShaderLODList.FEnabled;
OutChildPooled:=FShaderLODList.FChildPooled;
OutChildMaxDistance:=FShaderLODList.FChildPoolMax;
end;
end;

{ 0x6B52CC }
procedure DScriptSetLibActorShaderLODListDataByHandle(Handle:Integer;
Enabled:Boolean;
ChildPooled:Integer;
ChildMaxDistance:Single); stdcall;
var
  Actor: TXLODActor;
  I: Integer;
  J: Integer;
begin Actor:=LODActorOf(Handle);
if Actor<>nil then begin for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEE34(Actor);
Actor.FShaderLODList.FEnabled:=Enabled;
Actor.FShaderLODList.FChildPooled:=Byte(ChildPooled);
Actor.FShaderLODList.Sub_005469B4(ChildMaxDistance);
for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDEC(Actor);
end;
end;

{ 0x6B53E4 }
procedure DScriptLibActorShaderLODListClearByHandle(libactorhandle:Integer);stdcall;
var Obj: TXLODActor;
begin
 Obj := LODActorOf(libactorhandle);
 if Obj<>nil then Obj.ShaderLODList.Sub_00546B10;
end;

{ 0x6B5408 }
function DScriptLibActorShaderLODListAddByHandle(Handle:Integer):Integer; stdcall;
var
  Actor: TXLODActor;
begin Actor:=LODActorOf(Handle);
if Actor<>nil then begin Actor.ShaderLODList.Sub_00546B28;
Result:=Actor.ShaderLODList.Sub_00546B4C-1;
end else Result:=-1;
end;

{ 0x6B5440 }
function DScriptGetLibActorShaderLODListCountByHandle(libactorhandle:Integer):Integer;stdcall;
var Obj: TXLODActor;
begin
 Obj := LODActorOf(libactorhandle);
 if Obj<>nil then Result:=Obj.ShaderLODList.Sub_00546B4C else Result:=0;
end;

{ 0x6B5468 }
procedure DScriptGetLibActorShaderLODDataByHandleByIndex(Handle,Index:Integer;
var ShaderID,ShaderIDNoBones,ShaderIDIm:Integer;
var MaterialDisabled,NoRender:Boolean;
var MinDistance,MaxDistance,MinImDistance,MaxImDistance:Single); stdcall;
var
  Actor: TXLODActor;
  Entry: TXShaderLOD;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.ShaderLODList.Sub_00546B4C)then begin Entry:=Actor.ShaderLODList.Sub_00546B1C(Index);
ShaderID:=Entry.FShaderID;
ShaderIDNoBones:=Entry.FShaderIDNoBones;
ShaderIDIm:=Entry.FShaderIDIM;
MaterialDisabled:=Entry.FMatDisableInIMMode;
NoRender:=Entry.FNoRenderInIMMode;
MinDistance:=Entry.FMinDist;
MaxDistance:=Entry.FMaxDist;
MinImDistance:=Entry.FMinDistIM;
MaxImDistance:=Entry.FMaxDistIM;
end;
end;

{ 0x6B54F4 }
procedure DScriptSetLibActorShaderLODDataByHandleByIndex(Handle,Index:Integer;
var ShaderID,ShaderIDNoBones,ShaderIDIm:Integer;
var MaterialDisabled,NoRender:Boolean;
var MinDistance,MaxDistance,MinImDistance,MaxImDistance:Single); stdcall;
var
  Actor: TXLODActor;
  Entry: TXShaderLOD;
  I: Integer;
  J: Integer;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.ShaderLODList.Sub_00546B4C)then begin for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEE34(Actor);
Entry:=Actor.ShaderLODList.Sub_00546B1C(Index);
Entry.FShaderID:=ShaderID;
Entry.FShaderIDNoBones:=ShaderIDNoBones;
Entry.FShaderIDIM:=ShaderIDIm;
Entry.FMatDisableInIMMode:=MaterialDisabled;
Entry.FNoRenderInIMMode:=NoRender;
Entry.Sub_00546540(MinDistance);
Entry.Sub_00546568(MaxDistance);
Entry.Sub_00546590(MinImDistance);
Entry.Sub_005465B8(MaxImDistance);
Actor.ShaderLODList.Sub_00546C34;
Actor.SetDistanceMax(Actor.ShaderLODList.FMaxDist);
for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDEC(Actor);
end;
end;

{ 0x6B569C }
procedure DScriptLibActorDynamicUniformsClearByHandle(Handle:Integer); stdcall;
var
  Actor: TXLODActor;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Actor.DynamicUniforms<>nil)then begin TXDynamicUniforms(Actor.DynamicUniforms).Sub_008590D4;
end;
end;

{ 0x6B56C8 }
function DScriptLibActorDynamicUniformsAddByHandle(Handle:Integer):Integer; stdcall;
var
  Actor: TXLODActor;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Actor.DynamicUniforms<>nil)then begin TXDynamicUniforms(Actor.DynamicUniforms).Sub_008590EC;
Result:=TXDynamicUniforms(Actor.DynamicUniforms).Sub_00859110-1;
end else Result:=-1;
end;

{ 0x6B570C }
function DScriptGetLibActorDynamicUniformsCountByHandle(Handle:Integer):Integer; stdcall;
var
  Actor: TXLODActor;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Actor.DynamicUniforms<>nil)then begin Result:=TXDynamicUniforms(Actor.DynamicUniforms).Sub_00859110;
end else Result:=0;
end;

{ 0x6B573C }
procedure DScriptGetLibActorDynamicUniformsDataByHandleByIndex(Handle,Index:Integer;
var UniformIndex:Integer;
var V0X,V0Y,V0Z,V0W,V1X,V1Y,V1Z,V1W,V2X,V2Y,V2Z,V2W,V3X,V3Y,V3Z,V3W:Single); stdcall;
var
  Actor: TXLODActor;
  Entry: TXDynamicUniform;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Actor.DynamicUniforms<>nil)and(Index>=0)and(Index<TXDynamicUniforms(Actor.DynamicUniforms).Sub_00859110)then begin Entry:=TXDynamicUniforms(Actor.DynamicUniforms).Sub_008590E0(Index);
UniformIndex:=Entry.FIndex;
V0X:=Entry.FValue[0][0];
V0Y:=Entry.FValue[0][1];
V0Z:=Entry.FValue[0][2];
V0W:=Entry.FValue[0][3];
V1X:=Entry.FValue[1][0];
V1Y:=Entry.FValue[1][1];
V1Z:=Entry.FValue[1][2];
V1W:=Entry.FValue[1][3];
V2X:=Entry.FValue[2][0];
V2Y:=Entry.FValue[2][1];
V2Z:=Entry.FValue[2][2];
V2W:=Entry.FValue[2][3];
V3X:=Entry.FValue[3][0];
V3Y:=Entry.FValue[3][1];
V3Z:=Entry.FValue[3][2];
V3W:=Entry.FValue[3][3];
end;
end;

{ 0x6B5820 }
procedure DScriptSetLibActorDynamicUniformsDataByHandleByIndex(Handle,Index,UniformIndex:Integer;
V0X,V0Y,V0Z,V0W,V1X,V1Y,V1Z,V1W,V2X,V2Y,V2Z,V2W,V3X,V3Y,V3Z,V3W:Single); stdcall;
var
  Actor: TXLODActor;
  Entry: TXDynamicUniform;
  Value: TMatrix;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Actor.DynamicUniforms<>nil)and(Index>=0)and(Index<TXDynamicUniforms(Actor.DynamicUniforms).Sub_00859110)then begin Entry:=TXDynamicUniforms(Actor.DynamicUniforms).Sub_008590E0(Index);
Entry.FIndex:=UniformIndex;
Sub_004A225C(Value[0], V0X, V0Y, V0Z, V0W);
Sub_004A225C(Value[1], V1X, V1Y, V1Z, V1W);
Sub_004A225C(Value[2], V2X, V2Y, V2Z, V2W);
Sub_004A225C(Value[3], V3X, V3Y, V3Z, V3W);
Entry.FValue:=Value;
end;
end;

{ 0x6B58E4 }
function DScriptGetLibActorLODActorCollectionCountByHandle(libactorhandle:Integer):Integer;stdcall;
var Obj: TXLODActor;
begin
 Obj := LODActorOf(libactorhandle);
 if Obj<>nil then Result:=Obj.GetActorCount else Result:=0;
end;

{ 0x6B5908 }
function DScriptGetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle:Integer;lodactorcollectionindex:Integer):Boolean;stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1: TXLODActor;Selected2:Boolean;
begin
 Input0 := lodactorcollectionindex;
 Owner1 := LODActorOf(libactorhandle);
 if Owner1<>nil then begin
 if (Input0<0) then goto Missing;
 if (Input0>=Owner1.GetActorCount) then goto Missing;
 Selected2 := Owner1.Sub_005658F4(Input0).FImpostored;
 Result:=Selected2;
 goto Branch1;
 end;
 Missing:
 Selected2 := False;
 Result:=Selected2;
 Branch1:
 ;
end;

{ 0x6B5948 }
procedure DScriptSetLibActorLODActorCollectionImpostoredByHandleByIndex(Handle,Index:Integer;
Impostored:Boolean); stdcall;
var
  Actor: TXLODActor;
  I: Integer;
  J: Integer;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEE34(Actor);
Actor.Sub_005658F4(Index).Sub_00562988(Impostored);
for I:=0 to Sub_00705944.Project.Players.Sub_0078FFF4-1 do for J:=0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC-1 do Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDEC(Actor);
end;
end;

{ 0x6B5A70 }
procedure DScriptGetLibActorImpDataByHndByInd(Handle,Index:Integer;
var OutFrequency,OutSampleSize,OutLighting,OutReflection,OutCompression,OutMagnification,OutMinification:Integer;
var OutBlend,OutAlpha,OutPerspective,OutRotation:Boolean;
var OutSampleRatioBias,OutSampleAlphaScale,OutBackgroundR,OutBackgroundG,OutBackgroundB,OutBackgroundA,OutOffsetX,OutOffsetY,OutOffsetZ,OutAlphaThreshold,OutMinDistance:Single); stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
  B: TOSWStaticImposterBuilder;
begin
  Actor := LODActorOf(Handle);
  if (Actor <> nil) and (Index >= 0) and (Index < Actor.GetActorCount) then
  begin
    Entry := Actor.Sub_005658F4(Index);
    if Entry.FImpostored and (Entry.FImposterBuilder <> nil) then
    begin
      OutFrequency := Entry.FImposterFrame;
      B := Entry.FImposterBuilder;
      OutSampleSize := B.SampleSize;
      OutLighting := Ord(B.Lighting);
      OutReflection := Ord(B.ImposterReference);
      OutCompression := Ord(B.Compression);
      OutMagnification := Ord(B.MagFilter);
      OutMinification := Ord(B.MinFilter);
      OutBlend := impoBlended in Entry.FImposterBuilder.ImposterOptions;
      OutAlpha := impoAlphaTest in Entry.FImposterBuilder.ImposterOptions;
      OutPerspective := impoPerspectiveCorrection in Entry.FImposterBuilder.ImposterOptions;
      OutRotation := impoRotated in Entry.FImposterBuilder.ImposterOptions;
      OutSampleRatioBias := B.SamplingRatioBias;
      OutSampleAlphaScale := B.SamplesAlphaScale;
      OutBackgroundR := B.BackColor.FColor[0];
      OutBackgroundG := B.BackColor.FColor[1];
      OutBackgroundB := B.BackColor.FColor[2];
      OutBackgroundA := B.BackColor.FColor[3];
      OutOffsetX := B.BuildOffset.FCoords[0];
      OutOffsetY := B.BuildOffset.FCoords[1];
      OutOffsetZ := B.BuildOffset.FCoords[2];
      OutAlphaThreshold := B.AlphaTreshold;
      OutMinDistance := B.MinDistance;
    end;
  end;
end;

{ 0x6B5BAC }
procedure DScriptSetLibActorImpDataByHndByInd(Handle,Index:Integer;
Frequency,SampleSize,Lighting,Reflection,InputCompression,InputMagnification,InputMinification:Integer;
Blend,Alpha,Perspective,Rotation:Boolean;
SampleRatioBias,SampleAlphaScale,BackgroundR,BackgroundG,BackgroundB,BackgroundA,OffsetX,OffsetY,OffsetZ,AlphaThreshold,MinDistance:Single); stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
  I: Integer;
  J: Integer;
begin
  Actor := LODActorOf(Handle);
  if (Actor <> nil) and (Index >= 0) and (Index < Actor.GetActorCount) then
  begin
    Entry := Actor.Sub_005658F4(Index);
    if Entry.FImpostored and (Entry.FImposterBuilder <> nil) then
    begin
      for I := 0 to Sub_00705944.Project.Players.Sub_0078FFF4 - 1 do
        for J := 0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC - 1 do
          Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEE34(Actor);
      Entry.FImposterFrame := Frequency;
      Entry.FImposterBuilder.SampleSize := SampleSize;
      Entry.FImposterBuilder.Lighting := TSIBLigthing(Byte(Lighting));
      Entry.FImposterBuilder.ImposterReference := TImposterReference(Byte(Reflection));
      Entry.FImposterBuilder.Compression := TOSWTextureCompression(Byte(InputCompression));
      Entry.FImposterBuilder.MagFilter := TGLMagFilter(Byte(InputMagnification));
      Entry.FImposterBuilder.MinFilter := TGLMinFilter(Byte(InputMinification));
      { the native code clears the option when it is requested and already set (kept as in the original) }
      if Blend and not (impoBlended in Entry.FImposterBuilder.ImposterOptions) then
        Entry.FImposterBuilder.ImposterOptions := Entry.FImposterBuilder.ImposterOptions + [impoBlended]
      else
        Entry.FImposterBuilder.ImposterOptions := Entry.FImposterBuilder.ImposterOptions - [impoBlended];
      if Alpha and not (impoAlphaTest in Entry.FImposterBuilder.ImposterOptions) then
        Entry.FImposterBuilder.ImposterOptions := Entry.FImposterBuilder.ImposterOptions + [impoAlphaTest]
      else
        Entry.FImposterBuilder.ImposterOptions := Entry.FImposterBuilder.ImposterOptions - [impoAlphaTest];
      if Perspective and not (impoPerspectiveCorrection in Entry.FImposterBuilder.ImposterOptions) then
        Entry.FImposterBuilder.ImposterOptions := Entry.FImposterBuilder.ImposterOptions + [impoPerspectiveCorrection]
      else
        Entry.FImposterBuilder.ImposterOptions := Entry.FImposterBuilder.ImposterOptions - [impoPerspectiveCorrection];
      if Rotation and not (impoRotated in Entry.FImposterBuilder.ImposterOptions) then
        Entry.FImposterBuilder.ImposterOptions := Entry.FImposterBuilder.ImposterOptions + [impoRotated]
      else
        Entry.FImposterBuilder.ImposterOptions := Entry.FImposterBuilder.ImposterOptions - [impoRotated];
      Entry.FImposterBuilder.SamplingRatioBias := SampleRatioBias;
      Entry.FImposterBuilder.SamplesAlphaScale := SampleAlphaScale;
      Entry.FImposterBuilder.BackColor.Red := BackgroundR;
      Entry.FImposterBuilder.BackColor.Green := BackgroundG;
      Entry.FImposterBuilder.BackColor.Blue := BackgroundB;
      Entry.FImposterBuilder.BackColor.Alpha := BackgroundA;
      Entry.FImposterBuilder.BuildOffset.Sub_00890D34(0, OffsetX);
      Entry.FImposterBuilder.BuildOffset.Sub_00890D34(1, OffsetY);
      Entry.FImposterBuilder.BuildOffset.Sub_00890D34(2, OffsetZ);
      Entry.FImposterBuilder.AlphaTreshold := AlphaThreshold;
      Entry.FImposterBuilder.MinDistance := MinDistance;
      Entry.FImposterBuilder.Sub_00890854(Actor);
      for I := 0 to Sub_00705944.Project.Players.Sub_0078FFF4 - 1 do
        for J := 0 to Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078EDEC - 1 do
          Sub_00705944.Project.Players.Sub_0078F8E4(I).Sub_0078E3E8(J).Sub_007CEDEC(Actor);
    end;
  end;
end;

{ 0x6B5EFC }
function DScriptGetLibActorImpCoronasAddByHandleByIndex(Handle,Index:Integer):Integer; stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if (Entry.FImpostored)and(Entry.FImposterBuilder<>nil)then begin Entry.FImposterBuilder.Coronas.Sub_0055E65C;
Result:=Entry.FImposterBuilder.Coronas.Count-1;
end else Result:=-1;
end else Result:=-1;
end;

{ 0x6B5F64 }
function DScriptGetLibActorImpCoronasCountByHandleByIndex(Handle,Index:Integer):Integer; stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if (Entry.FImpostored)and(Entry.FImposterBuilder<>nil)then begin Result:=Entry.FImposterBuilder.Coronas.Count;
end else Result:=0;
end else Result:=0;
end;

{ 0x6B5FBC }
procedure DScriptGetLibActorImpCoronasDataByHandleByIndex(Handle,Index,CoronaIndex:Integer;
var Elevation:Single;
var Samples:Integer); stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if (Entry.FImpostored)and(Entry.FImposterBuilder<>nil)and(CoronaIndex>=0)and(CoronaIndex<Entry.FImposterBuilder.Coronas.Count)then begin Elevation:=Entry.FImposterBuilder.Coronas.Sub_0055E6AC(CoronaIndex).Elevation;
Samples:=Entry.FImposterBuilder.Coronas.Sub_0055E6AC(CoronaIndex).Samples;
end;
end;
end;

{ 0x6B6048 }
procedure DScriptSetLibActorImpCoronasDataByHandleByIndex(Handle,Index,CoronaIndex:Integer;
Elevation:Single;
Samples:Integer); stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if (Entry.FImpostored)and(Entry.FImposterBuilder<>nil)and(CoronaIndex>=0)and(CoronaIndex<Entry.FImposterBuilder.Coronas.Count)then begin Entry.FImposterBuilder.Coronas.Sub_0055E6AC(CoronaIndex).Elevation := Elevation;
Entry.FImposterBuilder.Coronas.Sub_0055E6AC(CoronaIndex).Samples := Samples;
end;
end;
end;

{ 0x6B60D4 }
function DScriptGetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(Handle,Index:Integer):Single; stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if (Entry.FImpostored)and(Entry.FImposterBuilder<>nil)then begin Result:=Entry.FImposterBuilder.Sub_0055FF18;
end else Result:=0;
end else Result:=0;
end;

{ 0x6B6138 }
procedure DScriptGetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(Handle,Index:Integer;
var X,Y:Integer); stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if (Entry.FImpostored)and(Entry.FImposterBuilder<>nil)then with Entry do begin X:=FImposterBuilder.TextureSize.X;
Y:=FImposterBuilder.TextureSize.Y;
end;
end;
end;

{ 0x6B6198 }
procedure DScriptGetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(Handle,Index:Integer;
var X,Y:Integer); stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if (Entry.FImpostored)and(Entry.FImposterBuilder<>nil)then with Entry do begin X:=FImposterBuilder.SamplesPerAxis.X;
Y:=FImposterBuilder.SamplesPerAxis.Y;
end;
end;
end;

{ 0x6B61F8 }
function DScriptGetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle:Integer;lodactorcollectionindex:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Owner1: TXLODActor;Selected2: Integer;
begin
 Input0 := lodactorcollectionindex;
 Owner1 := LODActorOf(libactorhandle);
 if Owner1<>nil then begin
 if (Input0<0) then goto Missing;
 if (Input0>=Owner1.GetActorCount) then goto Missing;
 Selected2 := Owner1.Sub_005658F4(Input0).Sub_00562434;
 Result:=Selected2;
 goto Branch1;
 end;
 Missing:
 Selected2 := 0;
 Result:=Selected2;
 Branch1:
 ;
end;

{ 0x6B623C }
function DScriptGetLibActorLODActorCollectionDistanceMinByHandleByIndex(Handle,Index,LODIndex:Integer):Single; stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if(LODIndex>=0)and(LODIndex<Entry.Sub_00562434)then Result:=Entry.Sub_0056233C(LODIndex).FDistanceMin else Result:=0;
end else Result:=0;
end;

{ 0x6B62B0 }
function DScriptGetLibActorLODActorCollectionDistanceMaxByHandleByIndex(Handle,Index,LODIndex:Integer):Single; stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if(LODIndex>=0)and(LODIndex<Entry.Sub_00562434)then Result:=Entry.Sub_0056233C(LODIndex).FDistanceMax else Result:=0;
end else Result:=0;
end;

{ 0x6B6324 }
procedure DScriptSetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex(Handle,Index,LODIndex:Integer;
MinDistance,MaxDistance:Single); stdcall;
var
  Actor: TXLODActor;
  Entry: TXLODActorCollection;
begin Actor:=LODActorOf(Handle);
if(Actor<>nil)and(Index>=0)and(Index<Actor.GetActorCount)then begin Entry:=Actor.Sub_005658F4(Index);
if(LODIndex>=0)and(LODIndex<Entry.Sub_00562434)then begin Entry.Sub_0056233C(LODIndex).SetDistanceMin(MinDistance);
Entry.Sub_0056233C(LODIndex).SetDistanceMax(MaxDistance);
end;
end;
end;

{ 0x6B6398 }
function DScriptGetDecalVisibleByHandle(dechnd:Integer):Boolean;stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Result:=Obj.Visible else Result:=False;
end;

{ 0x6B63B8 }
procedure DScriptSetDecalVisibleByHandle(dechnd:Integer;visible:Boolean);stdcall;
var Obj: TXDecal;
begin
 Obj := DecalOf(dechnd);
 if Obj<>nil then Obj.SetVisible(visible);
end;

{ 0x6B63D8 }
function DScriptDecalManagerGetDecalMaxDist():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GetDecalManager.Sub_0080C370;
end;

{ 0x6B63F4 }
procedure DScriptDecalManagerSetDecalMaxDist(maxdist:Single);stdcall;
begin
 Sub_00705944.Project.GetDecalManager.Sub_0080C3FC(maxdist);
 ;
end;

{ 0x6B6410 }
function DScriptGetUseZLib():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.UseZLib;
end;

{ 0x6B6420 }
procedure DScriptSetUseZLib(val:Boolean);stdcall;
begin

 Sub_00705944.Project.UseZLib := val;
end;

{ 0x6B6438 }
function DScriptGetFormatMap():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.FormatMap;
end;

{ 0x6B6448 }
procedure DScriptSetFormatMap(val:Integer);stdcall;
begin

 Sub_00705944.Project.FormatMap := val;
end;

{ 0x6B6460 }
procedure DScriptTopologyCreate; stdcall;
var
  Pool: TXWorld;
begin
  if Sub_00705944.Project.Map.FWorld <> nil then
  begin
    Pool := Sub_00705944.Project.Map.FWorld;
    Pool.FTopology := TXTopology.Create(Sub_00705944.Project.Map.FWorld, Pool.FWidth, Pool.FHeight);
  end;
end;

{ 0x6B64A8 }
function DScriptIsTopologyExist():Boolean;stdcall;
begin

 Result:=(Integer(PtrInt(Pointer(Sub_00705944.Project.Map.FWorld.FTopology)))<>0);
end;

{ 0x6B64C0 }
procedure DScriptTopologyAddPathGameObjectByHandle(Handle:Integer); stdcall;
var
  Item: Pointer;
begin Item:=GameObjectOf(Handle);if(Item<>nil)and(Sub_00705944.Project.Map.FWorld.FTopology<>nil)then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DC60C(Item);end;

{ 0x6B6508 }
procedure DScriptTopologyClearPathGameObjects; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DC630;end;

{ 0x6B6534 }
procedure DScriptTopologyAddPathGroupByHandle(Handle:Integer); stdcall;
var
  Item: Pointer;
begin Item:=GroupOf(Handle);if(Item<>nil)and(Sub_00705944.Project.Map.FWorld.FTopology<>nil)then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DC63C(Item);end;

{ 0x6B657C }
procedure DScriptTopologyClearPathGroups; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DC660;end;

{ 0x6B65A8 }
procedure DScriptTopologyGetPath; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007E0D7C;end;

{ 0x6B65D4 }
procedure DScriptTopologyGetPathExt(Mode:Integer;Context:Integer;Name:AnsiString); stdcall;
var
  Flags: Integer;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin Flags:=Sub_00895358(CollisionTestPriorityOptionNames, Name, Ord(Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DB0C0.FTestPriorityOption));Sub_00705944.Project.Map.FWorld.FTopology.Sub_007E0D8C(Mode, Context, TXCollisionTestPriorityOption(Byte(Flags)));end;end;

{ 0x6B6670 }
procedure DScriptTopologyBuild; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DCBC0;end;

{ 0x6B669C }
procedure DScriptTopologyRecalcAllQuadTrees; stdcall;
begin if Sub_00705944.Project.Map.FWorld<>nil then begin Sub_00705944.Project.Map.FWorld.FField0954:=True;Sub_00705944.Project.Map.FWorld.Sub_007D9BF4;end;end;

{ 0x6B66D4 }
procedure DScriptTopologyUpdate(X0:Single;Y0:Single;X1:Single;Y1:Single); stdcall;
var
  Topo: TXTopology;
  A: Integer;
  B: Integer;
  C: Integer;
  D: Integer;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin Topo:=Sub_00705944.Project.Map.FWorld.FTopology;A:=Sub_004A6AA0(2*X0+Topo.FWidth/2);B:=Sub_004A6AA0(2*Y0+Topo.FHeight/2);C:=Sub_004A6AA0(2*X1+Topo.FWidth/2);D:=Sub_004A6AA0(2*Y1+Topo.FHeight/2);Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DE2C0(A, B, C, D);end;end;

{ 0x6B67B8 }
function DScriptTopologyGetZoneSize:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FZoneSize else Result:=0;end;

{ 0x6B67E4 }
procedure DScriptTopologySetZoneSize(Value:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.FZoneSize:=Value;end;

{ 0x6B6818 }
function DScriptTopologyGetMaxZoneSize:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FMaxRadius else Result:=0;end;

{ 0x6B6844 }
procedure DScriptTopologySetMaxZoneSize(Value:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.FMaxRadius:=Value;end;

{ 0x6B6878 }
function DScriptTopologyGetTopologyQuadTree:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FMode else Result:=-1;end;

{ 0x6B68A8 }
procedure DScriptTopologySetTopologyQuadTree(Value:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.FMode:=Value;end;

{ 0x6B68DC }
function DScriptTopologyGetPathQuadTree:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FOtherIndex else Result:=-1;end;

{ 0x6B690C }
procedure DScriptTopologySetPathQuadTree(Value:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.FOtherIndex:=Value;end;

{ 0x6B6940 }
function DScriptTopologyGetTopologyPriority:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Integer(Sub_00705944.Project.Map.FWorld.FTopology.FOwner) else Result:=0;end;

{ 0x6B696C }
procedure DScriptTopologySetTopologyPriority(Value:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DB0D0(Value);end;

{ 0x6B69A0 }
function DScriptTopologyGetPathPriority:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FOtherValue else Result:=-1;end;

{ 0x6B69D0 }
procedure DScriptTopologySetPathPriority(Value:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DB0F8(Value);end;

{ 0x6B6A04 }
function DScriptTopologyGetPosSearchRadius:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FMaskMode else Result:=-1;end;

{ 0x6B6A34 }
procedure DScriptTopologySetPosSearchRadius(Value:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.FMaskMode:=Value;end;

{ 0x6B6A68 }
procedure DScriptTopologyGetBypassMap(Y:Integer;X:Integer;var Zone:Integer;var Path:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin Zone:=Sub_00705944.Project.Map.FWorld.FTopology.FCells[Y,X].ZoneIndex;Path:=Sub_00705944.Project.Map.FWorld.FTopology.FCells[Y,X].PathIndex;end else begin Zone:=-1;Path:=-1;end;end;

{ 0x6B6AE0 }
function DScriptTopologyGetPathDistance(X0:Single;Y0:Single;X1:Single;Y1:Single;Special:Boolean):Single; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.Sub_007E3680(X0, Y0, X1, Y1, Special)else Result:=-1;end;

{ 0x6B6B34 }
function DScriptTopologyGetBufferSize:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FMaskCount else Result:=0;end;

{ 0x6B6B60 }
procedure DScriptTopologySetBufferSize(Value:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DB120(Value);end;

{ 0x6B6B94 }
function DScriptTopologyGetConnectionRadius:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FHopRadius else Result:=0;end;

{ 0x6B6BC0 }
procedure DScriptTopologySetConnectionRadius(Value:Integer); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DB17C(Value);end;

{ 0x6B6BF4 }
function DScriptTopologyGetZoneIndex(X:Single;Y:Single):Integer; stdcall;
var
  Obj: TXWorld;
  A: Integer;
  B: Integer;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin Obj:=Sub_00705944.Project.Map.FWorld;A:=Sub_004A6AA0(2*X+Obj.FWidth div 2);B:=Sub_004A6AA0(2*Y+Obj.FHeight div 2);Result:=Obj.FTopology.Sub_007DAFB8(A, B);end else Result:=-1;end;

{ 0x6B6C88 }
function DScriptTopologyGetZoneIndexByArrayIndices(X:Integer;Y:Integer):Integer; stdcall;
var
  Topo: TXTopology;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin Topo:=Sub_00705944.Project.Map.FWorld.FTopology;if(X>=0)and(X<Topo.FWidth)and(Y>=0)and(Y<Topo.FHeight)then Result:=Topo.Sub_007DAFB8(X, Y)else Result:=-1;end;end;

{ 0x6B6CE4 }
function DScriptTopologyGetZonesCount:Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=(High(Sub_00705944.Project.Map.FWorld.FTopology.FZones)+1)else Result:=0;end;

{ 0x6B6D18 }
procedure DScriptTopologyGetZoneCenterByIndex(Index:Integer;var X:Single;var Y:Single); stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones)) then begin X:=Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FCenterX;Y:=Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FCenterY;end else begin X:=0;Y:=0;end;end;

{ 0x6B6DC8 }
function DScriptTopologyGetZoneTrackPointsCountByIndex(Index:Integer):Integer; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=(High(Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FRoute)+1)else Result:=0;end;

{ 0x6B6E50 }
procedure DScriptTopologyGetZoneTrackPointCoordsByIndex(Index:Integer;PointIndex:Integer;var X:Single;var Y:Single); stdcall;
var
  Topo: TXTopology;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin Topo:=Sub_00705944.Project.Map.FWorld.FTopology;if Sub_004A6B30(Index, 0, High(Topo.FZones))and Sub_004A6B30(PointIndex, 0, High(Topo.FZones[Index].FRoute))then begin X:=Topo.FZones[Index].FRoute[PointIndex].X;Y:=Topo.FZones[Index].FRoute[PointIndex].Y;end else begin X:=0;Y:=0;end;end else begin X:=0;Y:=0;end;end;

{ 0x6B6F3C }
function DScriptTopologyGetZoneWeightByIndex(Index:Integer):Single; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].F34 else Result:=0;end;

{ 0x6B6FC8 }
procedure DScriptTopologySetZoneWeightByIndex(Index:Integer;Value:Single); stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].F34:=Value;end;

{ 0x6B7048 }
function DScriptTopologyGetZoneBufferByIndex(Index:Integer):Integer; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=Integer(Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FMasks)else Result:=0;end;

{ 0x6B70CC }
function DScriptTopologyGetZoneConnectionsCountByIndex(Index:Integer):Integer; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=(High(Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FHops)+1)else Result:=0;end;

{ 0x6B7154 }
function DScriptTopologyGetZoneConnectionByIndex(Index:Integer;Item:Integer):Integer; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))and Sub_004A6B30(Item, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FHops))then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FHops[Item].Target else Result:=-1;end;

{ 0x6B7228 }
function DScriptTopologyGetZoneConnectionDistByIndex(Index:Integer;Item:Integer):Integer; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))and Sub_004A6B30(Item, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FHops))then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FHops[Item].Cost else Result:=-1;end;

{ 0x6B72FC }
function DScriptTopologyGetZoneNeighboursCountByIndex(Index:Integer):Integer; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=(High(Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FNeighbours)+1)else Result:=0;end;

{ 0x6B7384 }
function DScriptTopologyGetZoneNeighbourByIndex(Index:Integer;Item:Integer):Integer; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))and Sub_004A6B30(Item, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FNeighbours))then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FNeighbours[Item].Target else Result:=-1;end;

{ 0x6B7460 }
function DScriptTopologyGetZoneNeedPathByIndex(Index:Integer):Boolean; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].F2D else Result:=False;end;

{ 0x6B74E4 }
procedure DScriptTopologySetZoneNeedPathByIndex(Index:Integer;Value:Boolean); stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].F2D:=Value;end;

{ 0x6B7564 }
procedure DScriptTopologyGetZoneExtents(Index:Integer;var Left:Integer;var Top:Integer;var Right:Integer;var Bottom:Integer); stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then with Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index]do begin Left:=FMinX;Top:=FMinY;Right:=FMaxX;Bottom:=FMaxY;end else begin Left:=-1;Top:=-1;Right:=-1;Bottom:=-1;end;end;

{ 0x6B7624 }
function DScriptTopologyGetZoneCheckedByIndex(Index:Integer):Boolean; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FVisited else Result:=False;end;

{ 0x6B76A8 }
procedure DScriptTopologySetZoneCheckedByIndex(Index:Integer;Value:Boolean); stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FVisited:=Value;end;

{ 0x6B7728 }
function DScriptTopologyGetZoneRegionByIndex(Index:Integer):Integer; stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FComponent else Result:=-1;end;

{ 0x6B77AC }
procedure DScriptTopologySetZoneRegionByIndex(Index:Integer;Value:Integer); stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Sub_00705944.Project.Map.FWorld.FTopology.FZones[Index].FComponent:=Value;end;

{ 0x6B782C }
function DScriptTopologyGetPositionInRegion(X:Single;Y:Single;Region:Integer;Radius:Integer;var AX:Single;var AY:Single):Boolean; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin { PORT: see PositionLeftover in XTopology } PositionLeftover:=Sub_00705944.Project.Map.FWorld.FTopology.PortLeftover(Region);Result:=Sub_00705944.Project.Map.FWorld.FTopology.Sub_007DC8E0(Region, Radius, X, Y, AX, AY);end else begin Result:=False;AX:=0;AY:=0;end;end;

{ 0x6B7884 }
function DScriptTopologyGetDistValue(X:Single;Y:Single):Integer; stdcall;
var
  Obj: TXTopology;
  A: Integer;
  B: Integer;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin Obj:=Sub_00705944.Project.Map.FWorld.FTopology;A:=Sub_004A6AA0(2*X+Obj.FWidth div 2);B:=Sub_004A6AA0(2*Y+Obj.FHeight div 2);Result:=Obj.Sub_007DB03C(A, B);end else Result:=-1;end;

{ 0x6B791C }
function DScriptTopologyGetZonesPath(Start:Integer;Goal:Integer):Boolean; stdcall;
var
  Topo: TXTopology;
  I: Integer;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin Topo:=Sub_00705944.Project.Map.FWorld.FTopology;if Sub_004A6B30(Start, 0, High(Topo.FZones))and Sub_004A6B30(Goal, 0, High(Topo.FZones))then begin for I:=0 to High(Topo.FZones)-1 do Topo.FZones[I].F2D:=False;Topo.FZones[Goal].F2D:=True;Topo.Sub_007E0854(Start, False);Result:=High(Topo.FZones[Goal].FRoute)>=0;end else Result:=False;end;end;

{ 0x6B79FC }
procedure DScriptTopologyGetPathToZone(Index:Integer); stdcall;
begin if (Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_004A6B30(Index, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007E0854(Index, False);end;

{ 0x6B7A7C }
function DScriptTopologyGetZonesWeightPath(Start:Integer;Goal:Integer):Boolean; stdcall;
begin if(Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_0050FBA0(Start, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))and Sub_0050FBA0(Goal, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=Sub_00705944.Project.Map.FWorld.FTopology.Sub_007E0810(Start, Goal)else Result:=False;end;

{ 0x6B7B10 }
function DScriptTopologyGetWeightPathFromZone(Start:Integer;Expand:Boolean):Integer; stdcall;
begin if(Sub_00705944.Project.Map.FWorld.FTopology<>nil)and Sub_0050FBA0(Start, 0, High(Sub_00705944.Project.Map.FWorld.FTopology.FZones))then Result:=Sub_00705944.Project.Map.FWorld.FTopology.Sub_007E04C4(Start, Expand)else Result:=-1;end;

{ 0x6B7B78 }
function DScriptTopologyGetZonesGraphDist(Start:Integer;Goal:Integer;Limit:Integer):Integer; stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Result:=Sub_00705944.Project.Map.FWorld.FTopology.Sub_007E34DC(Start, Goal, Limit)else Result:=-1;end;

{ 0x6B7BB8 }
procedure DScriptTopologyGetPathAroundCollision(X0:Single;Y0:Single;X1:Single;Y1:Single); stdcall;
var
  Points: TXTopTrackPoints;
  Pool: TXWorld;
  Saved: Integer;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then begin Pool:=Sub_00705944.Project.Map.FWorld;Saved:=Pool.FField0642.FPriority;Pool.FField0642.FPriority:=Pool.FTopology.FOtherValue;Pool.FTopology.Sub_007DFE14(Points, X0, Y0, X1, Y1);Pool.FField0642.FPriority:=Saved;end;end;

{ 0x6B7C48 }
procedure DScriptTopologySaveToFile(const Name:AnsiString); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007E3920(Name);end;

{ 0x6B7C7C }
procedure DScriptTopologyLoadFromFile(const Name:AnsiString); stdcall;
begin if Sub_00705944.Project.Map.FWorld.FTopology<>nil then Sub_00705944.Project.Map.FWorld.FTopology.Sub_007E3C94(Name);end;

{ 0x6B7CB0 }
procedure DScriptWorldAddQuadTree(prior: Integer; testoption: AnsiString); stdcall;
var
  N: Integer;
begin
  if Sub_00705944.Project.Map.FWorld <> nil then
  begin
    N := Sub_008472FC(testoption);
    Sub_00705944.Project.Map.FWorld.Sub_007D9C20(prior, TXCollisionTestPriorityOption(N));
  end;
end;

{ 0x6B7D3C }
function DScriptGetCountEditManagerPickedObjects():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.EditManager.Field164.Sub_0075E0F4;
end;

{ 0x6B7D54 }
function DScriptGetHandleEditManagerPickedObjects(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Value0: Pointer;Value1:Byte;
begin
 Input0 := index;
 Value0 := Sub_00705944.Project.EditManager.Field164.Sub_0075DF14(Input0);
 if (Value0=nil) then goto Missing;
 Value1 := Byte(Sub_00705944.Project.EditManager.Field164.Sub_0075DF14(Input0) is TXGroup);
 if (Value1=0) then goto Missing;
 Result:=TXGroup(Sub_00705944.Project.EditManager.Field164.Sub_0075DF14(Input0)).Sub_007B03C0;
 goto Branch1;
 Missing:
 Result:=Integer(PtrInt(Sub_00705944.Project.EditManager.Field164.Sub_0075DF14(Input0)));
 Branch1:
 ;
end;

{ 0x6B7DDC }
function DScriptGetCountGameManagerPickedObjects():Integer;stdcall;
begin

 Result:=Sub_00705944.Project.GameManager.FPickedObjects.Sub_0075E0F4;
end;

{ 0x6B7DF4 }
function DScriptGetHandleGameManagerPickedObjects(index:Integer):Integer;stdcall;
label Missing,Branch1;
var Input0:Integer;Value0: Pointer;Value1:Byte;
begin
 Input0 := index;
 Value0 := Sub_00705944.Project.GameManager.FPickedObjects.Sub_0075DF14(Input0);
 if (Value0=nil) then goto Missing;
 Value1 := Byte(Sub_00705944.Project.GameManager.FPickedObjects.Sub_0075DF14(Input0) is TXGroup);
 if (Value1=0) then goto Missing;
 Result:=TXGroup(Sub_00705944.Project.GameManager.FPickedObjects.Sub_0075DF14(Input0)).Sub_007B03C0;
 goto Branch1;
 Missing:
 Result:=Integer(PtrInt(Sub_00705944.Project.GameManager.FPickedObjects.Sub_0075DF14(Input0)));
 Branch1:
 ;
end;

{ 0x6B7E7C }
procedure DScriptSetGameManagerSelectionSettings(pickgroups:Boolean;pickgamemanagerplayer:Boolean;pickplayableObject:Boolean;pickfrustum:Boolean);stdcall;
begin
 Sub_00705944.Project.GameManager.FPickedObjects.FPickGroups := pickgroups;
 Sub_00705944.Project.GameManager.FPickedObjects.FPickGameManagerPlayer := pickgamemanagerplayer;
 Sub_00705944.Project.GameManager.FPickedObjects.FPickPlayableObject := pickplayableObject;
 Sub_00705944.Project.GameManager.FField0101 := pickfrustum;
 ;
end;

{ 0x6B7EDC }
procedure DScriptGetGameManagerSelectionSettings(var pickgroups:Boolean;var pickgamemanagerplayer:Boolean;var pickplayableObject:Boolean;var pickfrustum:Boolean);stdcall;
begin
 pickgroups:=Sub_00705944.Project.GameManager.FPickedObjects.FPickGroups;
 pickgamemanagerplayer:=Sub_00705944.Project.GameManager.FPickedObjects.FPickGameManagerPlayer;
 pickplayableObject:=Sub_00705944.Project.GameManager.FPickedObjects.FPickPlayableObject;
 pickfrustum:=Sub_00705944.Project.GameManager.FField0101;
 ;
end;

{ 0x6B7F44 }
procedure DScriptSetGameManagerSelectionRebuildGUICommands(rebuild:Boolean);stdcall;
begin

 Sub_00705944.Project.GameManager.FField0762 := rebuild;
end;

{ 0x6B7F60 }
function DScriptGetGameManagerSelectionRebuildGUICommands():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GameManager.FField0762;
end;

{ 0x6B7F74 }
procedure DScriptDoGameManagerSelectionRebuildGUI();stdcall;
begin

 Sub_00741C90(Sub_00705944.Project.GameManager);
end;

{ 0x6B7F88 }
function DScriptTraceLineQuadTree(stx, stz, endx, endz: Single; prior, quadtree: Integer): Boolean; stdcall;
var
  World: TXWorld;
  Saved: Integer;
  V1, V2: TAffineVector;
begin
  World := Sub_00705944.Project.Map.FWorld;
  if Sub_0050FBA0(quadtree, 0, High(World.FField0641)) then
  begin
    Saved := World.FField0642.FPriority;
    World.FField0642.FPriority := prior;
    V1 := MakeAffine3(stx, 0, stz);
    V2 := MakeAffine3(endx, 0, endz);
    Result := World.FField0642.Sub_0084D05C(quadtree, V1, V2);
    World.FField0642.FPriority := Saved;
  end
  else
    Result := False;
end;

{ 0x6B8010 }
function DScriptTraceLineQuadTreeExt(stx, stz, endx, endz: Single; prior, quadtree: Integer;
  var resnearx, resnearz, resfarx, resfarz: Single): Boolean; stdcall;
var
  World: TXWorld;
  Saved: Integer;
  V1, V2, NearPoint, FarPoint: TAffineVector;
begin
  World := Sub_00705944.Project.Map.FWorld;
  if Sub_0050FBA0(quadtree, 0, High(World.FField0641)) then
  begin
    Saved := World.FField0642.FPriority;
    World.FField0642.FPriority := prior;
    V1 := MakeAffine3(stx, 0, stz);
    V2 := MakeAffine3(endx, 0, endz);
    Result := World.FField0642.Sub_0084C63C(quadtree, V1, V2, True, NearPoint, FarPoint);
    resnearx := NearPoint[0];
    resnearz := NearPoint[2];
    resfarx := FarPoint[0];
    resfarz := FarPoint[2];
    World.FField0642.FPriority := Saved;
  end
  else
  begin
    Result := False;
    resnearx := 0;
    resnearz := 0;
    resfarx := 0;
    resfarz := 0;
  end;
end;

{ 0x6B80DC }
function DScriptGetPatternPlayerName():AnsiString;stdcall;
begin

 if Sub_00705944.Project<>nil then Result:=Sub_00705944.Project.PatternPlayerName else Result:='';
end;

{ 0x6B8110 }
procedure DScriptSetPatternPlayerName(name:AnsiString);stdcall;
label Missing;
begin
 if (Sub_00705944.Project=nil) then goto Missing;
 Sub_00705944.Project.PatternPlayerName := name;
 Missing:
 ;
end;

{ 0x6B8168 }
function DScriptGetFOWEnable():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.GetFOWEnable;
end;

{ 0x6B817C }
procedure DScriptSetFOWEnable(val:Boolean);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.SetFOWEnable(val);
end;

{ 0x6B8198 }
function DScriptGetFOWElevation():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.FOWRender.FField0314;
end;

{ 0x6B81BC }
procedure DScriptSetFOWElevation(val:Single);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.FOWRender.FField0314 := val;
end;

{ 0x6B81E0 }
function DScriptGetFOWLerpFactor():Single;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.FOWRender.FField0316;
end;

{ 0x6B8204 }
procedure DScriptSetFOWLerpFactor(val:Single);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.FOWRender.FField0316 := val;
end;

{ 0x6B8228 }
function DScriptGetFOWTextured():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.FOWRender.FField0317;
end;

{ 0x6B8244 }
procedure DScriptSetFOWTextured(val:Boolean);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.FOWRender.FField0317 := val;
end;

{ 0x6B8268 }
procedure DScriptAddFOWPlayers(Handle:Integer); stdcall;
begin if TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field40.Sub_0089DF38(TObject(Handle))=-1 then TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field40.Sub_0089DD90(TObject(Handle));
end;

{ 0x6B82C4 }
procedure DScriptClearFOWPlayers();stdcall;
begin

 TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field40.Sub_0089DE2C;
end;

{ 0x6B82E8 }
procedure DScriptAddFOWObjects(Handle:Integer); stdcall;
begin if TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field44.Sub_0089DF38(TObject(Handle))=-1 then TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field44.Sub_0089DD90(TObject(Handle));
end;

{ 0x6B8344 }
procedure DScriptDelFOWObjects(hnd:Integer);stdcall;
begin

 TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field44.Sub_0089E038(TObject(PtrInt(hnd)));
end;

{ 0x6B8370 }
procedure DScriptClearFOWObjects();stdcall;
begin

 TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field44.Sub_0089DE2C;
end;

{ 0x6B8394 }
function DScriptGetFOWDovFunc():AnsiString;stdcall;
begin
 Result:=Sub_007620C4(TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426));
 ;
end;

{ 0x6B83BC }
procedure DScriptSetFOWDovFunc(val:AnsiString);stdcall;
begin
 Sub_007620EC(TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426), val);
 ;
end;

{ 0x6B8418 }
function DScriptGetFOWDefDov():Integer;stdcall;
begin

 Result:=TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field4C;
end;

{ 0x6B8438 }
procedure DScriptSetFOWDefDov(val:Integer);stdcall;
begin

 TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field4C := val;
end;

{ 0x6B8460 }
procedure DScriptGetFOWColor(var r:Single;var g:Single;var b:Single;var a:Single);stdcall;
begin
 r := Sub_00705944.Project.GetRenderTree.FOWRender.FField0311[0];
 g := Sub_00705944.Project.GetRenderTree.FOWRender.FField0311[1];
 b := Sub_00705944.Project.GetRenderTree.FOWRender.FField0311[2];
 a := Sub_00705944.Project.GetRenderTree.FOWRender.FField0311[3];
 ;
end;

{ 0x6B84E0 }
procedure DScriptSetFOWColor(R,G,B,A:Single); stdcall;
begin Sub_00705944.Project.GetRenderTree.FOWRender.FField0311:=Sub_004A21E8(R, G, B, A);
end;

{ 0x6B8524 }
function DScriptGetFOWLOSData(x:Single;z:Single):Integer;stdcall;
label Missing,Branch1;
var Value0: TLOSInfo;Selected1: Integer;
begin
 Value0 := TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Sub_00762324(x, z);
 if (Value0=nil) then goto Missing;
 Selected1 := Value0.FAppliedSight;
 Result:=Integer(Selected1);
 goto Branch1;
 Missing:
 Selected1 := 0;
 Result:=Integer(Selected1);
 Branch1:
 ;
end;

{ 0x6B855C }
procedure DScriptSetFOWFillMaxNum(val:Integer);stdcall;
begin

 TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field60 := val;
end;

{ 0x6B8584 }
function DScriptGetFOWFillMaxNum():Integer;stdcall;
begin

 Result:=TLOSData(Sub_00705944.Project.GetRenderTree.FOWRender.FField0426).Field60;
end;

{ 0x6B85A4 }
function DScriptGetFOWDateTime():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.GetRenderTree.FOWRender.FField0312;
end;

{ 0x6B85C0 }
procedure DScriptSetFOWDateTime(val:Boolean);stdcall;
begin

 Sub_00705944.Project.GetRenderTree.FOWRender.FField0312 := val;
end;

{ 0x6B85E4 }
procedure DScriptFOWBuildFull();stdcall;
begin

 Sub_00763070(Sub_00705944.Project.GetRenderTree.FOWRender);
end;

{ 0x6B8600 }
procedure DScriptGetFOWSmooth(var pcfsmooth:Boolean;var pcffactor:Single;var aasmooth:Boolean;var aafactor:Single);stdcall;
begin
 pcfsmooth:=Sub_00705944.Project.GetRenderTree.FOWRender.FPCFSmooth;
 pcffactor := Sub_00705944.Project.GetRenderTree.FOWRender.FPCFFactor;
 aasmooth:=Sub_00705944.Project.GetRenderTree.FOWRender.FAASmooth;
 aafactor := Sub_00705944.Project.GetRenderTree.FOWRender.FAAFactor;
 ;
end;

{ 0x6B8680 }
procedure DScriptSetFOWSmooth(pcfsmooth:Boolean;pcffactor:Single;aasmooth:Boolean;aafactor:Single);stdcall;
begin
 Sub_00705944.Project.GetRenderTree.FOWRender.FPCFSmooth := pcfsmooth;
 Sub_00705944.Project.GetRenderTree.FOWRender.FPCFFactor := pcffactor;
 Sub_00705944.Project.GetRenderTree.FOWRender.FAASmooth := aasmooth;
 Sub_00705944.Project.GetRenderTree.FOWRender.FAAFactor := aafactor;
 ;
end;

{ 0x6B86F8 }
function DScriptGetResourceExtDDSBuffEnable():Boolean;stdcall;
begin
 Result:=Sub_0088D8F8;
end;

{ 0x6B8700 }
procedure DScriptSetResourceExtDDSBuffEnable(val:Boolean);stdcall;
begin
 Sub_0088D900(val);
end;

{ 0x6B8710 }
function DScriptGetResourceExtOSMFileEnable():Boolean;stdcall;
begin
 Result:=Sub_00553A60;
end;

{ 0x6B8718 }
procedure DScriptSetResourceExtOSMFileEnable(val:Boolean);stdcall;
begin
 Sub_00553A68(val);
end;

{ 0x6B8728 }
function DScriptGetAppParamExist():Boolean;stdcall;
begin
 Result:=Sub_0089B514;
end;

{ 0x6B8730 }
function DScriptGetAppParamCom(cmd: AnsiString; first: Integer): Integer; stdcall;
begin
  if first < 1 then
    first := 1;
  Result := Sub_0089B520(cmd, first);
end;

{ 0x6B8788 }
function DScriptGetAppParamVal(ind:Integer;offset:Integer):AnsiString;stdcall;
label Missing;
var Input0:Integer;
begin
 Input0 := offset;
 if (Input0>=1) then goto Missing;
 Input0 := 1;
 Missing:
 Result:=Sub_0089B5E4(ind, Input0);
 ;
end;

{ 0x6B87AC }
function DScriptGetAppParamDef(cmd:AnsiString;def:AnsiString):AnsiString;stdcall;
begin
 Result:=Sub_0089B5FC(cmd, def);
 ;
end;

{ 0x6B8804 }
procedure DScriptSetClipCursor(val:Boolean);stdcall;
begin

 Sub_00705944.Project.SetClipCursor(val);
end;

{ 0x6B881C }
function DScriptGetClipCursor():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.ClipCursor;
end;

{ 0x6B882C }
procedure DScriptOpenURL(const url: AnsiString); stdcall;
begin
  try
    ShellExecuteA(Application.Handle, 'open', PAnsiChar(url), nil, nil, 1);
  except
  end;
end;

{ 0x6B8888 }
procedure DScriptSetUseProgressPlayersThread(val:Boolean);stdcall;
begin

 Sub_00705944.Project.SetUseProgressPlayersThread(val);
end;

{ 0x6B88A0 }
function DScriptGetUseProgressPlayersThread():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.UseProgressPlayersThread;
end;

{ 0x6B88B0 }
procedure DScriptSetUseProgressControlThread(val:Boolean);stdcall;
begin

 Sub_00705944.Project.SetUseProgressControlThread(val);
end;

{ 0x6B88C8 }
function DScriptGetUseProgressControlThread():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.UseProgressControlThread;
end;

{ 0x6B88D8 }
procedure DScriptSetUseMultithreadedMode(val:Boolean);stdcall;
begin

 Sub_00705944.Project.SetUseMultithreadedMode(val);
end;

{ 0x6B88F0 }
function DScriptGetUseMultithreadedMode():Boolean;stdcall;
begin

 Result:=Sub_00705944.Project.UseMultithreadedMode;
end;

{ 0x6B8900 }
function DScriptGetPerfTotal(index:Integer):Single;stdcall;
begin

 Result:=Sub_005BBCC0(Sub_00705944.Project.GetRenderTree.PerfView, index);
end;

{ 0x6B892C }
function DScriptGetPerfRender(index:Integer):Single;stdcall;
begin

 Result:=Sub_005BBCC0(Sub_00705944.Project.GetRenderTree.PerfViewRender, index);
end;

{ 0x6B8958 }
function DScriptGetPerfProgress(index:Integer):Single;stdcall;
begin

 Result:=Sub_005BBCC0(Sub_00705944.Project.GetRenderTree.PerfViewProgress, index);
end;

{ 0x6B8984 }
function DScriptGetPerfLanSend(index:Integer):Single;stdcall;
begin

 Result:=Sub_005BBCC0(Sub_00705944.Project.GetRenderTree.PerfViewLanSend, index);
end;

{ 0x6B89B0 }
function DScriptGetPerfLanRecv(index:Integer):Single;stdcall;
begin

 Result:=Sub_005BBCC0(Sub_00705944.Project.GetRenderTree.PerfViewLanRecv, index);
end;

{ 0x6B89DC }
procedure DScriptModLibraryGetParser(parser:Integer;full:Boolean);stdcall;
begin
 vAFIO.FMods.Sub_00893AA0(TOSWParserStruct(PtrInt(parser)), full);
 ;
end;

{ 0x6B89F8 }
function DScriptModLibraryGetIniFile():AnsiString;stdcall;
begin
 Result:=vAFIO.FMods.FIniFile;
 ;
end;

{ 0x6B8A18 }
function DScriptModLibraryGetRootDir():AnsiString;stdcall;
begin
 Result:=vAFIO.FMods.FRootDir;
 ;
end;

{ 0x6B8A38 }
function DScriptModLibraryGetDatFile():AnsiString;stdcall;
begin
 Result:=vAFIO.FMods.FDatFile;
 ;
end;

{ 0x6B8A58 }
function DScriptModLibraryGetCountOfFiles():Integer;stdcall;
begin
 Result:=vAFIO.FMods.FFileCount;
 ;
end;

{ 0x6B8A68 }
function DScriptModLibraryGetFileExists(const f:AnsiString):Boolean;stdcall;
begin
 Result:=vAFIO.FMods.Sub_008941A4(f);
 ;
end;

{ 0x6B8A84 }
function DScriptModLibraryGetCount():Integer;stdcall;
begin
 Result:=vAFIO.FMods.Sub_0089339C;
 ;
end;

{ 0x6B8A94 }
procedure DScriptModLibraryGetData(libind: Integer; var tag, dir, last, tit, ownid, desc, tags, url, note: AnsiString;
  var numf, vis: Integer; var dis, acc, ban, root: Boolean); stdcall;
var
  Lib: TOSWModLib;
  Dat: TOSWModDat;
begin
  Lib := vAFIO.FMods.Sub_008933A4(libind);
  if Lib <> nil then
  begin
    tag := IntToStr(PInt64(@Lib.FFileID)^);
    dir := Lib.FDirectory;
    last := Lib.Sub_00892900;
    numf := Lib.Sub_00892978;
    dis := Lib.FDisabled;
    root := Lib.Sub_00893154;
    if Lib.FData <> nil then
    begin
      Dat := TOSWModDat(Lib.FData);
      tit := Dat.Title;
      ownid := IntToStr(Int64(Dat.OwnerSteamID));
      desc := Dat.Description;
      tags := Dat.Tags.CommaText;
      url := Dat.URL;
      note := Dat.ChangeNote;
      vis := Dat.Visibility;
      acc := Dat.AcceptedForUse;
      ban := Dat.Banned;
    end;
  end;
end;

{ 0x6B8BF8 }
function DScriptModLibGetFileExist(libind:Integer;const f:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Value0: TOSWModLib;Selected1: Boolean;
begin
 Value0 := vAFIO.FMods.Sub_008933A4(libind);
 if (Value0=nil) then goto Missing;
 Selected1 := Value0.Sub_00892A9C(f);
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1 := False;
 Result:=Selected1;
 Branch1:
 ;
end;

{ 0x6B8C24 }
procedure DScriptDlcLibraryGetParser(parser:Integer;full:Boolean);stdcall;
begin
 vAFIO.FDlcs.Sub_00893AA0(TOSWParserStruct(PtrInt(parser)), full);
 ;
end;

{ 0x6B8C40 }
function DScriptDlcLibraryGetIniFile():AnsiString;stdcall;
begin
 Result:=vAFIO.FDlcs.FIniFile;
 ;
end;

{ 0x6B8C60 }
function DScriptDlcLibraryGetRootDir():AnsiString;stdcall;
begin
 Result:=vAFIO.FDlcs.FRootDir;
 ;
end;

{ 0x6B8C80 }
function DScriptDlcLibraryGetDatFile():AnsiString;stdcall;
begin
 Result:=vAFIO.FDlcs.FDatFile;
 ;
end;

{ 0x6B8CA0 }
function DScriptDlcLibraryGetCountOfFiles():Integer;stdcall;
begin
 Result:=vAFIO.FDlcs.FFileCount;
 ;
end;

{ 0x6B8CB0 }
function DScriptDlcLibraryGetFileExists(const f:AnsiString):Boolean;stdcall;
begin
 Result:=vAFIO.FDlcs.Sub_008941A4(f);
 ;
end;

{ 0x6B8CCC }
function DScriptDlcLibraryGetCount():Integer;stdcall;
begin
 Result:=vAFIO.FDlcs.Sub_0089339C;
 ;
end;

{ 0x6B8CDC }
procedure DScriptDlcLibraryGetData(libind: Integer; var tag, dir, last, tit, ownid, desc, tags, url, note: AnsiString;
  var numf, vis: Integer; var dis, acc, ban, root: Boolean); stdcall;
var
  Lib: TOSWModLib;
  Dat: TOSWModDat;
begin
  Lib := vAFIO.FDlcs.Sub_008933A4(libind);
  if Lib <> nil then
  begin
    tag := IntToStr(PInt64(@Lib.FFileID)^);
    dir := Lib.FDirectory;
    last := Lib.Sub_00892900;
    numf := Lib.Sub_00892978;
    dis := Lib.FDisabled;
    root := Lib.Sub_00893154;
    if Lib.FData <> nil then
    begin
      Dat := TOSWModDat(Lib.FData);
      tit := Dat.Title;
      ownid := IntToStr(Int64(Dat.OwnerSteamID));
      desc := Dat.Description;
      tags := Dat.Tags.CommaText;
      url := Dat.URL;
      note := Dat.ChangeNote;
      vis := Dat.Visibility;
      acc := Dat.AcceptedForUse;
      ban := Dat.Banned;
    end;
  end;
end;

{ 0x6B8E40 }
function DScriptDlcLibGetFileExist(libind:Integer;const f:AnsiString):Boolean;stdcall;
label Missing,Branch1;
var Value0: TOSWModLib;Selected1: Boolean;
begin
 Value0 := vAFIO.FDlcs.Sub_008933A4(libind);
 if (Value0=nil) then goto Missing;
 Selected1 := Value0.Sub_00892A9C(f);
 Result:=Selected1;
 goto Branch1;
 Missing:
 Selected1 := False;
 Result:=Selected1;
 Branch1:
 ;
end;

{ 0x6B8E6C }
procedure DScriptReloadProjectNeeded();stdcall;
begin

 Sub_00705944.Project.NeededReload := True;
end;

{ 0x6B8E7C / 0x6B8EAC: the unit's initialization/finalization only decrement/increment the compiler's unit
  init counter (0x904908); FPC manages unit initialization itself, so there is no code to translate. }

{ 0x69A70C }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C(' function GetYear(): Integer', @DScriptGetYear);
  AUnit.Sub_0051A78C('procedure SetYear(year: Integer)', @DScriptSetYear);
  AUnit.Sub_0051A78C(' function GetMonth(): Integer', @DScriptGetMonth);
  AUnit.Sub_0051A78C('procedure SetMonth(month: Integer)', @DScriptSetMonth);
  AUnit.Sub_0051A78C(' function GetDay(): Integer', @DScriptGetDay);
  AUnit.Sub_0051A78C('procedure SetDay(day: Integer)', @DScriptSetDay);
  AUnit.Sub_0051A78C(' function GetHour(): Integer', @DScriptGetHour);
  AUnit.Sub_0051A78C('procedure SetHour(hour: Integer)', @DScriptSetHour);
  AUnit.Sub_0051A78C(' function GetMinute(): Integer', @DScriptGetMinute);
  AUnit.Sub_0051A78C('procedure SetMinute(minute: Integer)', @DScriptSetMinute);
  AUnit.Sub_0051A78C(' function GetSecond(): Integer', @DScriptGetSecond);
  AUnit.Sub_0051A78C('procedure SetSecond(second: Integer)', @DScriptSetSecond);
  AUnit.Sub_0051A78C('procedure ClearEditManagerPickedObjects()', @DScriptClearEditManagerPickedObjects);
  AUnit.Sub_0051A78C(' function GetMapWidth(): Integer', @DScriptGetMapWidth);
  AUnit.Sub_0051A78C(' function GetMapHeight(): Integer', @DScriptGetMapHeight);
  AUnit.Sub_0051A78C(' function GetAIRegionManagerEnabled(): Boolean', @DScriptGetAIRegionManagerEnabled);
  AUnit.Sub_0051A78C('procedure SetAIRegionManager(enabled: Boolean)', @DScriptSetAIRegionManager);
  AUnit.Sub_0051A78C(' function GetCurrentAIRegionName:String', @DScriptGetCurrentAIRegionName);
  AUnit.Sub_0051A78C(' function GetCurrentAIRegionIncludeEvent:Boolean', @DScriptGetCurrentAIRegionIncludeEvent);
  AUnit.Sub_0051A78C(' function AutoScanAIRegionEvadePortal(const sonnotify: String): Integer', @sub_006A9744);
  AUnit.Sub_0051A78C(' function CountOfAIRegions(): Integer', @DScriptCountOfAIRegions);
  AUnit.Sub_0051A78C(' function GetAIRegionNameByIndex(index: Integer): String', @DScriptGetAIRegionNameByIndex);
  AUnit.Sub_0051A78C(' function GetAIRegionEnabled(const name: String): Boolean', @DScriptGetAIRegionEnabled);
  AUnit.Sub_0051A78C('procedure SetAIRegionEnabled(const name: String; enabled: Boolean)', @DScriptSetAIRegionEnabled);
  AUnit.Sub_0051A78C(' function GetAIRegionCountOfGameObjects(const name: String): Integer', @DScriptGetAIRegionCountOfGameObjects);
  AUnit.Sub_0051A78C(' function GetAIRegionPlayerNameByIndex(const name: String; index: Integer): String', @DScriptGetAIRegionPlayerNameByIndex);
  AUnit.Sub_0051A78C(' function GetAIRegionCustomNameByIndex(const name: String; index: Integer): String', @DScriptGetAIRegionCustomNameByIndex);
  AUnit.Sub_0051A78C(' function AIRegionDoScanObjects(const name: String): Integer', @DScriptAIRegionDoScanObjects);
  AUnit.Sub_0051A78C('procedure AIRegionDoClearObjects(const name: String)', @DScriptAIRegionDoClearObjects);
  AUnit.Sub_0051A78C(' function GetArrowAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordsx: Float; targetcoordsy: Float; targetcoordsz: Float; speed: Float): Float', @DScriptGetArrowAngle);
  AUnit.Sub_0051A78C(' function GetAIRegionCountOfGroups(const name: String): Integer', @DScriptGetAIRegionCountOfGroups);
  AUnit.Sub_0051A78C(' function GetAIRegionPlayerNameByGroupIndex(const name: String; groupindex: Integer): String', @DScriptGetAIRegionPlayerNameByGroupIndex);
  AUnit.Sub_0051A78C(' function GetAIRegionGroupNameByGroupIndex(const name: String; groupindex: Integer): String', @DScriptGetAIRegionGroupNameByGroupIndex);
  AUnit.Sub_0051A78C(' function GetAIRegionGRHandleByGroupIndex(const name: String; groupindex: Integer): Integer', @DScriptGetAIRegionGRHandleByGroupIndex);
  AUnit.Sub_0051A78C(' function GetAIRegionObjectExists(const name: String; const playername: String): Boolean', @DScriptGetAIRegionObjectExists);
  AUnit.Sub_0051A78C(' function GetAIRegionObjectExists2(const name: String; const playername: String; const basename: String): Boolean', @DScriptGetAIRegionObjectExists2);
  AUnit.Sub_0051A78C(' function GetAIRegionObjectIndex(const name: String; const playername: String; const basename: String): Integer', @DScriptGetAIRegionObjectIndex);
  AUnit.Sub_0051A78C(' function GetAIRegionGroupExists(const name: String; const playername: String): Boolean', @DScriptGetAIRegionGroupExists);
  AUnit.Sub_0051A78C(' function GetAIRegionGroupExists2(const name: String; const playername: String; const groupname: String): Boolean', @DScriptGetAIRegionGroupExists2);
  AUnit.Sub_0051A78C(' function GetAIRegionGroupIndex(const name: String; const playername: String; const groupname: String): Integer', @DScriptGetAIRegionGroupIndex);
  AUnit.Sub_0051A78C(' function GetAIRegionNotifyStateName(const name: String):String', @DScriptGetAIRegionNotifyStateName);
  AUnit.Sub_0051A78C('procedure GetAIRegionExtends(const name: String; var minx, miny, maxx, maxy: Float)', @DScriptGetAIRegionExtends);
  AUnit.Sub_0051A78C(' function GetViewerWidth(): Integer', @DScriptGetViewerWidth);
  AUnit.Sub_0051A78C(' function GetViewerHeight(): Integer', @DScriptGetViewerHeight);
  AUnit.Sub_0051A78C(' function GetProjectMode(): String', @DScriptGetProjectMode);
  AUnit.Sub_0051A78C(' function GetProjectModeInt(): Integer', @DScriptGetProjectModeInt);
  AUnit.Sub_0051A78C('procedure SetProjectMode(const mode: String)', @DScriptSetProjectMode);
  AUnit.Sub_0051A78C('procedure SetProjectModeInt(const mode: Integer)', @DScriptSetProjectModeInt);
  AUnit.Sub_0051A78C('procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float)', @DScriptMapWorldUpdateTerrainData);
  AUnit.Sub_0051A78C(' function GetCountOfRaces(): Integer', @DScriptGetCountOfRaces);
  AUnit.Sub_0051A78C(' function GetRaceNameByIndex(index: Integer): String', @DScriptGetRaceNameByIndex);
  AUnit.Sub_0051A78C(' function GetCountOfObjectsByRaceName(const racename: String): Integer', @DScriptGetCountOfObjectsByRaceName);
  AUnit.Sub_0051A78C(' function GetBaseNameOfObjectByIndex(const racename: String; index: Integer): String', @DScriptGetBaseNameOfObjectByIndex);
  AUnit.Sub_0051A78C(' function GetRadiusBoxOfObjectByIndex(const racename: String; index: Integer): Float', @DScriptGetRadiusBoxOfObjectByIndex);
  AUnit.Sub_0051A78C(' function GetCountMeshesOfObjectByIndex(const racename: String; index: Integer): Integer', @DScriptGetCountMeshesOfObjectByIndex);
  AUnit.Sub_0051A78C(' function GetIndexOfObjectByBaseName(const racename: String; const basename: String): Integer', @DScriptGetIndexOfObjectByBaseName);
  AUnit.Sub_0051A78C(' function GetMeshNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): String', @DScriptGetMeshNameOfObjectByIndex);
  AUnit.Sub_0051A78C(' function GetMeshUseableOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Boolean', @DScriptGetMeshUseableOfObjectByIndex);
  AUnit.Sub_0051A78C(' function GetCountUseableMaterialsOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Integer', @DScriptGetCountUseableMaterialsOfObjectByIndex);
  AUnit.Sub_0051A78C(' function GetUseableMaterialNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer; indexmaterial: Integer): String', @DScriptGetUseableMaterialNameOfObjectByIndex);
  AUnit.Sub_0051A78C(' function GetVisibleAtDesignTimeOfObjectByIndex(const racename: String; index: Integer): Boolean', @DScriptGetVisibleAtDesignTimeOfObjectByIndex);
  AUnit.Sub_0051A78C(' function GameObjectRayCast(x: Float; z: Float): Integer', @DScriptGameObjectRayCast);
  AUnit.Sub_0051A78C(' function GameObjectRayCastByRadius(x, y, radius: Float): Integer', @DScriptGameObjectRayCastByRadius);
  AUnit.Sub_0051A78C(' function GameObjectRayCastMouseRay: Integer', @DScriptGameObjectRayCastMouseRay);
  AUnit.Sub_0051A78C('procedure ScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz: Float)', @DScriptScreenToWorldRayCast);
  AUnit.Sub_0051A78C('procedure GameObjectSortRayCastList', @DScriptGameObjectSortRayCastList);
  AUnit.Sub_0051A78C(' function GetGameObjectRayCastByIndex(index: Integer): Integer', @DScriptGetGameObjectRayCastByIndex);
  AUnit.Sub_0051A78C(' function GetGameObjectRayCastCount(): Integer', @DScriptGetGameObjectRayCastCount);
  AUnit.Sub_0051A78C('procedure ClearGameManagerPickedObjects()', @DScriptClearGameManagerPickedObjects);
  AUnit.Sub_0051A78C('function GetRayCastIntersectGameObjectFromMouseRay(): Integer', @DScriptGetRayCastIntersectGameObjectFromMouseRay);
  AUnit.Sub_0051A78C('function GetRayCastIntersectGameObject(start_x, start_y, start_z: Float; end_x, end_y, end_z: Float; var int_x, int_y, int_z: Float): Integer', @DScriptGetRayCastIntersectGameObject);
  AUnit.Sub_0051A78C('function GetStretchGameObject: Integer', @DScriptGetStretchGameObject);
  AUnit.Sub_0051A78C('procedure GetStretchCoord(var x: Float; var y: Float; var z: Float)', @DScriptGetStretchCoord);
  AUnit.Sub_0051A78C(' function GetStretchBrushFadeIn(): Boolean', @DScriptGetStretchBrushFadeIn);
  AUnit.Sub_0051A78C('procedure SetStretchBrushFadeIn(value: Boolean)', @DScriptSetStretchBrushFadeIn);
  AUnit.Sub_0051A78C(' function GetStretchBrushFadeTime(): Float', @DScriptGetStretchBrushFadeTime);
  AUnit.Sub_0051A78C('procedure SetStretchBrushFadeTime(value: Float)', @DScriptSetStretchBrushFadeTime);
  AUnit.Sub_0051A78C(' function GetStretchBrushFadeInTime(): Float', @DScriptGetStretchBrushFadeInTime);
  AUnit.Sub_0051A78C('procedure SetStretchBrushFadeInTime(value: Float)', @DScriptSetStretchBrushFadeInTime);
  AUnit.Sub_0051A78C(' function GetStretchBrushUseGrid(): Boolean', @DScriptGetStretchBrushUseGrid);
  AUnit.Sub_0051A78C('procedure SetStretchBrushUseGrid(value: Boolean)', @DScriptSetStretchBrushUseGrid);
  AUnit.Sub_0051A78C('procedure GetStretchBrushDirection(var dirx: Float; var diry: Float; var dirz: Float)', @DScriptGetStretchBrushDirection);
  AUnit.Sub_0051A78C(' function GetStretchBrushAngleByDir(dirx, diry: Float): Float', @DScriptGetStretchBrushAngleByDir);
  AUnit.Sub_0051A78C('procedure GetStretchBrushDirByAngle(angle: Float; var dirx: Float; var diry: Float)', @DScriptGetStretchBrushDirByAngle);
  AUnit.Sub_0051A78C(' function GetStretchBrushCollisionPriority: Integer', @DScriptGetStretchBrushCollisionPriority);
  AUnit.Sub_0051A78C('procedure SetStretchBrushCollisionPriority(val: Integer)', @DScriptSetStretchBrushCollisionPriority);
  AUnit.Sub_0051A78C(' function GetStretchBrushTestPriorityOption: String', @DScriptGetStretchBrushTestPriorityOption);
  AUnit.Sub_0051A78C('procedure SetStretchBrushTestPriorityOption(val: String)', @DScriptSetStretchBrushTestPriorityOption);
  AUnit.Sub_0051A78C(' function GetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean', @DScriptGetStretchGridValueByGroupHandle);
  AUnit.Sub_0051A78C('procedure SetStretchGridValueByGroupHandle(grhandle, row, col: Integer; val: Boolean)', @DScriptSetStretchGridValueByGroupHandle);
  AUnit.Sub_0051A78C('function GetUserStretchGroupsCount: Integer', @DScriptGetUserStretchGroupsCount);
  AUnit.Sub_0051A78C('function GetUserStretchGroupByIndex(index: integer): Integer', @DScriptGetUserStretchGroupByIndex);
  AUnit.Sub_0051A78C('function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer', @DScriptGetUserStretchIntGameObjectHandleByIndex);
  AUnit.Sub_0051A78C('procedure GetUserStretchIntCoordByIndex(index: integer; var x,y,z: Float)', @DScriptGetUserStretchIntCoordByIndex);
  AUnit.Sub_0051A78C('procedure DeleteUserStretchGroupByGroupHandle(grhandle: Integer)', @DScriptDeleteUserStretchGroupByGroupHandle);
  AUnit.Sub_0051A78C('procedure UserStretchGroupsCopyToTemporary()', @DScriptUserStretchGroupsCopyToTemporary);
  AUnit.Sub_0051A78C('function GetStretchBrushLocked(): boolean', @DScriptGetStretchBrushLocked);
  AUnit.Sub_0051A78C('procedure SetStretchBrushLocked(value: boolean)', @DScriptSetStretchBrushLocked);
  AUnit.Sub_0051A78C('procedure SetStretchBrushLockedStart(startx, starty, startz: Float)', @DScriptSetStretchBrushLockedStart);
  AUnit.Sub_0051A78C('procedure SetStretchBrushLockedEnd(endx, endy, endz: Float)', @DScriptSetStretchBrushLockedEnd);
  AUnit.Sub_0051A78C('procedure SetStretchBrushLockedOffset(value: Float)', @DScriptSetStretchBrushLockedOffset);
  AUnit.Sub_0051A78C('procedure SetStretchBrushLockedOffsetDir(dirx, diry, dirz: Float)', @DScriptSetStretchBrushLockedOffsetDir);
  AUnit.Sub_0051A78C('procedure SetPickedObjectsTargetPosition(x: Float; y: Float; z: Float)', @DScriptSetPickedObjectsTargetPosition);
  AUnit.Sub_0051A78C('procedure LoadMapNeeded(const filename: String)', @DScriptLoadMapNeeded);
  AUnit.Sub_0051A78C('procedure GenerateMapNeeded(const filename, zonename, presetname: String; const w, h, c, k0, k1, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname: String)', @DScriptGenerateMapNeeded);
  AUnit.Sub_0051A78C('procedure GenerateMapNeededExt(const filename, zonename, presetname: String; const w,h,c,k0,k1,setind,seasind,watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype: String)', @DScriptGenerateMapNeededExt);
  AUnit.Sub_0051A78C('procedure GenerateMapNeededExtBorder(filename,zonename,presetname:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String; border: Boolean)', @DScriptGenerateMapNeededExtBorder);
  AUnit.Sub_0051A78C('procedure GetMapNeeded(var filen,zonen,presetn:String;var w,h,c,k0,k1,setind,seasind,watind:Integer;var mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;var border,needed:Boolean)', @DScriptGetMapNeeded);
  AUnit.Sub_0051A78C('procedure SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;border,needed:Boolean)', @DScriptSetMapNeeded);
  AUnit.Sub_0051A78C('procedure RegenerateMapNeeded()', @DScriptRegenerateMapNeeded);
  AUnit.Sub_0051A78C('procedure GenerateMapRandKey(var randkey0: Integer; var randkey1: Integer)', @DScriptGenerateMapRandKey);
  AUnit.Sub_0051A78C('procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)', @GetGeneratorRandomKey);
  AUnit.Sub_0051A78C('procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer)', @SetGeneratorRandomKey);
  AUnit.Sub_0051A78C('procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)', @GetGlobalGeneratorRandomKey);
  AUnit.Sub_0051A78C('procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer)', @SetGlobalGeneratorRandomKey);
  AUnit.Sub_0051A78C('procedure CloseQuery()', @DScriptCloseQuery);
  AUnit.Sub_0051A78C('procedure SwitchApplication(const app: String; const params: String)', @DScriptSwitchApplication);
  AUnit.Sub_0051A78C('procedure RestartApplication', @DScriptRestartApplication);
  AUnit.Sub_0051A78C('procedure RestartApplicationParam(const param: string)', @DScriptRestartApplicationParam);
  AUnit.Sub_0051A78C(' function GetCurrentMapFileName(): String', @DScriptGetCurrentMapFileName);
  AUnit.Sub_0051A78C(' function GetShadowEnabled(): Boolean', @DScriptGetShadowEnabled);
  AUnit.Sub_0051A78C('procedure SetShadowEnabled(enabled: Boolean)', @DScriptSetShadowEnabled);
  AUnit.Sub_0051A78C(' function GetShadowMapSize(): Integer', @DScriptGetShadowMapSize);
  AUnit.Sub_0051A78C('procedure SetShadowMapSize(size: Integer)', @DScriptSetShadowMapSize);
  AUnit.Sub_0051A78C(' function GetShadowMapScaleHeight(): Float', @DScriptGetShadowMapScaleHeight);
  AUnit.Sub_0051A78C('procedure SetShadowMapScaleHeight(val: Float)', @DScriptSetShadowMapScaleHeight);
  AUnit.Sub_0051A78C(' function GetShadowMapAddHeight(): Float', @DScriptGetShadowMapAddHeight);
  AUnit.Sub_0051A78C('procedure SetShadowMapAddHeight(val: Float)', @DScriptSetShadowMapAddHeight);
  AUnit.Sub_0051A78C(' function GetShadowMapLightDepth(): Float', @DScriptGetShadowMapLightDepth);
  AUnit.Sub_0051A78C('procedure SetShadowMapLightDepth(val: Float)', @DScriptSetShadowMapLightDepth);
  AUnit.Sub_0051A78C('procedure GetShadowMapPolygonOffset(var scale, bias: Float)', @DScriptGetShadowMapPolygonOffset);
  AUnit.Sub_0051A78C('procedure SetShadowMapPolygonOffset(scale, bias: Float)', @DScriptSetShadowMapPolygonOffset);
  AUnit.Sub_0051A78C('procedure SetTimeSpeedFactor(factor: Float)', @DScriptSetTimeSpeedFactor);
  AUnit.Sub_0051A78C(' function GetTimeSpeedFactor(): Float', @DScriptGetTimeSpeedFactor);
  AUnit.Sub_0051A78C('procedure GetPickPosition(var x: Float; var y: Float; var z: Float)', @DScriptGetPickPosition);
  AUnit.Sub_0051A78C(' function IsPositionInMapWorld(x: Float; y: Float; z: Float): Boolean', @DScriptIsPositionInMapWorld);
  AUnit.Sub_0051A78C(' function GetCurrentTime(): Float', @DScriptGetCurrentTime);
  AUnit.Sub_0051A78C(' function GetTotalTime(): Float', @DScriptGetTotalTime);
  AUnit.Sub_0051A78C(' function GetGameTime(): Float', @DScriptGetGameTime);
  AUnit.Sub_0051A78C('procedure SetGameTime(val: Float)', @DScriptSetGameTime);
  AUnit.Sub_0051A78C(' function GetRealTime(): Float', @DScriptGetRealTime);
  AUnit.Sub_0051A78C(' function GetSeasonType(): Integer', @DScriptGetSeasonType);
  AUnit.Sub_0051A78C('procedure SetSeasonType(index: integer)', @DScriptSetSeasonType);
  AUnit.Sub_0051A78C('procedure PlayerSwitchToByHandle(plhandle: Integer; const state: String)', @DScriptPlayerSwitchToByHandle);
  AUnit.Sub_0051A78C('procedure ProjectLoadLodActor(const lodactorname: String)', @DScriptProjectLoadLodActor);
  AUnit.Sub_0051A78C('procedure ProjectLoadLodActorsAndMaterials(const race, base: String)', @DScriptProjectLoadLodActorsAndMaterials);
  AUnit.Sub_0051A78C('procedure ProjectLoadDecalMaterial(const libmat: String)', @DScriptProjectLoadDecalMaterial);
  AUnit.Sub_0051A78C('procedure ProjectLoadPFXMaterial(const libmat: String)', @DScriptProjectLoadPFXMaterial);
  AUnit.Sub_0051A78C('procedure SetCurrentScenarioName(const name: String)', @DScriptSetCurrentScenarioName);
  AUnit.Sub_0051A78C('procedure SetCurrentScenarioIndex(index: Integer)', @DScriptSetCurrentScenarioIndex);
  AUnit.Sub_0051A78C('procedure BeginPlayingCurrentScenario()', @DScriptBeginPlayingCurrentScenario);
  AUnit.Sub_0051A78C('procedure EndPlayingCurrentScenario()', @DScriptEndPlayingCurrentScenario);
  AUnit.Sub_0051A78C('procedure PlayCurrentScenarioImmediately()', @DScriptPlayCurrentScenarioImmediately);
  AUnit.Sub_0051A78C(' function IsPlayingCurrentScenarioImmediately(): Boolean', @DScriptIsPlayingCurrentScenarioImmediately);
  AUnit.Sub_0051A78C('procedure DestroyEditManagerPickedObjects()', @DScriptDestroyEditManagerPickedObjects);
  AUnit.Sub_0051A78C('procedure DestroyGameManagerPickedObjects()', @DScriptDestroyGameManagerPickedObjects);
  AUnit.Sub_0051A78C('procedure SetProgressingPauseMode(value: Boolean)', @DScriptSetProgressingPauseMode);
  AUnit.Sub_0051A78C(' function GetProgressingPauseMode:Boolean', @DScriptGetProgressingPauseMode);
  AUnit.Sub_0051A78C(' function SetProjectOptionAsString(const aoption: String; const avalue: String): Boolean', @DScriptSetProjectOptionAsString);
  AUnit.Sub_0051A78C(' function SetProjectOptionAsInteger(const aoption: String; const avalue: Integer): Boolean', @DScriptSetProjectOptionAsInteger);
  AUnit.Sub_0051A78C(' function SetProjectOptionAsBoolean(const aoption: String; const avalue: Boolean): Boolean', @DScriptSetProjectOptionAsBoolean);
  AUnit.Sub_0051A78C(' function SetProjectOptionAsFloat(const aoption: String; const avalue: Float): Boolean', @DScriptSetProjectOptionAsFloat);
  AUnit.Sub_0051A78C(' function GetProjectOptionAsString(const aoption: String):String', @DScriptGetProjectOptionAsString);
  AUnit.Sub_0051A78C(' function GetProjectOptionAsInteger(const aoption: String):Integer', @DScriptGetProjectOptionAsInteger);
  AUnit.Sub_0051A78C(' function GetProjectOptionAsBoolean(const aoption: String):Boolean', @DScriptGetProjectOptionAsBoolean);
  AUnit.Sub_0051A78C(' function GetProjectOptionAsFloat(const aoption: String):Float', @DScriptGetProjectOptionAsFloat);
  AUnit.Sub_0051A78C('procedure ProjectSaveOptions', @DScriptProjectSaveOptions);
  AUnit.Sub_0051A78C('procedure GameManagerStartBrush', @DScriptGameManagerStartBrush);
  AUnit.Sub_0051A78C('procedure SetGameManagerStretchTargetMode(btargetmode: Boolean)', @DScriptSetGameManagerStretchTargetMode);
  AUnit.Sub_0051A78C('procedure GameManagerCancelBrush', @DScriptGameManagerCancelBrush);
  AUnit.Sub_0051A78C(' function GameManagerIsBrushMode:Boolean', @DScriptGameManagerIsBrushMode);
  AUnit.Sub_0051A78C(' function GameManagerIsStretchBrushMode:Boolean', @DScriptGameManagerIsStretchBrushMode);
  AUnit.Sub_0051A78C('procedure GameManagerStartSelection(const smode: String)', @DScriptGameManagerStartSelection);
  AUnit.Sub_0051A78C('procedure GameManagerCancelSelection', @DScriptGameManagerCancelSelection);
  AUnit.Sub_0051A78C(' function GameManagerIsSelectionMode:Boolean', @DScriptGameManagerIsSelectionMode);
  AUnit.Sub_0051A78C('procedure GameManagerBeginSelection', @DScriptGameManagerBeginSelection);
  AUnit.Sub_0051A78C('procedure GameManagerEndSelection', @DScriptGameManagerEndSelection);
  AUnit.Sub_0051A78C(' function GetGameManagerPickingMode: String', @DScriptGetGameManagerPickingMode);
  AUnit.Sub_0051A78C(' function GetGameManagerRestrictSelection(): boolean', @DScriptGetGameManagerRestrictSelection);
  AUnit.Sub_0051A78C('procedure SetGameManagerRestrictSelection(value: boolean)', @DScriptSetGameManagerRestrictSelection);
  AUnit.Sub_0051A78C(' function GetGameManagerSelectionUseStep(): boolean', @DScriptGetGameManagerSelectionUseStep);
  AUnit.Sub_0051A78C('procedure SetGameManagerSelectionUseStep(value: boolean)', @DScriptSetGameManagerSelectionUseStep);
  AUnit.Sub_0051A78C(' function GetLocaleTableFileName: String', @DScriptGetLocaleTableFileName);
  AUnit.Sub_0051A78C('procedure SetLocaleTableFileName(const val: String)', @DScriptSetLocaleTableFileName);
  AUnit.Sub_0051A78C(' function GetLocaleTableListFileName: String', @DScriptGetLocaleTableListFileName);
  AUnit.Sub_0051A78C('procedure SetLocaleTableListFileName(const val: String)', @DScriptSetLocaleTableListFileName);
  AUnit.Sub_0051A78C(' function GetLocaleTableItem(const skey: String): String', @DScriptGetLocaleTableItem);
  AUnit.Sub_0051A78C(' function GetLocaleTableListItemByIndex(const ind: Integer; const skey: String): String', @DScriptGetLocaleTableListItemByIndex);
  AUnit.Sub_0051A78C(' function GetLocaleTableListItemByID(const sid, skey: String): String', @DScriptGetLocaleTableListItemByID);
  AUnit.Sub_0051A78C(' function GetLocaleTableListUseTags: Boolean', @DScriptGetLocaleTableListUseTags);
  AUnit.Sub_0051A78C('procedure SetLocaleTableListUseTags(const val: Boolean)', @DScriptSetLocaleTableListUseTags);
  AUnit.Sub_0051A78C(' function CountLocaleTableList: Integer', @DScriptCountLocaleTableList);
  AUnit.Sub_0051A78C(' function AddLocaleTableList(const id, filename: String): Integer', @DScriptAddLocaleTableList);
  AUnit.Sub_0051A78C('procedure DeleteLocaleTableList(const ind: Integer)', @DScriptDeleteLocaleTableList);
  AUnit.Sub_0051A78C(' function IndexOfLocaleTableList(const id: String): Integer', @DScriptIndexOfLocaleTableList);
  AUnit.Sub_0051A78C(' function IndexOfLocaleTableListByFile(const filename: String): Integer', @DScriptIndexOfLocaleTableListByFile);
  AUnit.Sub_0051A78C('procedure SaveLocaleTableList(const ind: Integer; const filename: String)', @DScriptSaveLocaleTableList);
  AUnit.Sub_0051A78C(' function GetCurrentGameMapType: Integer', @DScriptGetCurrentGameMapType);
  AUnit.Sub_0051A78C('procedure SetCurrentGameMapType(const val: Integer)', @DScriptSetCurrentGameMapType);
  AUnit.Sub_0051A78C('procedure ImportSnapShotToCurrentMap(const sfile: String)', @DScriptImportSnapShotToCurrentMap);
  AUnit.Sub_0051A78C('procedure ExprotSnapShotFromCurrentMap(const sfile: String)', @DScriptExprotSnapShotFromCurrentMap);
  AUnit.Sub_0051A78C(' function GetAvailableResolutionsToActiveParser(awide: Boolean; aminwidth, aminheight: Integer): Boolean', @DScriptGetAvailableResolutionsToActiveParser);
  AUnit.Sub_0051A78C(' procedure SetFullScreenMode(const amode: integer);', @DScriptSetFullScreenMode);
  AUnit.Sub_0051A78C(' function GetCurrentResolutionMode: Integer', @DScriptGetCurrentResolutionMode);
  AUnit.Sub_0051A78C('procedure SetDisplayMode(const mode: String)', @DScriptSetDisplayMode);
  AUnit.Sub_0051A78C(' function GetDisplayMode: String', @DScriptGetDisplayMode);
  AUnit.Sub_0051A78C(' procedure CleanRecordManager', @DScriptCleanRecordManager);
  AUnit.Sub_0051A78C(' procedure ClearRecordManager', @DScriptClearRecordManager);
  AUnit.Sub_0051A78C('procedure EnvironmentLoadLensFlareFromFile(const afile: String)', @DScriptEnvironmentLoadLensFlareFromFile);
  AUnit.Sub_0051A78C('procedure EnvironmentSetSkyDomeMaterial(const amatname: String)', @DScriptEnvironmentSetSkyDomeMaterial);
  AUnit.Sub_0051A78C('function  EnvironmentGetSkyDomeMaterial: String', @DScriptEnvironmentGetSkyDomeMaterial);
  AUnit.Sub_0051A78C('procedure EnvironmentSetFogDensity(avalue: Float)', @DScriptEnvironmentSetFogDensity);
  AUnit.Sub_0051A78C('function GetCurrentAIRegionHandle: Integer)', @DScriptGetCurrentAIRegionHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionNameByHandle(const reghnd: Integer; name: String)', @DScriptSetAIRegionNameByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionNameByHandle(const reghnd: Integer): String', @DScriptGetAIRegionNameByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionHandleByName(const name: String): Integer', @DScriptGetAIRegionHandleByName);
  AUnit.Sub_0051A78C(' function GetAIRegionHandleByIndex(const index: Integer): Integer', @DScriptGetAIRegionHandleByIndex);
  AUnit.Sub_0051A78C(' function GetAIRegionIndexByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionIndexByHandle);
  AUnit.Sub_0051A78C(' function CreateAIRegion(const name: String): Integer', @DScriptCreateAIRegion);
  AUnit.Sub_0051A78C(' function GetAIRegionEnabledByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionEnabledByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean)', @DScriptSetAIRegionEnabledByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionCountOfGroupsByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionCountOfGroupsByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionGRHandleByGroupIndexByHandle(const reghnd: Integer; groupindex: Integer): Integer', @DScriptGetAIRegionGRHandleByGroupIndexByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionCountOfGameObjectsByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionCountOfGameObjectsByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionGOHandleByGOIndexByHandle(const reghnd, index: Integer): Integer', @DScriptGetAIRegionGOHandleByGOIndexByHandle);
  AUnit.Sub_0051A78C(' function AIRegionDoScanObjectsByHandle(const reghnd: Integer): Integer', @DScriptAIRegionDoScanObjectsByHandle);
  AUnit.Sub_0051A78C(' function AIRegionDoScanObjectsExtByHandle(const reghnd: Integer; const clear, notify: boolean): Integer', @DScriptAIRegionDoScanObjectsExtByHandle);
  AUnit.Sub_0051A78C('procedure AIRegionDoUpdateObject(const reghnd, gohnd: Integer; const notify: boolean)', @DScriptAIRegionDoUpdateObject);
  AUnit.Sub_0051A78C('procedure AIRegionDoClearObjectsByHandle(const reghnd: Integer)', @DScriptAIRegionDoClearObjectsByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionNotifyStateNameByHandle(const reghnd: Integer): String', @DScriptGetAIRegionNotifyStateNameByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionNotifyStateNameByHandle(const reghnd: Integer; state: String)', @DScriptSetAIRegionNotifyStateNameByHandle);
  AUnit.Sub_0051A78C('procedure GetAIRegionExtendsByHandle(const reghnd: Integer; var minx, miny, maxx, maxy: Float)', @DScriptGetAIRegionExtendsByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionExtendsByHandle(const reghnd: Integer; minx, miny, maxx, maxy: Float)', @DScriptSetAIRegionExtendsByHandle);
  AUnit.Sub_0051A78C('procedure DeleteAIRegionByHandle(const reghnd: Integer)', @DScriptDeleteAIRegionByHandle);
  AUnit.Sub_0051A78C('procedure DeleteAIRegionByIndex(const airegind: Integer)', @DScriptDeleteAIRegionByIndex);
  AUnit.Sub_0051A78C('procedure AIRegionSaveToTextFile(const filename: String)', @DScriptAIRegionSaveToTextFile);
  AUnit.Sub_0051A78C('procedure AIRegionLoadFromTextFile(const filename: String)', @DScriptAIRegionLoadFromTextFile);
  AUnit.Sub_0051A78C('procedure AIRegionFromParserStruct(const parser: Integer)', @DScriptAIRegionFromParserStruct);
  AUnit.Sub_0051A78C('procedure AIRegionToParserStruct(const parser: Integer)', @DScriptAIRegionToParserStruct);
  AUnit.Sub_0051A78C(' function GetAIRegionStateMachineHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionStateMachineHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionStateMachineHandleByName(const regname: String): Integer', @DScriptGetAIRegionStateMachineHandleByName);
  AUnit.Sub_0051A78C(' function GetAIRegionScanObjectsByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionScanObjectsByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionScanObjectsByHandle(const reghnd: Integer; const scanobj: Boolean)', @DScriptSetAIRegionScanObjectsByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionOnProgressByHandle(const reghnd: Integer): String', @DScriptGetAIRegionOnProgressByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionOnProgressByHandle(const reghnd: Integer; const onprogress: String)', @DScriptSetAIRegionOnProgressByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionIntervalByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionIntervalByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionIntervalByHandle(const reghnd, interval: Integer)', @DScriptSetAIRegionIntervalByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionScanPlayerByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionScanPlayerByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionScanPlayerByHandle(const reghnd, plhnd: Integer)', @DScriptSetAIRegionScanPlayerByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionScanModeByHandle(const reghnd: Integer): Integer', @DScriptGetAIRegionScanModeByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionScanModeByHandle(const reghnd, scanmode: Integer)', @DScriptSetAIRegionScanModeByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionOnIncludeByHandle(const reghnd: Integer): String', @DScriptGetAIRegionOnIncludeByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionOnIncludeByHandle(const reghnd: Integer; const oninclude: String)', @DScriptSetAIRegionOnIncludeByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionOnDecludeByHandle(const reghnd: Integer): String', @DScriptGetAIRegionOnDecludeByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionOnDecludeByHandle(const reghnd: Integer; const ondeclude: String)', @DScriptSetAIRegionOnDecludeByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionOnNotifyByHandle(const reghnd: Integer): String', @DScriptGetAIRegionOnNotifyByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionOnNotifyByHandle(const reghnd: Integer; const onnotify: String)', @DScriptSetAIRegionOnNotifyByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionExecuteAsFuncByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionExecuteAsFuncByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionExecuteAsFuncByHandle(const reghnd: Integer; const execasfunc: Boolean)', @DScriptSetAIRegionExecuteAsFuncByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionUseCollisionByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUseCollisionByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionUseCollisionByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUseCollisionByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionUseScanPlayerByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUseScanPlayerByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionUseScanPlayerByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUseScanPlayerByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionUseInitializedByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUseInitializedByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionUseInitializedByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUseInitializedByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionUsePlayableObjByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUsePlayableObjByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionUsePlayableObjByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUsePlayableObjByHandle);
  AUnit.Sub_0051A78C(' function GetAIRegionUseVisibleByHandle(const reghnd: Integer): Boolean', @DScriptGetAIRegionUseVisibleByHandle);
  AUnit.Sub_0051A78C('procedure SetAIRegionUseVisibleByHandle(const reghnd: Integer; const val: Boolean)', @DScriptSetAIRegionUseVisibleByHandle);
  AUnit.Sub_0051A78C('procedure SetTerrainBordersStep(step: Float)', @DScriptSetTerrainBordersStep);
  AUnit.Sub_0051A78C(' function GetTerrainBordersStep: Float', @DScriptGetTerrainBordersStep);
  AUnit.Sub_0051A78C('procedure TerrainBordersSmooth', @DScriptTerrainBordersSmooth);
  AUnit.Sub_0051A78C('procedure TerrainBordersNormalize', @DScriptTerrainBordersNormalize);
  AUnit.Sub_0051A78C('procedure SetTerrainBordersEnabled(enabled: Boolean)', @DScriptSetTerrainBordersEnabled);
  AUnit.Sub_0051A78C(' function GetTerrainBordersEnabled: Boolean', @DScriptGetTerrainBordersEnabled);
  AUnit.Sub_0051A78C('procedure SetCurrentHDRIndex(hdrindex: Integer)', @DScriptSetCurrentHDRIndex);
  AUnit.Sub_0051A78C(' function GetCurrentHDRIndex: Integer', @DScriptGetCurrentHDRIndex);
  AUnit.Sub_0051A78C('procedure SetCurrentPHDRIndex(phdrindex: Integer)', @DScriptSetCurrentPHDRIndex);
  AUnit.Sub_0051A78C(' function GetCurrentPHDRIndex: Integer', @DScriptGetCurrentPHDRIndex);
  AUnit.Sub_0051A78C('procedure SetDateTimeManagerEnabled(enabled: Boolean)', @DScriptSetDateTimeManagerEnabled);
  AUnit.Sub_0051A78C(' function GetDateTimeManagerEnabled: Boolean', @DScriptGetDateTimeManagerEnabled);
  AUnit.Sub_0051A78C('procedure ImportCameras(const filename: String; clear: Boolean)', @DScriptImportCameras);
  AUnit.Sub_0051A78C('procedure ExportCameras(const filename: String)', @DScriptExportCameras);
  AUnit.Sub_0051A78C('procedure ImportTextCameras(const filename: String; clear: Boolean)', @DScriptImportTextCameras);
  AUnit.Sub_0051A78C('procedure ExportTextCameras(const filename: String)', @DScriptExportTextCameras);
  AUnit.Sub_0051A78C(' function GetDOFEnable(): Boolean', @DScriptGetDOFEnable);
  AUnit.Sub_0051A78C('procedure SetDOFEnable(const val: Boolean)', @DScriptSetDOFEnable);
  AUnit.Sub_0051A78C(' function GetSSAOEnable(): Boolean', @DScriptGetSSAOEnable);
  AUnit.Sub_0051A78C('procedure SetSSAOEnable(const val: Boolean)', @DScriptSetSSAOEnable);
  AUnit.Sub_0051A78C(' function GetFXAAEnable(): Boolean', @DScriptGetFXAAEnable);
  AUnit.Sub_0051A78C('procedure SetFXAAEnable(const val: Boolean)', @DScriptSetFXAAEnable);
  AUnit.Sub_0051A78C('procedure SetTextureFilteringQuality(const val: String)', @DScriptSetTextureFilteringQuality);
  AUnit.Sub_0051A78C('procedure SetAntiAliasing(const val: String)', @DScriptSetAntiAliasing);
  AUnit.Sub_0051A78C(' function GetTextureFilteringQuality: String', @DScriptGetTextureFilteringQuality);
  AUnit.Sub_0051A78C(' function GetAntiAliasing: String', @DScriptGetAntiAliasing);
  AUnit.Sub_0051A78C('procedure SetVSyncMode(const val: String)', @DScriptSetVSyncMode);
  AUnit.Sub_0051A78C(' function GetVSyncMode: String', @DScriptGetVSyncMode);
  AUnit.Sub_0051A78C(' function RayCastHeight(x, y: Float): Float', @DScriptRayCastHeight);
  AUnit.Sub_0051A78C(' function RayCastTerrain(x1, y1, z1, x2, y2, z2: Float; var xres, yres, zres: Float): Boolean', @DScriptRayCastTerrain);
  AUnit.Sub_0051A78C(' function RayCastWater(x, y: Float; var h: Float): Boolean', @DScriptRayCastWater);
  AUnit.Sub_0051A78C(' function GetMapMostFrequentTile(const x, y: Integer; const rad: Float): String', @DScriptGetMapMostFrequentTile);
  AUnit.Sub_0051A78C(' function GetMapAverageHeight(const x, y: Integer; const rad: Float): Float', @DScriptGetMapAverageHeight);
  AUnit.Sub_0051A78C(' function GetMapMinHeight(const x, y: Integer; const rad: Float): Float', @DScriptGetMapMinHeight);
  AUnit.Sub_0051A78C(' function GetMapMaxHeight(const x, y: Integer; const rad: Float): Float', @DScriptGetMapMaxHeight);
  AUnit.Sub_0051A78C('procedure GetMapMinMaxHeight(const x, y: Integer; const rad: Float; var minh, maxh: Float)', @DScriptGetMapMinMaxHeight);
  AUnit.Sub_0051A78C(' function GetMapAverageAngle(const x, y: Integer; const rad: Float): Float', @DScriptGetMapAverageAngle);
  AUnit.Sub_0051A78C(' function GetMapAverageHeightInRect(const minx, miny, maxx, maxy: Float): Float', @DScriptGetMapAverageHeightInRect);
  AUnit.Sub_0051A78C(' function GetMapMinHeightInRect(const minx, miny, maxx, maxy: Float): Float', @DScriptGetMapMinHeightInRect);
  AUnit.Sub_0051A78C(' function GetMapMaxHeightInRect(const minx, miny, maxx, maxy: Float): Float', @DScriptGetMapMaxHeightInRect);
  AUnit.Sub_0051A78C('procedure GetMapMinMaxHeightInRect(const minx, miny, maxx, maxy: Float; var minh, maxh: Float)', @DScriptGetMapMinMaxHeightInRect);
  AUnit.Sub_0051A78C(' function GetClimaticZoneIndexByParams(const tile: Integer): Integer', @DScriptGetClimaticZoneIndexByParams);
  AUnit.Sub_0051A78C('procedure GetGameObjectsInArea(const x, y: Integer; const rad: Float; playername: String)', @DScriptGetGameObjectsInArea);
  AUnit.Sub_0051A78C('procedure GetGameObjectsInAreaFloat(const x, y: Float; const rad: Float; playername: String)', @DScriptGetGameObjectsInAreaFloat);
  AUnit.Sub_0051A78C('procedure GetGameObjectsInAreaByHandle(const x, y, rad: Float; plhnd: Integer)', @DScriptGetGameObjectsInAreaByHandle);
  AUnit.Sub_0051A78C('procedure GetGameObjectsInRadius(x, y, r: Float; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean)', @DScriptGetGameObjectsInRadius);
  AUnit.Sub_0051A78C(' function GetGameObjectListByIndex(index: Integer): Integer', @DScriptGetGameObjectListByIndex);
  AUnit.Sub_0051A78C(' function GetGameObjectListCount(): Integer', @DScriptGetGameObjectListCount);
  AUnit.Sub_0051A78C('procedure GetDecalsInArea(const x, y: Integer; const rad: Float)', @DScriptGetDecalsInArea);
  AUnit.Sub_0051A78C(' function IsChildInCircle(const centerx, centery, radius: Float; const playername, basename: String): Boolean', @DScriptIsChildInCircle);
  AUnit.Sub_0051A78C(' function IsDecalInCircle(const centerx, centery, radius: Float; const materialname: String): Boolean', @DScriptIsDecalInCircle);
  AUnit.Sub_0051A78C(' function GetPresetByParams(const zoneindex: Integer; const minheight, maxheight, angle: Float): Integer', @DScriptGetPresetByParams);
  AUnit.Sub_0051A78C(' function GetDecalMaterialNameByHandle(const handle: Integer): String', @DScriptGetDecalMaterialNameByHandle);
  AUnit.Sub_0051A78C(' function GetTileIndex(const i, j: Integer): Integer', @DScriptGetTileIndex);
  AUnit.Sub_0051A78C('procedure SetTileIndex(const i, j, tile: Integer)', @DScriptSetTileIndex);
  AUnit.Sub_0051A78C(' function GetTileName(const i, j: Integer): String', @DScriptGetTileName);
  AUnit.Sub_0051A78C(' function GetWater(const i, j: Integer): Boolean', @DScriptGetWater);
  AUnit.Sub_0051A78C(' function GetWaterExt(const x, y: Float; var woffset: Float): Boolean', @DScriptGetWaterExt);
  AUnit.Sub_0051A78C(' function GetRiverMapValue(const i, j: Integer): Boolean', @DScriptGetRiverMapValue);
  AUnit.Sub_0051A78C(' function GetPointDecalDistance(const dhandle: Integer; const x, y: Float): Float', @DScriptGetPointDecalDistance);
  AUnit.Sub_0051A78C('procedure BreakWallByGOHandle(const gohandle: Integer)', @DScriptBreakWallByGOHandle);
  AUnit.Sub_0051A78C('procedure PrepareSpaceChildren', @DScriptPrepareSpaceChildren);
  AUnit.Sub_0051A78C(' function GetWallCount: Integer', @DScriptGetWallCount);
  AUnit.Sub_0051A78C(' function GetWallExtentsByIndex(wallindex: Integer; var leftx, leftz, rightx, rightz: Float): Boolean', @DScriptGetWallExtentsByIndex);
  AUnit.Sub_0051A78C(' function IsSegmentWallsIntersect(const x0, y0, x1, y1: Float; var xres, yres: Float): Boolean', @DScriptIsSegmentWallsIntersect);
  AUnit.Sub_0051A78C('procedure GetWallNearestPoint(const posx, posy: Float; var resx, resy: Float)', @DScriptGetWallNearestPoint);
  AUnit.Sub_0051A78C('procedure GetWallNearestPointAndIndex(const posx, posy: Float; var resx, resy: Float; var index: Integer)', @DScriptGetWallNearestPointAndIndex);
  AUnit.Sub_0051A78C(' function IsPointInsideCastle(const posx, posy: Float): Boolean', @DScriptIsPointInsideCastle);
  AUnit.Sub_0051A78C('procedure LoadPatterns(const binload, objload: Boolean)', @DScriptLoadPatterns);
  AUnit.Sub_0051A78C('procedure UnloadPatterns(const binunload, objunload: Boolean)', @DScriptUnloadPatterns);
  AUnit.Sub_0051A78C('procedure MapGeneratorSmoothTiles()', @DScriptMapGeneratorSmoothTiles);
  AUnit.Sub_0051A78C('procedure StandPatternWithAngle(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float)', @DScriptStandPatternWithAngle);
  AUnit.Sub_0051A78C('procedure StandPattern(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float)', @DScriptStandPattern);
  AUnit.Sub_0051A78C(' function StandPatternAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer', @DScriptStandPatternAdv);
  AUnit.Sub_0051A78C(' function StandPatternWithAngleAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer', @DScriptStandPatternWithAngleAdv);
  AUnit.Sub_0051A78C(' function GetPatternMaskWidth(const patternname: String): Integer', @DScriptGetPatternMaskWidth);
  AUnit.Sub_0051A78C(' function GetPatternMaskHeight(const patternname: String): Integer', @DScriptGetPatternMaskHeight);
  AUnit.Sub_0051A78C(' function GetPatternMaskValue(const patternname: String; i, j: Integer): Boolean', @DScriptGetPatternMaskValue);
  AUnit.Sub_0051A78C(' function GetPatternOffsetX(const patternname: String): Float', @DScriptGetPatternOffsetX);
  AUnit.Sub_0051A78C(' function GetPatternOffsetZ(const patternname: String): Float', @DScriptGetPatternOffsetZ);
  AUnit.Sub_0051A78C(' function GetPatternMaskStand(const patternname: String): Boolean', @DScriptGetPatternMaskStand);
  AUnit.Sub_0051A78C(' function GetPatternInvMaskStand(const patternname: String): Boolean', @DScriptGetPatternInvMaskStand);
  AUnit.Sub_0051A78C(' function GetPatternMapValue(const i, j: Integer): Boolean', @DScriptGetPatternMapValue);
  AUnit.Sub_0051A78C('procedure ResetPatternMap(const val: Boolean)', @DScriptResetPatternMap);
  AUnit.Sub_0051A78C('procedure MapGeneratorSmoothTerrain(const x, y, passes: Integer; const radius: Float)', @DScriptMapGeneratorSmoothTerrain);
  AUnit.Sub_0051A78C('procedure RaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)', @DScriptRaiseTerrain);
  AUnit.Sub_0051A78C('procedure LowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)', @DScriptLowerTerrain);
  AUnit.Sub_0051A78C('procedure PlateauTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const reproduce: Boolean)', @DScriptPlateauTerrain);
  AUnit.Sub_0051A78C('procedure SmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer)', @DScriptSmoothTerrain);
  AUnit.Sub_0051A78C('procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)', @DScriptRandomHeightTerrain);
  AUnit.Sub_0051A78C('procedure PaintTerrain(const x, y: Float; const tilebrush, cliffbrush, waterbrush: Integer; const ramp: Boolean; const cliffapply, level, size: Integer; const round, reproduce: Boolean)', @DScriptPaintTerrain);
  AUnit.Sub_0051A78C(' function GetHeightData(const x, y: Integer): Float', @DScriptGetHeightData);
  AUnit.Sub_0051A78C('procedure SetHeightData(const x, y: Integer; const cheightvalue: Float)', @DScriptSetHeightData);
  AUnit.Sub_0051A78C(' function GetTerrainColorMode: Integer', @DScriptGetTerrainColorMode);
  AUnit.Sub_0051A78C('procedure SetTerrainColorMode(const mode: Integer)', @DScriptSetTerrainColorMode);
  AUnit.Sub_0051A78C('procedure GetTerrainColorData(const x, y: Integer; var r: Float; var g: Float; var b: Float; var a: Float)', @DScriptGetTerrainColorData);
  AUnit.Sub_0051A78C('procedure SetTerrainColorData(const x, y: Integer; const r, g, b, a: Float)', @DScriptSetTerrainColorData);
  AUnit.Sub_0051A78C('procedure TerrainUpdate(const terrainupdate, horizontexture: Boolean)', @DScriptTerrainUpdate);
  AUnit.Sub_0051A78C(' function FindUniqIdByGameObject(const gohnd: Integer): Integer', @DScriptFindUniqIdByGameObject);
  AUnit.Sub_0051A78C(' function FindGameObjectByUniqId(const id: Integer): Integer', @DScriptFindGameObjectByUniqId);
  AUnit.Sub_0051A78C(' function PutDecalByName(const x, y: Float; const decalname: String): Integer', @DScriptPutDecalByName);
  AUnit.Sub_0051A78C('procedure DestroyDecalByHandle(const dhandle: Integer)', @DScriptDestroyDecalByHandle);
  AUnit.Sub_0051A78C('procedure SetVisibilityCulling(const val: Boolean)', @DScriptSetVisibilityCulling);
  AUnit.Sub_0051A78C(' function GetVisibilityCulling: Boolean', @DScriptGetVisibilityCulling);
  AUnit.Sub_0051A78C('procedure SetObjectBasedVisibilityCulling(const val: Boolean)', @DScriptSetObjectBasedVisibilityCulling);
  AUnit.Sub_0051A78C(' function GetObjectBasedVisibilityCulling: Boolean', @DScriptGetObjectBasedVisibilityCulling);
  AUnit.Sub_0051A78C('procedure SetTerrainBordersVisible(const val: Boolean)', @DScriptSetTerrainBordersVisible);
  AUnit.Sub_0051A78C(' function GetTerrainBordersVisible: Boolean', @DScriptGetTerrainBordersVisible);
  AUnit.Sub_0051A78C('procedure SetTerrainVisible(const val: Boolean)', @DScriptSetTerrainVisible);
  AUnit.Sub_0051A78C(' function GetTerrainVisible: Boolean', @DScriptGetTerrainVisible);
  AUnit.Sub_0051A78C('procedure SetTerrainRayCastPrecison(const val: Float)', @DScriptSetTerrainRayCastPrecison);
  AUnit.Sub_0051A78C(' function GetTerrainRayCastPrecison: Float', @DScriptGetTerrainRayCastPrecison);
  AUnit.Sub_0051A78C('procedure ViewerBufferRender', @DScriptViewerBufferRender);
  AUnit.Sub_0051A78C('procedure ViewerBufferInvalidate', @DScriptViewerBufferInvalidate);
  AUnit.Sub_0051A78C('procedure ViewerBufferUpdate', @DScriptViewerBufferUpdate);
  AUnit.Sub_0051A78C('procedure CadencerProgressDeltaTime', @DScriptCadencerProgressDeltaTime);
  AUnit.Sub_0051A78C('procedure CadencerReset', @DScriptCadencerReset);
  AUnit.Sub_0051A78C('procedure CadencerProgress', @DScriptCadencerProgress);
  AUnit.Sub_0051A78C(' function GetCadencerSleepLength: Integer', @DScriptGetCadencerSleepLength);
  AUnit.Sub_0051A78C('procedure SetCadencerSleepLength(v: Integer)', @DScriptSetCadencerSleepLength);
  AUnit.Sub_0051A78C(' function GetCadencerTimeMultiplier: Float', @DScriptGetCadencerTimeMultiplier);
  AUnit.Sub_0051A78C('procedure SetCadencerTimeMultiplier(v: Float)', @DScriptSetCadencerTimeMultiplier);
  AUnit.Sub_0051A78C(' function GetCadencerMode: Integer', @DScriptGetCadencerMode);
  AUnit.Sub_0051A78C('procedure SetCadencerMode(v: Integer)', @DScriptSetCadencerMode);
  AUnit.Sub_0051A78C('procedure CadencerRestart', @DScriptCadencerRestart);
  AUnit.Sub_0051A78C(' function ASAPCadencerCount: Integer', @DScriptASAPCadencerCount);
  AUnit.Sub_0051A78C('procedure UnlockUpdating', @DScriptUnlockUpdating);
  AUnit.Sub_0051A78C(' function FramesPerSecond: Float', @DScriptFramesPerSecond);
  AUnit.Sub_0051A78C(' function FramesPerSecondText(decimals: Integer): String', @DScriptFramesPerSecondText);
  AUnit.Sub_0051A78C('procedure GetPerformanceView(var atotal, arender, aprogress, alansend, alanrecv: Boolean)', @DScriptGetPerformanceView);
  AUnit.Sub_0051A78C('procedure SetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean)', @DScriptSetPerformanceView);
  AUnit.Sub_0051A78C('procedure DecalSetManagerBuildConnections(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey: Integer)', @DScriptDecalSetManagerBuildConnections);
  AUnit.Sub_0051A78C('procedure DecalSetManagerBuildConnections64(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey0, randkey1: Integer)', @DScriptDecalSetManagerBuildConnections64);
  AUnit.Sub_0051A78C(' function AddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle: Float; const libdecalname, decalname: String): Integer', @DScriptAddNewDecalByLibName);
  AUnit.Sub_0051A78C('procedure GetDecalDataByHandle(dechnd: Integer; var w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; var texrot, texscale, texoff, texoffrot: Boolean; var libmat, decname: String)', @DScriptGetDecalDataByHandle);
  AUnit.Sub_0051A78C('procedure SetDecalDataByHandle(dechnd: Integer; w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; texrot, texscale, texoff, texoffrot: Boolean; libmat, decname: String)', @DScriptSetDecalDataByHandle);
  AUnit.Sub_0051A78C(' function GetDecalNameByHandle(dechnd: Integer): String', @DScriptGetDecalNameByHandle);
  AUnit.Sub_0051A78C('procedure SetDecalNameByHandle(dechnd: Integer; decname: String)', @DScriptSetDecalNameByHandle);
  AUnit.Sub_0051A78C('procedure GetDecalPositionByHandle(dechnd: Integer; var x, z: Float)', @DScriptGetDecalPositionByHandle);
  AUnit.Sub_0051A78C('procedure SetDecalPositionByHandle(dechnd: Integer; x, z: Float)', @DScriptSetDecalPositionByHandle);
  AUnit.Sub_0051A78C(' function GetDecalTexRollAngleByHandle(dechnd: Integer): Float', @DScriptGetDecalTexRollAngleByHandle);
  AUnit.Sub_0051A78C('procedure SetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Float)', @DScriptSetDecalTexRollAngleByHandle);
  AUnit.Sub_0051A78C(' function GetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean', @DScriptGetDecalTexFlipVerticalByHandle);
  AUnit.Sub_0051A78C('procedure SetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean)', @DScriptSetDecalTexFlipVerticalByHandle);
  AUnit.Sub_0051A78C(' function GetDecalParentHndByHandle(dechnd: Integer): Integer', @DScriptGetDecalParentHndByHandle);
  AUnit.Sub_0051A78C('procedure SetDecalParentHndByHandle(dechnd, parenthnd: Integer)', @DScriptSetDecalParentHndByHandle);
  AUnit.Sub_0051A78C('procedure DoDecalPositionChangedByHandle(dechnd: Integer)', @DScriptDoDecalPositionChangedByHandle);
  AUnit.Sub_0051A78C('procedure DoDecalSeasonChangedByHandle(dechnd: Integer)', @DScriptDoDecalSeasonChangedByHandle);
  AUnit.Sub_0051A78C(' function DecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer', @DScriptDecalManagerGetDecalIndexByHandle);
  AUnit.Sub_0051A78C(' function DecalManagerGetDecalHandleByName(decname: String): Integer', @DScriptDecalManagerGetDecalHandleByName);
  AUnit.Sub_0051A78C(' function DecalManagerGetDecalHandleByNameExt(decname, libmatname: String): Integer', @DScriptDecalManagerGetDecalHandleByNameExt);
  AUnit.Sub_0051A78C(' function DecalManagerGetDecalHandleByIndex(decindex: Integer): Integer', @DScriptDecalManagerGetDecalHandleByIndex);
  AUnit.Sub_0051A78C(' function DecalManagerGetDecalCount: Integer', @DScriptDecalManagerGetDecalCount);
  AUnit.Sub_0051A78C('procedure DecalManagerClear', @DScriptDecalManagerClear);
  AUnit.Sub_0051A78C('procedure AddObjectToDestroyList(handle: Integer)', @DScriptAddObjectToDestroyList);
  AUnit.Sub_0051A78C(' function IsEditor: Boolean', @DScriptIsEditor);
  AUnit.Sub_0051A78C(' function IsEngine: Boolean', @DScriptIsEngine);
  AUnit.Sub_0051A78C(' function IsEditorAIX: Boolean', @DScriptIsEditorAIX);
  AUnit.Sub_0051A78C(' function ApplicationInvalidate(const framespersecond: Float): Boolean', @DScriptApplicationInvalidate);
  AUnit.Sub_0051A78C('procedure ApplicationProcessMessages', @DScriptApplicationProcessMessages);
  AUnit.Sub_0051A78C(' function FrameCount: Integer', @DScriptFrameCount);
  AUnit.Sub_0051A78C(' function LastFrameTime: Float', @DScriptLastFrameTime);
  AUnit.Sub_0051A78C('procedure ResetPerformanceMonitor', @DScriptResetPerformanceMonitor);
  AUnit.Sub_0051A78C(' function GetAppSaveDirectoryPath: String', @DScriptGetAppSaveDirectoryPath);
  AUnit.Sub_0051A78C(' function GetFogEnable: Boolean', @DScriptGetFogEnable);
  AUnit.Sub_0051A78C('procedure SetFogEnable(const val: Boolean)', @DScriptSetFogEnable);
  AUnit.Sub_0051A78C('procedure ResourceLODActorLibraryFullRequestPools', @DScriptResourceLODActorLibraryFullRequestPools);
  AUnit.Sub_0051A78C('procedure ResourceLODActorLibraryFullReload', @DScriptResourceLODActorLibraryFullReload);
  AUnit.Sub_0051A78C('procedure ResourceLODActorLibraryDestroyImposterHandles', @DScriptResourceLODActorLibraryDestroyImposterHandles);
  AUnit.Sub_0051A78C(' function GetResourceLODActorLibraryCount: Integer', @DScriptGetResourceLODActorLibraryCount);
  AUnit.Sub_0051A78C(' function GetResourceLODActorLibraryLibActorNameByIndex(index: integer): String', @DScriptGetResourceLODActorLibraryLibActorNameByIndex);
  AUnit.Sub_0051A78C(' function GetResourceLODActorLibraryLibActorHandleByIndex(index: integer): Integer', @DScriptGetResourceLODActorLibraryLibActorHandleByIndex);
  AUnit.Sub_0051A78C('procedure ResourceTexturesReload', @DScriptResourceTexturesReload);
  AUnit.Sub_0051A78C('procedure GetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; var enabled: Boolean; var min, max: Float; var baselevel, maxlevel: Integer)', @DScriptGetResourceTexturesLODBias);
  AUnit.Sub_0051A78C('procedure SetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; enabled: Boolean; min, max: Float; baselevel, maxlevel: Integer)', @DScriptSetResourceTexturesLODBias);
  AUnit.Sub_0051A78C(' function GetOGLTextureLODBias: Float', @DScriptGetOGLTextureLODBias);
  AUnit.Sub_0051A78C('procedure SetOGLTextureLODBias(bias: Float)', @DScriptSetOGLTextureLODBias);
  AUnit.Sub_0051A78C(' function GetLibActorHandleByLibActorName(libactorname: String): Integer', @DScriptGetLibActorHandleByLibActorName);
  AUnit.Sub_0051A78C('procedure LibActorReloadByHandle(libactorhandle: Integer)', @DScriptLibActorReloadByHandle);
  AUnit.Sub_0051A78C('procedure LibActorRequestPoolsByHandle(libactorhandle: Integer)', @DScriptLibActorRequestPoolsByHandle);
  AUnit.Sub_0051A78C('procedure LibActorLoadByHandle(libactorhandle: Integer; filename: String)', @DScriptLibActorLoadByHandle);
  AUnit.Sub_0051A78C('procedure LibActorSaveByHandle(libactorhandle: Integer; filename: String)', @DScriptLibActorSaveByHandle);
  AUnit.Sub_0051A78C('procedure LibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer)', @DScriptLibActorGetMeshPoolDistIMByHandle);
  AUnit.Sub_0051A78C('procedure LibActorPrepareDistanceMaxByHandle(libactorhandle: Integer)', @DScriptLibActorPrepareDistanceMaxByHandle);
  AUnit.Sub_0051A78C('procedure LibActorDestroyImposterHandlesByHandle(libactorhandle: Integer)', @DScriptLibActorDestroyImposterHandlesByHandle);
  AUnit.Sub_0051A78C('procedure LibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min, max, minim, maxim: Float)', @DScriptLibActorShaderLODListCalcMinMaxByHandle);
  AUnit.Sub_0051A78C(' function GetLibActorDistanceMaxByHandle(libactorhandle: Integer): Float', @DScriptGetLibActorDistanceMaxByHandle);
  AUnit.Sub_0051A78C('procedure SetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Float)', @DScriptSetLibActorDistanceMaxByHandle);
  AUnit.Sub_0051A78C('procedure GetLibActorMeshPoolDataByHandle(libactorhandle: Integer; var pooled: Boolean; var childpooled: Integer; var poolmindist: Float; var poolmaxdist: Float; var childpoolmaxdist: Float)', @DScriptGetLibActorMeshPoolDataByHandle);
  AUnit.Sub_0051A78C('procedure SetLibActorMeshPoolDataByHandle(libactorhandle: Integer; pooled: Boolean; childpooled: Integer; poolmindist, poolmaxdist, childpoolmaxdist: Float)', @DScriptSetLibActorMeshPoolDataByHandle);
  AUnit.Sub_0051A78C('procedure GetLibActorShaderLODListDataByHandle(libactorhandle: Integer; var enabled: Boolean; var childpooled: Integer; var childpoolmax: Float)', @DScriptGetLibActorShaderLODListDataByHandle);
  AUnit.Sub_0051A78C('procedure SetLibActorShaderLODListDataByHandle(libactorhandle: Integer; enabled: Boolean; childpooled: Integer; childpoolmax: Float)', @DScriptSetLibActorShaderLODListDataByHandle);
  AUnit.Sub_0051A78C('procedure LibActorShaderLODListClearByHandle(libactorhandle: Integer)', @DScriptLibActorShaderLODListClearByHandle);
  AUnit.Sub_0051A78C(' function LibActorShaderLODListAddByHandle(libactorhandle: Integer): Integer', @DScriptLibActorShaderLODListAddByHandle);
  AUnit.Sub_0051A78C(' function GetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer', @DScriptGetLibActorShaderLODListCountByHandle);
  AUnit.Sub_0051A78C('procedure GetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float)', @DScriptGetLibActorShaderLODDataByHandleByIndex);
  AUnit.Sub_0051A78C('procedure SetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind: Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode, norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float)', @DScriptSetLibActorShaderLODDataByHandleByIndex);
  AUnit.Sub_0051A78C('procedure LibActorDynamicUniformsClearByHandle(libactorhandle: Integer)', @DScriptLibActorDynamicUniformsClearByHandle);
  AUnit.Sub_0051A78C(' function LibActorDynamicUniformsAddByHandle(libactorhandle: Integer): Integer', @DScriptLibActorDynamicUniformsAddByHandle);
  AUnit.Sub_0051A78C(' function GetLibActorDynamicUniformsCountByHandle(libactorhandle: Integer): Integer', @DScriptGetLibActorDynamicUniformsCountByHandle);
  AUnit.Sub_0051A78C('procedure GetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; var ui: Integer; var uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Float)', @DScriptGetLibActorDynamicUniformsDataByHandleByIndex);
  AUnit.Sub_0051A78C('procedure SetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind: Integer; ui: Integer; uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w, uv3x, uv3y, uv3z, uv3w: Float)', @DScriptSetLibActorDynamicUniformsDataByHandleByIndex);
  AUnit.Sub_0051A78C(' function GetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer', @DScriptGetLibActorLODActorCollectionCountByHandle);
  AUnit.Sub_0051A78C(' function GetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Boolean', @DScriptGetLibActorLODActorCollectionImpostoredByHandleByIndex);
  AUnit.Sub_0051A78C('procedure SetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; impostored: Boolean)', @DScriptSetLibActorLODActorCollectionImpostoredByHandleByIndex);
  AUnit.Sub_0051A78C('procedure GetLibActorImpDataByHndByInd(hnd,ind: Integer; var fr,smpsz,light,ref,comp,magf,minf: Integer; var imblend,imalpha,impers,imrot: Boolean; var smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float)', @DScriptGetLibActorImpDataByHndByInd);
  AUnit.Sub_0051A78C('procedure SetLibActorImpDataByHndByInd(hnd,ind: Integer; fr,smpsz,light,ref,comp,magf,minf: Integer; imblend,imalpha,impers,imrot: Boolean; smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float)', @DScriptSetLibActorImpDataByHndByInd);
  AUnit.Sub_0051A78C(' function GetLibActorImpCoronasAddByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer', @DScriptGetLibActorImpCoronasAddByHandleByIndex);
  AUnit.Sub_0051A78C(' function GetLibActorImpCoronasCountByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer', @DScriptGetLibActorImpCoronasCountByHandleByIndex);
  AUnit.Sub_0051A78C('procedure GetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; var elevation: Float; var samples: Integer)', @DScriptGetLibActorImpCoronasDataByHandleByIndex);
  AUnit.Sub_0051A78C('procedure SetLibActorImpCoronasDataByHandleByIndex(libactorhandle, lodactorcollectionindex, coronasindex: Integer; elevation: Float; samples: Integer)', @DScriptSetLibActorImpCoronasDataByHandleByIndex);
  AUnit.Sub_0051A78C(' function GetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Float', @DScriptGetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex);
  AUnit.Sub_0051A78C('procedure GetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer)', @DScriptGetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex);
  AUnit.Sub_0051A78C('procedure GetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer; var x: Integer; var y: Integer)', @DScriptGetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex);
  AUnit.Sub_0051A78C(' function GetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle, lodactorcollectionindex: Integer): Integer', @DScriptGetLibActorLODActorCollectionCountLODByHandleByIndex);
  AUnit.Sub_0051A78C(' function GetLibActorLODActorCollectionDistanceMinByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Float', @DScriptGetLibActorLODActorCollectionDistanceMinByHandleByIndex);
  AUnit.Sub_0051A78C(' function GetLibActorLODActorCollectionDistanceMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer): Float', @DScriptGetLibActorLODActorCollectionDistanceMaxByHandleByIndex);
  AUnit.Sub_0051A78C('procedure SetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex(libactorhandle, lodactorcollectionindex, lodindex: Integer; min, max: Float)', @DScriptSetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex);
  AUnit.Sub_0051A78C(' function GetDecalVisibleByHandle(dechnd: Integer): Boolean', @DScriptGetDecalVisibleByHandle);
  AUnit.Sub_0051A78C('procedure SetDecalVisibleByHandle(dechnd: Integer; visible: Boolean)', @DScriptSetDecalVisibleByHandle);
  AUnit.Sub_0051A78C(' function DecalManagerGetDecalMaxDist: Float', @DScriptDecalManagerGetDecalMaxDist);
  AUnit.Sub_0051A78C('procedure DecalManagerSetDecalMaxDist(maxdist: Float)', @DScriptDecalManagerSetDecalMaxDist);
  AUnit.Sub_0051A78C(' function GetUseZLib: Boolean', @DScriptGetUseZLib);
  AUnit.Sub_0051A78C('procedure SetUseZLib(val: Boolean)', @DScriptSetUseZLib);
  AUnit.Sub_0051A78C(' function GetFormatMap: Integer', @DScriptGetFormatMap);
  AUnit.Sub_0051A78C('procedure SetFormatMap(val: Integer)', @DScriptSetFormatMap);
  AUnit.Sub_0051A78C('procedure TopologyCreate', @DScriptTopologyCreate);
  AUnit.Sub_0051A78C(' function IsTopologyExist: Boolean', @DScriptIsTopologyExist);
  AUnit.Sub_0051A78C('procedure TopologyAddPathGameObjectByHandle(gohandle: Integer)', @DScriptTopologyAddPathGameObjectByHandle);
  AUnit.Sub_0051A78C('procedure TopologyClearPathGameObjects', @DScriptTopologyClearPathGameObjects);
  AUnit.Sub_0051A78C('procedure TopologyAddPathGroupByHandle(grhandle: Integer)', @DScriptTopologyAddPathGroupByHandle);
  AUnit.Sub_0051A78C('procedure TopologyClearPathGroups', @DScriptTopologyClearPathGroups);
  AUnit.Sub_0051A78C('procedure TopologyGetPath', @DScriptTopologyGetPath);
  AUnit.Sub_0051A78C('procedure TopologyGetPathExt(quadtree, prior: Integer; tpo: String)', @DScriptTopologyGetPathExt);
  AUnit.Sub_0051A78C('procedure TopologyBuild', @DScriptTopologyBuild);
  AUnit.Sub_0051A78C('procedure TopologyRecalcAllQuadTrees', @DScriptTopologyRecalcAllQuadTrees);
  AUnit.Sub_0051A78C('procedure TopologyUpdate(minx, miny, maxx, maxy: Float)', @DScriptTopologyUpdate);
  AUnit.Sub_0051A78C(' function TopologyGetZoneSize: Integer', @DScriptTopologyGetZoneSize);
  AUnit.Sub_0051A78C('procedure TopologySetZoneSize(val: Integer)', @DScriptTopologySetZoneSize);
  AUnit.Sub_0051A78C(' function TopologyGetMaxZoneSize: Integer', @DScriptTopologyGetMaxZoneSize);
  AUnit.Sub_0051A78C('procedure TopologySetMaxZoneSize(val: Integer)', @DScriptTopologySetMaxZoneSize);
  AUnit.Sub_0051A78C(' function TopologyGetTopologyQuadTree: Integer', @DScriptTopologyGetTopologyQuadTree);
  AUnit.Sub_0051A78C('procedure TopologySetTopologyQuadTree(val: Integer)', @DScriptTopologySetTopologyQuadTree);
  AUnit.Sub_0051A78C(' function TopologyGetPathQuadTree: Integer', @DScriptTopologyGetPathQuadTree);
  AUnit.Sub_0051A78C('procedure TopologySetPathQuadTree(val: Integer)', @DScriptTopologySetPathQuadTree);
  AUnit.Sub_0051A78C(' function TopologyGetTopologyPriority: Integer', @DScriptTopologyGetTopologyPriority);
  AUnit.Sub_0051A78C('procedure TopologySetTopologyPriority(val: Integer)', @DScriptTopologySetTopologyPriority);
  AUnit.Sub_0051A78C(' function TopologyGetPathPriority: Integer', @DScriptTopologyGetPathPriority);
  AUnit.Sub_0051A78C('procedure TopologySetPathPriority(val: Integer)', @DScriptTopologySetPathPriority);
  AUnit.Sub_0051A78C(' function TopologyGetPosSearchRadius: Integer', @DScriptTopologyGetPosSearchRadius);
  AUnit.Sub_0051A78C('procedure TopologySetPosSearchRadius(val: Integer)', @DScriptTopologySetPosSearchRadius);
  AUnit.Sub_0051A78C('procedure TopologyGetBypassMap(i, j: Integer; var index, val: Integer)', @DScriptTopologyGetBypassMap);
  AUnit.Sub_0051A78C(' function TopologyGetPathDistance(stx, sty, endx, endy: Float; birregular: Boolean): Float', @DScriptTopologyGetPathDistance);
  AUnit.Sub_0051A78C(' function TopologyGetBufferSize: Integer', @DScriptTopologyGetBufferSize);
  AUnit.Sub_0051A78C('procedure TopologySetBufferSize(val: Integer)', @DScriptTopologySetBufferSize);
  AUnit.Sub_0051A78C(' function TopologyGetConnectionRadius: Integer', @DScriptTopologyGetConnectionRadius);
  AUnit.Sub_0051A78C('procedure TopologySetConnectionRadius(val: Integer)', @DScriptTopologySetConnectionRadius);
  AUnit.Sub_0051A78C(' function TopologyGetZoneIndex(x, y: Float): Integer', @DScriptTopologyGetZoneIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneIndexByArrayIndices(i, j: Integer): Integer', @DScriptTopologyGetZoneIndexByArrayIndices);
  AUnit.Sub_0051A78C(' function TopologyGetZonesCount: Integer', @DScriptTopologyGetZonesCount);
  AUnit.Sub_0051A78C('procedure TopologyGetZoneCenterByIndex(ind: Integer; var x, y: Float)', @DScriptTopologyGetZoneCenterByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneTrackPointsCountByIndex(ind: Integer): Integer', @DScriptTopologyGetZoneTrackPointsCountByIndex);
  AUnit.Sub_0051A78C('procedure TopologyGetZoneTrackPointCoordsByIndex(tzind, tpind: Integer; var x, y: Float)', @DScriptTopologyGetZoneTrackPointCoordsByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneWeightByIndex(ind: Integer): Float', @DScriptTopologyGetZoneWeightByIndex);
  AUnit.Sub_0051A78C('procedure TopologySetZoneWeightByIndex(ind: Integer; val: Float)', @DScriptTopologySetZoneWeightByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneBufferByIndex(ind: Integer): Pointer', @DScriptTopologyGetZoneBufferByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneConnectionsCountByIndex(zone: Integer): Integer', @DScriptTopologyGetZoneConnectionsCountByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneConnectionByIndex(zone, ind: Integer): Integer', @DScriptTopologyGetZoneConnectionByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneConnectionDistByIndex(zone, ind: Integer): Integer', @DScriptTopologyGetZoneConnectionDistByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneNeighboursCountByIndex(zone: Integer): Integer', @DScriptTopologyGetZoneNeighboursCountByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneNeighbourByIndex(zone, ind: Integer): Integer', @DScriptTopologyGetZoneNeighbourByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneNeedPathByIndex(zone: Integer): Boolean', @DScriptTopologyGetZoneNeedPathByIndex);
  AUnit.Sub_0051A78C('procedure TopologySetZoneNeedPathByIndex(zone: Integer; needpath: Boolean)', @DScriptTopologySetZoneNeedPathByIndex);
  AUnit.Sub_0051A78C('procedure TopologyGetZoneExtents(zone: Integer; var imin, jmin, imax, jmax: Integer)', @DScriptTopologyGetZoneExtents);
  AUnit.Sub_0051A78C(' function TopologyGetZoneCheckedByIndex(ind: Integer): Boolean', @DScriptTopologyGetZoneCheckedByIndex);
  AUnit.Sub_0051A78C('procedure TopologySetZoneCheckedByIndex(ind: Integer; val: Boolean)', @DScriptTopologySetZoneCheckedByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetZoneRegionByIndex(ind: Integer): Integer', @DScriptTopologyGetZoneRegionByIndex);
  AUnit.Sub_0051A78C('procedure TopologySetZoneRegionByIndex(ind: Integer; val: Integer)', @DScriptTopologySetZoneRegionByIndex);
  AUnit.Sub_0051A78C(' function TopologyGetPositionInRegion(x, y : Float; region, rad : Integer; var resX, resY : Float) : Boolean', @DScriptTopologyGetPositionInRegion);
  AUnit.Sub_0051A78C(' function TopologyGetDistValue(x, y: Float): Integer', @DScriptTopologyGetDistValue);
  AUnit.Sub_0051A78C(' function TopologyGetZonesPath(stind, endind: Integer): Boolean', @DScriptTopologyGetZonesPath);
  AUnit.Sub_0051A78C('procedure TopologyGetPathToZone(zone: Integer)', @DScriptTopologyGetPathToZone);
  AUnit.Sub_0051A78C(' function TopologyGetZonesWeightPath(stind, endind: Integer): Boolean', @DScriptTopologyGetZonesWeightPath);
  AUnit.Sub_0051A78C(' function TopologyGetWeightPathFromZone(zone: Integer; onlyNearest: Boolean): Integer', @DScriptTopologyGetWeightPathFromZone);
  AUnit.Sub_0051A78C(' function TopologyGetZonesGraphDist(stind, endind, maxdist: Integer): Integer', @DScriptTopologyGetZonesGraphDist);
  AUnit.Sub_0051A78C('procedure TopologyGetPathAroundCollision(xStart, yStart, xEnd, yEnd: Float)', @DScriptTopologyGetPathAroundCollision);
  AUnit.Sub_0051A78C('procedure TopologySaveToFile(const filename: String)', @DScriptTopologySaveToFile);
  AUnit.Sub_0051A78C('procedure TopologyLoadFromFile(const filename: String)', @DScriptTopologyLoadFromFile);
  AUnit.Sub_0051A78C('procedure WorldAddQuadTree(prior : Integer; testoption : String)', @DScriptWorldAddQuadTree);
  AUnit.Sub_0051A78C(' function GetCountEditManagerPickedObjects(): Integer', @DScriptGetCountEditManagerPickedObjects);
  AUnit.Sub_0051A78C(' function GetHandleEditManagerPickedObjects(const index: Integer): Integer', @DScriptGetHandleEditManagerPickedObjects);
  AUnit.Sub_0051A78C(' function GetCountGameManagerPickedObjects(): Integer', @DScriptGetCountGameManagerPickedObjects);
  AUnit.Sub_0051A78C(' function GetHandleGameManagerPickedObjects(const index: Integer): Integer', @DScriptGetHandleGameManagerPickedObjects);
  AUnit.Sub_0051A78C('procedure SetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)', @DScriptSetGameManagerSelectionSettings);
  AUnit.Sub_0051A78C('procedure GetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)', @DScriptGetGameManagerSelectionSettings);
  AUnit.Sub_0051A78C('procedure SetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean)', @DScriptSetGameManagerSelectionRebuildGUICommands);
  AUnit.Sub_0051A78C(' function GetGameManagerSelectionRebuildGUICommands(): Boolean', @DScriptGetGameManagerSelectionRebuildGUICommands);
  AUnit.Sub_0051A78C('procedure DoGameManagerSelectionRebuildGUI()', @DScriptDoGameManagerSelectionRebuildGUI);
  AUnit.Sub_0051A78C(' function TraceLineQuadTree(stx, stz, endx, endz: Float; prior, quadtree: Integer): Boolean', @DScriptTraceLineQuadTree);
  AUnit.Sub_0051A78C(' function TraceLineQuadTreeExt(stx, stz, endx, endz: Float; prior, quadtree: Integer; var resnearx, resnearz, resfarx, resfarz: Float): Boolean', @DScriptTraceLineQuadTreeExt);
  AUnit.Sub_0051A78C(' function GetPatternPlayerName: String', @DScriptGetPatternPlayerName);
  AUnit.Sub_0051A78C('procedure SetPatternPlayerName(name: String)', @DScriptSetPatternPlayerName);
  AUnit.Sub_0051A78C(' function GetFOWEnable: Boolean', @DScriptGetFOWEnable);
  AUnit.Sub_0051A78C('procedure SetFOWEnable(val: Boolean)', @DScriptSetFOWEnable);
  AUnit.Sub_0051A78C(' function GetFOWElevation: Float', @DScriptGetFOWElevation);
  AUnit.Sub_0051A78C('procedure SetFOWElevation(val: Float)', @DScriptSetFOWElevation);
  AUnit.Sub_0051A78C(' function GetFOWLerpFactor: Float', @DScriptGetFOWLerpFactor);
  AUnit.Sub_0051A78C('procedure SetFOWLerpFactor(val: Float)', @DScriptSetFOWLerpFactor);
  AUnit.Sub_0051A78C(' function GetFOWTextured: Boolean', @DScriptGetFOWTextured);
  AUnit.Sub_0051A78C('procedure SetFOWTextured(val: Boolean)', @DScriptSetFOWTextured);
  AUnit.Sub_0051A78C('procedure AddFOWPlayers(hnd: Integer)', @DScriptAddFOWPlayers);
  AUnit.Sub_0051A78C('procedure ClearFOWPlayers', @DScriptClearFOWPlayers);
  AUnit.Sub_0051A78C('procedure AddFOWObjects(hnd: Integer)', @DScriptAddFOWObjects);
  AUnit.Sub_0051A78C('procedure DelFOWObjects(hnd: Integer)', @DScriptDelFOWObjects);
  AUnit.Sub_0051A78C('procedure ClearFOWObjects', @DScriptClearFOWObjects);
  AUnit.Sub_0051A78C(' function GetFOWDovFunc: String', @DScriptGetFOWDovFunc);
  AUnit.Sub_0051A78C('procedure SetFOWDovFunc(val: String)', @DScriptSetFOWDovFunc);
  AUnit.Sub_0051A78C(' function GetFOWDefDov: Integer', @DScriptGetFOWDefDov);
  AUnit.Sub_0051A78C('procedure SetFOWDefDov(val: Integer)', @DScriptSetFOWDefDov);
  AUnit.Sub_0051A78C('procedure GetFOWColor(var r, g, b, a: Float)', @DScriptGetFOWColor);
  AUnit.Sub_0051A78C('procedure SetFOWColor(r, g, b, a: Float)', @DScriptSetFOWColor);
  AUnit.Sub_0051A78C(' function GetFOWLOSData(x, z: Float): Integer', @DScriptGetFOWLOSData);
  AUnit.Sub_0051A78C('procedure SetFOWFillMaxNum(val: Integer)', @DScriptSetFOWFillMaxNum);
  AUnit.Sub_0051A78C(' function GetFOWFillMaxNum: Integer', @DScriptGetFOWFillMaxNum);
  AUnit.Sub_0051A78C(' function GetFOWDateTime: Boolean', @DScriptGetFOWDateTime);
  AUnit.Sub_0051A78C('procedure SetFOWDateTime(val: Boolean)', @DScriptSetFOWDateTime);
  AUnit.Sub_0051A78C('procedure FOWBuildFull', @DScriptFOWBuildFull);
  AUnit.Sub_0051A78C('procedure GetFOWSmooth(var pcfsmooth: boolean; var pcffactor: float; var aasmooth: boolean; var aafactor: float)', @DScriptGetFOWSmooth);
  AUnit.Sub_0051A78C('procedure SetFOWSmooth(pcfsmooth: boolean; pcffactor: float; aasmooth: boolean; aafactor: float)', @DScriptSetFOWSmooth);
  AUnit.Sub_0051A78C(' function GetResourceExtDDSBuffEnable: Boolean', @DScriptGetResourceExtDDSBuffEnable);
  AUnit.Sub_0051A78C('procedure SetResourceExtDDSBuffEnable(const val: Boolean)', @DScriptSetResourceExtDDSBuffEnable);
  AUnit.Sub_0051A78C(' function GetResourceExtOSMFileEnable: Boolean', @DScriptGetResourceExtOSMFileEnable);
  AUnit.Sub_0051A78C('procedure SetResourceExtOSMFileEnable(const val: Boolean)', @DScriptSetResourceExtOSMFileEnable);
  AUnit.Sub_0051A78C(' function GetAppParamExist: Boolean', @DScriptGetAppParamExist);
  AUnit.Sub_0051A78C(' function GetAppParamCom(cmd: String; first: Integer): Integer', @DScriptGetAppParamCom);
  AUnit.Sub_0051A78C(' function GetAppParamVal(ind: Integer; offset: Integer): String', @DScriptGetAppParamVal);
  AUnit.Sub_0051A78C(' function GetAppParamDef(cmd, def: String): String', @DScriptGetAppParamDef);
  AUnit.Sub_0051A78C('procedure SetClipCursor(const val: boolean)', @DScriptSetClipCursor);
  AUnit.Sub_0051A78C(' function GetClipCursor: boolean', @DScriptGetClipCursor);
  AUnit.Sub_0051A78C('procedure OpenURL(const url: string)', @DScriptOpenURL);
  AUnit.Sub_0051A78C('procedure SetUseProgressPlayersThread(const val: boolean)', @DScriptSetUseProgressPlayersThread);
  AUnit.Sub_0051A78C(' function GetUseProgressPlayersThread: boolean', @DScriptGetUseProgressPlayersThread);
  AUnit.Sub_0051A78C('procedure SetUseProgressControlThread(const val: boolean)', @DScriptSetUseProgressControlThread);
  AUnit.Sub_0051A78C(' function GetUseProgressControlThread: boolean', @DScriptGetUseProgressControlThread);
  AUnit.Sub_0051A78C('procedure SetUseMultithreadedMode(const val: boolean)', @DScriptSetUseMultithreadedMode);
  AUnit.Sub_0051A78C(' function GetUseMultithreadedMode: boolean', @DScriptGetUseMultithreadedMode);
  AUnit.Sub_0051A78C(' function GetPerfTotal(index: integer): Float', @DScriptGetPerfTotal);
  AUnit.Sub_0051A78C(' function GetPerfRender(index: integer): Float', @DScriptGetPerfRender);
  AUnit.Sub_0051A78C(' function GetPerfProgress(index: integer): Float', @DScriptGetPerfProgress);
  AUnit.Sub_0051A78C(' function GetPerfLanSend(index: integer): Float', @DScriptGetPerfLanSend);
  AUnit.Sub_0051A78C(' function GetPerfLanRecv(index: integer): Float', @DScriptGetPerfLanRecv);
  AUnit.Sub_0051A78C('procedure ModLibraryGetParser(const parser: integer; full: boolean)', @DScriptModLibraryGetParser);
  AUnit.Sub_0051A78C(' function ModLibraryGetIniFile: string', @DScriptModLibraryGetIniFile);
  AUnit.Sub_0051A78C(' function ModLibraryGetRootDir: string', @DScriptModLibraryGetRootDir);
  AUnit.Sub_0051A78C(' function ModLibraryGetDatFile: string', @DScriptModLibraryGetDatFile);
  AUnit.Sub_0051A78C(' function ModLibraryGetCountOfFiles: integer', @DScriptModLibraryGetCountOfFiles);
  AUnit.Sub_0051A78C(' function ModLibraryGetFileExists(const f: string): boolean', @DScriptModLibraryGetFileExists);
  AUnit.Sub_0051A78C(' function ModLibraryGetCount: integer', @DScriptModLibraryGetCount);
  AUnit.Sub_0051A78C('procedure ModLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc, tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean)', @DScriptModLibraryGetData);
  AUnit.Sub_0051A78C(' function ModLibGetFileExist(libind: integer; const f: string): boolean', @DScriptModLibGetFileExist);
  AUnit.Sub_0051A78C('procedure DlcLibraryGetParser(const parser: integer; full: boolean)', @DScriptDlcLibraryGetParser);
  AUnit.Sub_0051A78C(' function DlcLibraryGetIniFile: string', @DScriptDlcLibraryGetIniFile);
  AUnit.Sub_0051A78C(' function DlcLibraryGetRootDir: string', @DScriptDlcLibraryGetRootDir);
  AUnit.Sub_0051A78C(' function DlcLibraryGetDatFile: string', @DScriptDlcLibraryGetDatFile);
  AUnit.Sub_0051A78C(' function DlcLibraryGetCountOfFiles: integer', @DScriptDlcLibraryGetCountOfFiles);
  AUnit.Sub_0051A78C(' function DlcLibraryGetFileExists(const f: string): boolean', @DScriptDlcLibraryGetFileExists);
  AUnit.Sub_0051A78C(' function DlcLibraryGetCount: integer', @DScriptDlcLibraryGetCount);
  AUnit.Sub_0051A78C('procedure DlcLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc, tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean)', @DScriptDlcLibraryGetData);
  AUnit.Sub_0051A78C(' function DlcLibGetFileExist(libind: integer; const f: string): boolean', @DScriptDlcLibGetFileExist);
  AUnit.Sub_0051A78C('procedure ReloadProjectNeeded()', @DScriptReloadProjectNeeded);
  Result := True;
end;

end.
