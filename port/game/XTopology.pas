unit XTopology;
{$I oc3.inc}

{ The game's path topology (native unit XTopology): the zone class TXTopZone (VMT 0x7D9DE8, size 0x64) and the
  topology TXTopology (VMT 0x7D9F8C, size 0x54). Ported from this repository's decomp/ recovery and the disassembly
  of decomp/game-g/cossacks.exe; method meanings follow the routine names of the Linux build of the game.

  Routines without a native name keep `Sub_<VA8>` names (they are what other units call); the comment of each
  gives the meaning. Streamed data (SaveToBinStream/LoadFromBinStream) keeps the original byte layout:
  every field is written with an explicit 4- or 1-byte size.

  Layout notes (from the disassembly):
  - TXTopTrackPoint.Z (+08) is never a float: it holds the raw zone/marker value (-1 or a zone index), so it is a
    LongInt here (same 4 bytes on disk).
  - TXTopZone +1C/+20 are integer group counters of the planner (first object, object count); +24 is the Single
    distance of the searches; +34 is the Single cost multiplier of the weighted search.
  - TXTopology +18/+1C are the topology/path collision priorities, +20/+24 the indices of the world's
    quad trees created for them. }

interface

uses
  Classes, Types, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, XCollisionMask;

type
  TXTopology = class;

  TXTopTrackPoint = record
    X, Y: Single;                             { 00 }
    Z: LongInt;                               { 08 raw marker (zone index or -1) }
    Enabled: Boolean;                         { 0C }
  end;
  TXTopTrackPoints = array of TXTopTrackPoint;

  TXNeighbour = record
    Target: LongInt;                          { 00 }
    Ready: Boolean;                           { 04 }
    X0, Y0, X1, Y1: LongInt;                  { 08 }
    Track: TXTopTrackPoints;                  { 18 }
  end;

  TXTopHop = record
    Target, Cost: LongInt;
  end;

  TXTopZone = class(TObject)
    FIndex: LongInt;                          { 04 }
    FCount: LongInt;                          { 08 }
    FSeedX, FSeedY: Single;                   { 0C }
    FCenterX, FCenterY: Single;               { 14 }
    FCostX, FCostY: LongInt;                  { 1C planner: object count / first object }
    F24: Single;                              { 24 search distance }
    F28: LongInt;                             { 28 search predecessor }
    F2C, F2D, F2E: Boolean;                   { 2C }
    FVisited: Boolean;                        { 2F }
    F30, F31: Boolean;                        { 30 }
    FRegular: Boolean;                        { 32 }
    F34: Single;                              { 34 cost multiplier }
    FMinX, FMaxX, FMinY, FMaxY: LongInt;      { 38 }
    FMasks: PByte;                            { 48 }
    FComponent: LongInt;                      { 4C }
    FTopology: TXTopology;                    { 50 }
    FNeighbours: array of TXNeighbour;        { 54 }
    FHops: array of TXTopHop;                 { 58 }
    FRoute: TXTopTrackPoints;                 { 5C }
    FAlternative: TXTopTrackPoints;           { 60 }
    constructor Create(ATopology: TXTopology);
    destructor Destroy; override;
    procedure Sub_007DA198(AZone, AX0, AY0, AX1, AY1: LongInt);          { AddNeighbour }
    function Sub_007DA334(ATarget: LongInt): LongInt;                     { GetLinkIndex }
    function Sub_007DA370(ATarget: LongInt): Boolean;                     { CheckTrace }
    procedure Sub_007DA3B4(var ALeft, ATop, ARight, ABottom: LongInt);    { ResetExtents }
    procedure Sub_007DA414(Stream: TStream);                              { SaveToBinStream }
    procedure Sub_007DA868(Stream: TStream);                              { LoadFromBinStream }
  end;

  TXTopologyCell = record
    ZoneIndex, PathIndex: LongInt;
  end;

  TXTopology = class(TObject)
    FWidth, FHeight: LongInt;                 { 04 }
    FZoneSize: LongInt;                       { 0C }
    FMaxRadius: LongInt;                      { 10 }
    FWorld: TObject;                          { 14 TXWorld }
    FOwner: LongInt;                          { 18 topology priority }
    FOtherValue: LongInt;                     { 1C path priority }
    FMode: LongInt;                           { 20 topology quad tree index }
    FOtherIndex: LongInt;                     { 24 path quad tree index }
    FMaskMode: LongInt;                       { 28 }
    FMaskCount: LongInt;                      { 2C buffer size }
    FHopRadius: LongInt;                      { 30 connection radius }
    FCurrentZone: LongInt;                    { 34 }
    FWorkA: TPersistentObjectList;            { 38 path game objects }
    FWorkB: TPersistentObjectList;            { 3C path groups }
    FQueue: TIntegerList;                     { 40 }
    FZoneMap: array of array of LongInt;      { 44 }
    FPathMap: array of array of LongInt;      { 48 }
    FZones: array of TXTopZone;               { 4C }
    FCells: array of array of TXTopologyCell; { 50 }
    constructor Create(AWorld: TObject; AWidth, AHeight: LongInt);
    destructor Destroy; override;
    function Sub_007DAFB8(X, Y: LongInt): LongInt;                       { GetTopZonesMap }
    procedure Sub_007DAFF8(X, Y, Value: LongInt);                        { SetTopZonesMap }
    function Sub_007DB03C(X, Y: LongInt): LongInt;                       { GetTopDistMap }
    procedure Sub_007DB07C(X, Y, Value: LongInt);                        { SetTopDistMap }
    function Sub_007DB0C0: TXCollisionInterface;                         { GetCollisionInterface }
    procedure Sub_007DB0D0(Value: LongInt);                              { SetTopologyPriority }
    procedure Sub_007DB0F8(Value: LongInt);                              { SetPathPriority }
    procedure Sub_007DB120(Value: LongInt);                              { SetBufferSize }
    procedure Sub_007DB17C(Value: LongInt);                              { SetConnectionRadius }
    function Sub_007DB18C(X, Y: LongInt): Boolean;                       { CheckIndicesRange }
    function Sub_007DB1C4(X, Y: LongInt): Boolean;                       { CheckCollision }
    function Sub_007DB1E4(X, Y: Single): Boolean;                        { CheckCollisionExt }
    procedure Sub_007DB364(AWidth, AHeight: LongInt);                    { SetSize }
    function Sub_007DB414(AMode: LongInt; X0, Y0, X1, Y1: Single): Boolean;  { TraceLine }
    function Sub_007DB468(AMode: LongInt; X0, Y0, X1, Y1: Single;
      var AX, AY, BX, BY: Single): Boolean;                              { TraceLine (clipped) }
    procedure Sub_007DB4DC(var Points: TXTopTrackPoints);                { MinimizeTrackPoints }
    procedure Sub_007DB5E4(var Points: TXTopTrackPoints; AMode: LongInt;
      Compact: Boolean);                                                 { SmoothTrackPoints }
    function Sub_007DB9C8(var Points: TXTopTrackPoints; AMode: LongInt): Boolean;  { AvoidIrregularCollision }
    function Sub_007DC5AC(X, Y: Single): TXTopZone;                      { AddTopZone }
    procedure Sub_007DC60C(AObject: TObject);                            { AddPathGameObject }
    procedure Sub_007DC630;                                              { ClearPathGameObjects }
    procedure Sub_007DC63C(AObject: TObject);                            { AddPathGroup }
    procedure Sub_007DC660;                                              { ClearPathGroups }
    procedure Sub_007DC66C(X0, Y0, X1, Y1: LongInt);                     { UpdateZonesExtents }
    procedure Sub_007DC710;                                              { CalculateRegions }
    function Sub_007DC8E0(AComponent, ARadius: LongInt; X, Y: Single;
      var AX, AY: Single): Boolean;                                      { GetPositionInRegion }
    function PortLeftover(AComponent: LongInt): LongInt;                 { PORT: see PositionLeftover }
    procedure ForgetMarks;                                               { PORT: PlanAlone }
    procedure Sub_007DCBC0;                                              { BuildTopology }
    procedure Sub_007DCDF0(X0, Y0, X1, Y1: LongInt);                     { BuildMainZones }
    procedure Sub_007DD27C(X0, Y0, X1, Y1: LongInt);                     { BuildAdditionalZones }
    procedure Sub_007DD574(X0, Y0, X1, Y1: Single);                      { ShiftZoneCenters }
    procedure Sub_007DDBF0(X0, Y0, X1, Y1: LongInt);                     { FindNeighbours }
    procedure Sub_007DDD78;                                              { FindAllNeighbours }
    procedure Sub_007DDE58(Full: Boolean);                               { BuildConnections }
    procedure Sub_007DE030(AMode: LongInt);                              { FindUncollidedPositions }
    procedure Sub_007DE2C0(X0, Y0, X1, Y1: LongInt);                     { UpdateTopology }
    procedure Sub_007DEBE4(FromZone, ToZone: LongInt; var Points: TXTopTrackPoints);  { GetZoneCenterWavePath }
    function Sub_007DFE14(var Points: TXTopTrackPoints; SX, SY, EX, EY: Single): Boolean;  { GetPathAroundCollision }
    procedure Sub_007E028C(X, Y, ZoneIndex: LongInt; var Points: TXTopTrackPoints);  { GetPathToZoneCenter }
    function Sub_007E04C4(Start: LongInt; FirstTarget: Boolean): LongInt;  { GetDeikstraPath }
    function Sub_007E0810(Start, Target: LongInt): Boolean;              { GetDeikstraPath (one target) }
    function Sub_007E0854(Start: LongInt; ExpandPortals: Boolean): Boolean;  { GetGraphWavePath }
    procedure Sub_007E0D7C;                                              { GetPath (defaults) }
    procedure Sub_007E0D8C(AMode, AContext: LongInt; AOption: TXCollisionTestPriorityOption);  { GetPath }
    function Sub_007E34DC(Start, Goal, Limit: LongInt): LongInt;         { GetGraphDistance }
    function Sub_007E3680(X0, Y0, X1, Y1: Single; Special: Boolean): Single;  { GetPathDistance }
    procedure Sub_007E38C4;                                              { FreePathData }
    procedure Sub_007E3920(const AFileName: AnsiString);                 { SaveToBinFile }
    procedure Sub_007E3970(Stream: TStream);                             { SaveToBinStream }
    procedure Sub_007E3C94(const AFileName: AnsiString);                 { LoadFromBinFile }
    procedure Sub_007E3CF4(Stream: TStream);                             { LoadFromBinStream }
  end;

{ PORT: 0x7DC8E0 (GetPositionInRegion) takes the distance of three of its four sides from a local that it never sets
  ([ebp-$18]); the calls before leave the value there. Its only caller is the script function that _unit_TryAttack
  uses, and in running games of the original the value depends on the attacker: a ship leaves -1, a land unit the
  address of the data of its target (a cannon: of itself). With -1 the first fitting cell of a ring wins, with an
  address (any number above the width of the map) the last one. The script function sets the value here from the
  region, which is that of the attacker: PortLeftover. }
var
  PositionLeftover: LongInt = MaxInt;

implementation

uses
  D7Compare, SysUtils, Math, OC3Random, OSWGeometry, XMath, OSWMisc, OSWScene, OSWApplicationFileIO, XWorld,
  XGameObject,
  XGroup, XPlayer, XTrackPoint, XProject, XMap, OC3SyncGuard;

{ PORT: PlanAlone (OC3SyncGuard). The way round an obstacle is numbered cell by cell by the first who asks for it, and the
  numbers stay: they decide on which side the next one passes. With PlanAlone they are taken back before the next
  question, so that the way depends on the unit and the map only, and is the same on every copy. }
var
  Marked: array of record X, Y: Word; Zone, Path, NewZone, NewPath: LongInt; end;
  MarkedCount: LongInt = 0;
  MarkLock: TRTLCriticalSection;

{ ---- helpers ------------------------------------------------------------------------------------------------- }

function World(T: TXTopology): TXWorld; inline;
begin
  Result := TXWorld(T.FWorld);
end;

{ Slot 0x8FC414 points to the project global (XProject G_008FA508): +$5C the map (byte +$14), +$60 the players. }
function GameSettingsDistribution: Byte;
begin
  Result := G_008FA508.FMap.Member0046;
end;

function GamePlayers: TXPlayers;
begin
  Result := G_008FA508.FPlayers;
end;

function ObjAt(L: TPersistentObjectList; I: LongInt): TXGameObject; inline;
begin
  Result := TXGameObject(L.Items[I]);
end;

function MoveOf(O: TXGameObject): TXTrackPoint; inline;
begin
  Result := TXTrackPoint(O.TrackPoint);
end;

{ ---- TXTopZone ----------------------------------------------------------------------------------------------- }

constructor TXTopZone.Create(ATopology: TXTopology);
begin
  inherited Create;
  FSeedX := 0; FSeedY := 0; FCount := 0; FCenterX := 0; FCenterY := 0; FCostX := 0; FCostY := 0; F24 := 0;
  F28 := -1;
  F2C := False; F2D := False; F2E := False; FVisited := False; F30 := False; F31 := False; FRegular := False;
  F34 := 0;
  FTopology := ATopology;
  FMinX := MaxInt; FMaxX := -MaxInt; FMinY := MaxInt; FMaxY := -MaxInt;
  if (FTopology <> nil) and (FTopology.FMaskCount > 0) then
  begin
    GetMem(FMasks, FTopology.FMaskCount);
    FillChar(FMasks^, FTopology.FMaskCount, 0);
  end
  else
    FMasks := nil;
  FComponent := -1;
  SetLength(FNeighbours, 0);
  SetLength(FHops, 0);
  SetLength(FRoute, 0);
  SetLength(FAlternative, 0);
end;

destructor TXTopZone.Destroy;
begin
  if FMasks <> nil then
    FreeMem(FMasks);
  SetLength(FAlternative, 0);
  SetLength(FRoute, 0);
  SetLength(FHops, 0);
  SetLength(FNeighbours, 0);
  inherited Destroy;
end;

procedure TXTopZone.Sub_007DA198(AZone, AX0, AY0, AX1, AY1: LongInt);
var
  AX, AY, BX, BY: Single;
  I, Cost, Found, NewIndex: LongInt;
begin
  Cost := -1;
  Found := -1;
  for I := 0 to High(FNeighbours) do
    if FNeighbours[I].Target = AZone then
    begin
      Found := I;
      Cost := FTopology.Sub_007DB03C(FNeighbours[I].X0, FNeighbours[I].Y0) +
        FTopology.Sub_007DB03C(FNeighbours[I].X1, FNeighbours[I].Y1);
      Break;
    end;
  if Found < 0 then
  begin
    NewIndex := High(FNeighbours) + 1;
    SetLength(FNeighbours, NewIndex + 1);
    AX := FCenterX; AY := FCenterY;
    BX := FTopology.FZones[AZone].FCenterX; BY := FTopology.FZones[AZone].FCenterY;
    FNeighbours[NewIndex].Target := AZone;
    FNeighbours[NewIndex].Ready := FTopology.Sub_007DB414(FTopology.FMode, AX, AY, BX, BY);
    FNeighbours[NewIndex].X0 := AX0;
    FNeighbours[NewIndex].Y0 := AY0;
    FNeighbours[NewIndex].X1 := AX1;
    FNeighbours[NewIndex].Y1 := AY1;
    SetLength(FNeighbours[NewIndex].Track, 0);
  end
  else if FTopology.Sub_007DB03C(AX0, AY0) + FTopology.Sub_007DB03C(AX1, AY1) < Cost then
  begin
    FNeighbours[Found].X0 := AX0;
    FNeighbours[Found].Y0 := AY0;
    FNeighbours[Found].X1 := AX1;
    FNeighbours[Found].Y1 := AY1;
  end;
end;

function TXTopZone.Sub_007DA334(ATarget: LongInt): LongInt;
var
  I: LongInt;
begin
  Result := -1;
  for I := 0 to High(FNeighbours) do
    if FNeighbours[I].Target = ATarget then
    begin
      Result := I;
      Break;
    end;
end;

function TXTopZone.Sub_007DA370(ATarget: LongInt): Boolean;
var
  I: LongInt;
begin
  Result := False;
  for I := 0 to High(FNeighbours) do
    if FNeighbours[I].Target = ATarget then
    begin
      Result := FNeighbours[I].Ready;
      Break;
    end;
end;

procedure TXTopZone.Sub_007DA3B4(var ALeft, ATop, ARight, ABottom: LongInt);
begin
  if FMinX < ALeft then ALeft := FMinX;
  if FMinY < ATop then ATop := FMinY;
  if FMaxX > ARight then ARight := FMaxX;
  if FMaxY > ABottom then ABottom := FMaxY;
  FMinX := MaxInt; FMaxX := -MaxInt; FMinY := MaxInt; FMaxY := -MaxInt;
end;

procedure WritePoints(Stream: TStream; const P: TXTopTrackPoints);
var
  I, N: LongInt;
begin
  N := High(P) + 1;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
  begin
    Stream.Write(P[I].X, 4);
    Stream.Write(P[I].Y, 4);
    Stream.Write(P[I].Z, 4);
    Stream.Write(P[I].Enabled, 1);
  end;
end;

procedure ReadPoints(Stream: TStream; var P: TXTopTrackPoints);
var
  I, N: LongInt;
begin
  Stream.Read(N, 4);
  SetLength(P, N);
  for I := 0 to N - 1 do
  begin
    Stream.Read(P[I].X, 4);
    Stream.Read(P[I].Y, 4);
    Stream.Read(P[I].Z, 4);
    Stream.Read(P[I].Enabled, 1);
  end;
end;

procedure TXTopZone.Sub_007DA414(Stream: TStream);
var
  I, N, Version: LongInt;
begin
  if Stream <> nil then
  begin
    Stream.Write(FIndex, 4);
    Stream.Write(FCount, 4);
    Stream.Write(FSeedX, 4);
    Stream.Write(FSeedY, 4);
    Stream.Write(FCenterX, 4);
    Stream.Write(FCenterY, 4);
    Stream.Write(FCostX, 4);
    Stream.Write(FCostY, 4);
    Stream.Write(FIndex, 4);           { the original writes FIndex a second time here }
    Stream.Write(F24, 4);
    Stream.Write(F28, 4);
    Stream.Write(F2C, 1);
    Stream.Write(F2D, 1);
    Stream.Write(F2E, 1);
    Stream.Write(FVisited, 1);
    Stream.Write(F30, 1);
    Stream.Write(F31, 1);
    Stream.Write(FRegular, 1);
    Stream.Write(F34, 4);
    N := High(FNeighbours) + 1;
    Stream.Write(N, 4);
    for I := 0 to N - 1 do
    begin
      Stream.Write(FNeighbours[I].Target, 4);
      Stream.Write(FNeighbours[I].Ready, 1);
      Stream.Write(FNeighbours[I].X0, 4);
      Stream.Write(FNeighbours[I].Y0, 4);
      Stream.Write(FNeighbours[I].X1, 4);
      Stream.Write(FNeighbours[I].Y1, 4);
      WritePoints(Stream, FNeighbours[I].Track);
    end;
    N := High(FHops) + 1;
    Stream.Write(N, 4);
    for I := 0 to N - 1 do
    begin
      Stream.Write(FHops[I].Target, 4);
      Stream.Write(FHops[I].Cost, 4);
    end;
    WritePoints(Stream, FRoute);
    WritePoints(Stream, FAlternative);
    Version := 1;
    Stream.Write(Version, 4);
    Stream.Write(FComponent, 4);
  end;
end;

procedure TXTopZone.Sub_007DA868(Stream: TStream);
var
  I, N, Version: LongInt;
begin
  if Stream <> nil then
  begin
    Stream.Read(FIndex, 4);
    Stream.Read(FCount, 4);
    Stream.Read(FSeedX, 4);
    Stream.Read(FSeedY, 4);
    Stream.Read(FCenterX, 4);
    Stream.Read(FCenterY, 4);
    Stream.Read(FCostX, 4);
    Stream.Read(FCostY, 4);
    Stream.Read(FIndex, 4);
    Stream.Read(F24, 4);
    Stream.Read(F28, 4);
    Stream.Read(F2C, 1);
    Stream.Read(F2D, 1);
    Stream.Read(F2E, 1);
    Stream.Read(FVisited, 1);
    Stream.Read(F30, 1);
    Stream.Read(F31, 1);
    Stream.Read(FRegular, 1);
    Stream.Read(F34, 4);
    if (FTopology <> nil) and (FTopology.FMaskCount > 0) then
    begin
      ReallocMem(FMasks, FTopology.FMaskCount);
      FillChar(FMasks^, FTopology.FMaskCount, 0);
    end
    else
      FMasks := nil;
    Stream.Read(N, 4);
    SetLength(FNeighbours, N);
    for I := 0 to N - 1 do
    begin
      Stream.Read(FNeighbours[I].Target, 4);
      Stream.Read(FNeighbours[I].Ready, 1);
      Stream.Read(FNeighbours[I].X0, 4);
      Stream.Read(FNeighbours[I].Y0, 4);
      Stream.Read(FNeighbours[I].X1, 4);
      Stream.Read(FNeighbours[I].Y1, 4);
      ReadPoints(Stream, FNeighbours[I].Track);
    end;
    Stream.Read(N, 4);
    SetLength(FHops, N);
    for I := 0 to N - 1 do
    begin
      Stream.Read(FHops[I].Target, 4);
      Stream.Read(FHops[I].Cost, 4);
    end;
    ReadPoints(Stream, FRoute);
    ReadPoints(Stream, FAlternative);
    Stream.Read(Version, 4);
    if Version >= 1 then
      Stream.Read(FComponent, 4);
  end;
end;

{ ---- TXTopology: construction, maps, settings ------------------------------------------------------------------ }

constructor TXTopology.Create(AWorld: TObject; AWidth, AHeight: LongInt);
var
  I, J: LongInt;
begin
  inherited Create;
  FZoneSize := 15;
  FMaxRadius := 15;
  FWorld := nil;
  FOwner := 90;
  FOtherValue := 70;
  FMaskMode := 7;
  FMaskCount := 0;
  FHopRadius := 0;
  FCurrentZone := -1;
  Sub_007DB364(AWidth, AHeight);
  for I := 0 to AWidth - 1 do
    for J := 0 to AHeight - 1 do
    begin
      FZoneMap[I][J] := -1;
      FPathMap[I][J] := -1;
      FCells[I][J].ZoneIndex := -1;
      FCells[I][J].PathIndex := -1;
    end;
  SetLength(FZones, 0);
  FWorkA := TPersistentObjectList.Create;
  FWorkB := TPersistentObjectList.Create;
  FQueue := TIntegerList.Create;
  FQueue.ClearReleasesMemory := False;
  if AWorld is TXWorld then
  begin
    FWorld := AWorld;
    World(Self).Sub_007D9C20(FOwner, ctpoGreater);
    World(Self).Sub_007D9C20(FOtherValue, ctpoGreater);
    FMode := 0;
    FOtherIndex := 1;
  end;
end;

destructor TXTopology.Destroy;
var
  I: LongInt;
begin
  FQueue.Free;
  FWorkB.Free;
  FWorkA.Free;
  SetLength(FZoneMap, 0, 0);
  SetLength(FPathMap, 0, 0);
  SetLength(FCells, 0, 0);
  for I := High(FZones) downto 0 do
    FZones[I].Destroy;
  SetLength(FZones, 0);
  inherited Destroy;
end;

function TXTopology.Sub_007DAFB8(X, Y: LongInt): LongInt;
begin
  if (X >= 0) and (X <= High(FZoneMap)) and (Y >= 0) and (Y <= High(FZoneMap[X])) then
    Result := FZoneMap[X, Y]
  else
    Result := -1;
end;

procedure TXTopology.Sub_007DAFF8(X, Y, Value: LongInt);
begin
  if (X >= 0) and (X <= High(FZoneMap)) and (Y >= 0) and (Y <= High(FZoneMap[X])) then
    FZoneMap[X, Y] := Value;
end;

function TXTopology.Sub_007DB03C(X, Y: LongInt): LongInt;
begin
  if (X >= 0) and (X <= High(FPathMap)) and (Y >= 0) and (Y <= High(FPathMap[X])) then
    Result := FPathMap[X, Y]
  else
    Result := -1;
end;

procedure TXTopology.Sub_007DB07C(X, Y, Value: LongInt);
begin
  if (X >= 0) and (X <= High(FPathMap)) and (Y >= 0) and (Y <= High(FPathMap[X])) then
    FPathMap[X, Y] := Value;
end;

function TXTopology.Sub_007DB0C0: TXCollisionInterface;
begin
  if FWorld <> nil then
    Result := World(Self).CollisionInterface
  else
    Result := nil;
end;

procedure TXTopology.Sub_007DB0D0(Value: LongInt);
var
  W: TXWorld;
begin
  W := World(Self);
  if W <> nil then
  begin
    FOwner := Value;
    W.QuadTrees[FMode].Priority := Value;
    W.Sub_007D9960(FMode);
  end;
end;

procedure TXTopology.Sub_007DB0F8(Value: LongInt);
var
  W: TXWorld;
begin
  W := World(Self);
  if W <> nil then
  begin
    FOtherValue := Value;
    W.QuadTrees[FOtherIndex].Priority := Value;
    W.Sub_007D9960(FOtherIndex);
  end;
end;

procedure TXTopology.Sub_007DB120(Value: LongInt);
var
  I: LongInt;
begin
  if Value <> FMaskCount then
  begin
    for I := 0 to High(FZones) do
    begin
      ReallocMem(FZones[I].FMasks, Value);
      if Value > FMaskCount then
        FillChar((FZones[I].FMasks + FMaskCount)^, Value - FMaskCount, 0);
    end;
    FMaskCount := Value;
  end;
end;

procedure TXTopology.Sub_007DB17C(Value: LongInt);
begin
  if Value <> FHopRadius then
  begin
    FHopRadius := Value;
    Sub_007DDE58(True);
  end;
end;

function TXTopology.Sub_007DB18C(X, Y: LongInt): Boolean;
begin
  Result := InRange(X, 0, FWidth - 1) and InRange(Y, 0, FHeight - 1);
end;

function TXTopology.Sub_007DB1C4(X, Y: LongInt): Boolean;
begin
  Result := not World(Self).CollisionInterface.Sub_0084A958(X, Y);
end;

function TXTopology.Sub_007DB1E4(X, Y: Single): Boolean;
var
  GX, GY: Single;
  IX, IY, I, J: LongInt;
  CI: TXCollisionInterface;
begin
  CI := World(Self).CollisionInterface;
  GX := 2 * X + World(Self).Width / 2;
  GY := 2 * Y + World(Self).Height / 2;
  IX := Floor(GX);
  IY := Floor(GY);
  if Abs(GX - IX) < 0.000001 then
  begin
    if Abs(GY - IY) < 0.000001 then
    begin
      { The original starts the 2x2 loop from the result register (bl) without setting it. Its only caller
        (0x7DBAFA in 0x7DB9C8) reaches the call with bl = 0 (the failed 0x7DB468 result), so the loop leaves at
        once and the answer is False without a cell test. The loop is kept for the record: all four tests query
        the same cell, as in the original. }
      Result := False;
      for I := 0 to 1 do
        for J := 0 to 1 do
        begin
          Result := Result and not CI.Sub_0084A958(IX, IY);
          if not Result then
            Exit;
        end;
    end
    else
      Result := not CI.Sub_0084A958(IY, IY) and not CI.Sub_0084A958(IX - 1, IY);
  end
  else if Abs(GY - IY) < 0.000001 then
    Result := not CI.Sub_0084A958(IY, IY) and not CI.Sub_0084A958(IX, IY - 1)
  else
    Result := not CI.Sub_0084A958(IX, IY);
end;

procedure TXTopology.Sub_007DB364(AWidth, AHeight: LongInt);
var
  I, J: LongInt;
begin
  FWidth := AWidth;
  FHeight := AHeight;
  SetLength(FZoneMap, AWidth, AHeight);
  SetLength(FPathMap, AWidth, AHeight);
  SetLength(FCells, AWidth, AHeight);
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
    begin
      FZoneMap[I, J] := -1;
      FPathMap[I, J] := -1;
      FCells[I, J].ZoneIndex := -1;
      FCells[I, J].PathIndex := -1;
    end;
end;

function TXTopology.Sub_007DB414(AMode: LongInt; X0, Y0, X1, Y1: Single): Boolean;
var
  A, B, NearPoint, FarPoint: TAffineVector;
begin
  A := Sub_004A2144(X0, 0, Y0);
  B := Sub_004A2144(X1, 0, Y1);
  Result := World(Self).CollisionInterface.Sub_0084C63C(AMode, A, B, False, NearPoint, FarPoint);
end;

function TXTopology.Sub_007DB468(AMode: LongInt; X0, Y0, X1, Y1: Single; var AX, AY, BX, BY: Single): Boolean;
var
  A, B, NearPoint, FarPoint: TAffineVector;
begin
  A := Sub_004A2144(X0, 0, Y0);
  B := Sub_004A2144(X1, 0, Y1);
  Result := World(Self).CollisionInterface.Sub_0084C63C(AMode, A, B, True, NearPoint, FarPoint);
  AX := NearPoint[0];
  AY := NearPoint[2];
  BX := FarPoint[0];
  BY := FarPoint[2];
end;

procedure TXTopology.Sub_007DB4DC(var Points: TXTopTrackPoints);
var
  N, I, J, Count: LongInt;
begin
  Count := High(Points) + 1;
  N := Count;
  if Count > 2 then
  begin
    for I := Count - 2 downto 1 do
      if SameOrNaN(Points[I - 1].X - Points[I].X, Points[I].X - Points[I + 1].X) and            { 7DB524 }
        SameOrNaN(Points[I - 1].Y - Points[I].Y, Points[I].Y - Points[I + 1].Y) then            { 7DB547 }
      begin
        for J := I to N - 2 do
          Points[J] := Points[J + 1];
        Dec(N);
      end;
    SetLength(Points, N);
  end;
end;

procedure TXTopology.Sub_007DB5E4(var Points: TXTopTrackPoints; AMode: LongInt; Compact: Boolean);
var
  Current, Best, Next, N, J: LongInt;

  { 0x7DB5A0 }
  function NextEnabled(Index: LongInt): LongInt;
  var
    K: LongInt;
  begin
    Result := -1;
    for K := Index + 1 to High(Points) do
      if Points[K].Enabled then
      begin
        Result := K;
        Exit;
      end;
  end;

begin
  if High(Points) > 1 then
  begin
    Current := NextEnabled(-1);
    while (Current >= 0) and (Current < High(Points) - 1) do
    begin
      N := High(Points) + 1;
      Best := Current;
      for Next := Current + 1 to N - 1 do
        if Points[Next].Enabled then
        begin
          if not Sub_007DB414(AMode, Points[Current].X, Points[Current].Y, Points[Next].X, Points[Next].Y) then
            Break;
          Best := Next;
        end;
      Next := Best;
      if Compact then
      begin
        if Next > Current + 1 then
        begin
          for J := Current + 1 to N - (Next - Current - 1) - 1 do
            Points[J] := Points[J + Next - Current - 1];
          SetLength(Points, N - (Next - Current - 1));
        end;
        Current := NextEnabled(Current);
      end
      else
      begin
        for J := Current + 1 to Next - 1 do
          Points[J].Enabled := False;
        if Next > Current then
          Current := Next
        else
          Current := NextEnabled(Current);
      end;
    end;
  end;
end;

function TXTopology.Sub_007DB9C8(var Points: TXTopTrackPoints; AMode: LongInt): Boolean;
var
  ScratchX, ScratchY: Single;
  N: LongInt;
  Current, K, J, Next, Total, IX, IY: LongInt;
  SX, SY, EX, EY, Step, BaseX, BaseY, OffsetX, OffsetY: Single;
  Temp: TXTopTrackPoints;
  GridA, GridB: TPoint;
  NearPoint, FarPoint, Candidate, Near2, Far2, Direction: TAffineVector;
  Visible: Boolean;
  W: TXWorld;

  function CellX(V: Single): LongInt;
  begin
    Result := Floor(2 * V + W.Width / 2);
  end;

  function CellY(V: Single): LongInt;
  begin
    Result := Floor(2 * V + W.Height / 2);
  end;

  { 0x7DB764 }
  function NextEnabled(Index: LongInt): LongInt;
  var
    K: LongInt;
  begin
    Result := -1;
    for K := Index + 1 to High(Points) do
      if Points[K].Enabled then
      begin
        Result := K;
        Exit;
      end;
  end;

  { 0x7DB7A8: skip blocked route points ahead of Point }
  procedure Advance(var APoints: TXTopTrackPoints; var Index: LongInt; var Point: TAffineVector);
  var
    Following, K, IX, IY, Original: LongInt;
    EX, EY, PX, PY: Single;
    BlockedHere: Boolean;
  begin
    Original := Index;
    IX := CellX(Point[0]);
    IY := CellY(Point[2]);
    BlockedHere := Sub_007DB1C4(IX, IY);
    while BlockedHere and (Index < High(APoints) - 1) do
    begin
      Following := NextEnabled(Index);
      if Following < 0 then
        Break;
      Index := Following;
      PX := APoints[Index].X;
      PY := APoints[Index].Y;
      Following := NextEnabled(Index);
      if Following < 0 then
        Break;
      EX := APoints[Following].X;
      EY := APoints[Following].Y;
      Sub_007DB468(AMode, PX, PY, EX, EY, ScratchX, ScratchY, Point[0], Point[2]);
      IX := CellX(Point[0]);
      IY := CellY(Point[2]);
      BlockedHere := Sub_007DB1C4(IX, IY);
    end;
    if not BlockedHere and (Index > Original) then
    begin
      N := High(APoints);
      for K := Original + 1 to N - (Index - Original) do
        APoints[K] := APoints[K + Index - Original];
      SetLength(APoints, N + 1 - (Index - Original));
      Index := Original;
    end;
  end;

begin
  W := World(Self);
  Result := True;
  Current := NextEnabled(-1);
  while (Current >= 0) and (Current < High(Points)) do
  begin
    SX := Points[Current].X;
    SY := Points[Current].Y;
    Next := NextEnabled(Current);
    if Next > High(Points) then
      Continue;
    EX := Points[Next].X;
    EY := Points[Next].Y;
    if ((SX < EX) or (SX > EX)) or ((SY < EY) or (SY > EY)) then  { 7DBA64, 7DBA6F }
      Visible := Sub_007DB468(AMode, SX, SY, EX, EY, NearPoint[0], NearPoint[2], FarPoint[0], FarPoint[2])
    else
      Visible := True;
    if not Visible then
    begin
      CellX(NearPoint[0]);              { the original computes and drops these two cells }
      CellY(NearPoint[2]);
      if Sub_007DB1E4(NearPoint[0], NearPoint[2]) then
      begin
        IX := CellX(FarPoint[0]);
        IY := CellY(FarPoint[2]);
        if Sub_007DB1C4(IX, IY) then
          Visible := True
        else
        begin
          SX := FarPoint[0];
          SY := FarPoint[2];
          Visible := Sub_007DB468(AMode, SX, SY, EX, EY, NearPoint[0], NearPoint[2], FarPoint[0], FarPoint[2]);
        end;
      end;
      if not Visible then
      begin
        Advance(Points, Current, FarPoint);
        Next := NextEnabled(Current);
        IX := CellX(FarPoint[0]);
        IY := CellY(FarPoint[2]);
        Visible := Sub_007DB1C4(IX, IY);
      end;
    end;
    if not Visible then
    begin
      repeat
        Direction := Sub_004A2504(FarPoint, NearPoint);
        Direction[1] := 0;
        if Sub_004A31FC(Direction) > 0 then
        begin
          Sub_004A328C(Direction);
          Step := Sub_004A6B7C(1, Sub_005103E0(FarPoint, Sub_004A2144(Points[Next].X, 0, Points[Next].Y)));
          Sub_004A35D4(Direction, Step);
          Candidate := Sub_004A2144(FarPoint[0] + Direction[0], 0, FarPoint[2] + Direction[2]);
          Visible := Sub_007DB468(AMode, FarPoint[0], FarPoint[2], Candidate[0], Candidate[2], Near2[0], Near2[2],
            Far2[0], Far2[2]);
          Step := Sub_005103E0(FarPoint, Near2);
          if SameOrNaN(Sub_005103E0(Candidate, Far2), 0) then  { 7DBD41 }
          begin
            IX := CellX(Candidate[0]);
            IY := CellY(Candidate[2]);
            if Sub_007DB1C4(IX, IY) then
            begin
              Candidate := Sub_004A2144(Points[Next].X, 0, Points[Next].Y);
              Sub_007DB468(AMode, FarPoint[0], FarPoint[2], Candidate[0], Candidate[2], Near2[0], Near2[2],
                Far2[0], Far2[2]);
              IX := CellX(Far2[0]);
              IY := CellY(Far2[2]);
              if not Sub_007DB1C4(IX, IY) then
                FarPoint := Far2
              else
              begin
                Advance(Points, Current, Far2);
                Next := NextEnabled(Current);
                IX := CellX(Far2[0]);
                IY := CellY(Far2[2]);
                if not Sub_007DB1C4(IX, IY) then
                  FarPoint := Far2;
              end;
            end;
            Break;
          end;
          if not Visible and (Step <= 1 / Sqrt(2)) then
            FarPoint := Far2;
        end
        else
          Visible := True;
      until Visible or NotTrue(Step <= 1 / Sqrt(2)) or SameOrNaN(Sub_005103E0(Candidate, Far2), 0);  { 7DBF7D, 7DBF96 }
      if not Sub_007DFE14(Temp, NearPoint[0], NearPoint[2], FarPoint[0], FarPoint[2]) then
        Result := False;
      if High(Temp) > 1 then
      begin
        GridA := W.Sub_007D9374(NearPoint);
        GridB := W.Sub_007D9374(Sub_004A2144(Points[Current].X, 0, Points[Current].Y));
        if (GridA.X = GridB.X) and (GridA.Y = GridB.Y) then
        begin
          Temp[0].X := Points[Current].X;
          Temp[0].Y := Points[Current].Y;
        end
        else
        begin
          if Points[Current].X > NearPoint[0] then OffsetX := 0.4999 else OffsetX := 0.0001;
          if Points[Current].Y > NearPoint[2] then OffsetY := 0.4999 else OffsetY := 0.0001;
          BaseX := Floor(2 * NearPoint[0]) / 2;
          BaseY := Floor(2 * NearPoint[2]) / 2;
          if Sub_0050DFF8(Candidate[0], Candidate[2], NearPoint[0], NearPoint[2], Points[Current].X,
            Points[Current].Y, BaseX, BaseY + OffsetY, BaseX + 0.5, BaseY + OffsetY) then
          begin
            Temp[0].X := Candidate[0];
            Temp[0].Y := Candidate[2];
          end
          else if Sub_0050DFF8(Candidate[0], Candidate[2], NearPoint[0], NearPoint[2], Points[Current].X,
            Points[Current].Y, BaseX + OffsetX, BaseY, BaseX + OffsetX, BaseY + 0.5) then
          begin
            Temp[0].X := Candidate[0];
            Temp[0].Y := Candidate[2];
          end;
        end;
        GridA := W.Sub_007D9374(FarPoint);
        GridB := W.Sub_007D9374(Sub_004A2144(Points[Next].X, 0, Points[Next].Y));
        if (GridA.X = GridB.X) and (GridA.Y = GridB.Y) then
        begin
          Temp[High(Temp)].X := Points[Next].X;
          Temp[High(Temp)].Y := Points[Next].Y;
        end
        else
        begin
          if Points[Next].X > FarPoint[0] then OffsetX := 0.4999 else OffsetX := 0.0001;
          if Points[Next].Y > FarPoint[2] then OffsetY := 0.4999 else OffsetY := 0.0001;
          BaseX := Floor(2 * FarPoint[0]) / 2;
          BaseY := Floor(2 * FarPoint[2]) / 2;
          if Sub_0050DFF8(Candidate[0], Candidate[2], FarPoint[0], FarPoint[2], Points[Next].X, Points[Next].Y,
            BaseX, BaseY + OffsetY, BaseX + 0.5, BaseY + OffsetY) then
          begin
            Temp[High(Temp)].X := Candidate[0];
            Temp[High(Temp)].Y := Candidate[2];
          end
          else if Sub_0050DFF8(Candidate[0], Candidate[2], FarPoint[0], FarPoint[2], Points[Next].X,
            Points[Next].Y, BaseX + OffsetX, BaseY, BaseX + OffsetX, BaseY + 0.5) then
          begin
            Temp[High(Temp)].X := Candidate[0];
            Temp[High(Temp)].Y := Candidate[2];
          end;
        end;
      end;
      if Next > Current + 1 then
      begin
        for K := Current + 1 to High(Points) - (Next - Current - 1) do
          Points[K] := Points[K + Next - Current - 1];
        SetLength(Points, High(Points) - (Next - Current - 1) + 1);
      end;
      Total := High(Points) + 1;
      J := High(Temp) + 1;
      Inc(Total, J);
      SetLength(Points, Total);
      for K := Total - 1 downto Current + J + 1 do
        Points[K] := Points[K - J];
      for K := Current + 1 to Current + J do
        Points[K] := Temp[K - Current - 1];
      if J > 0 then
        Inc(Current, J)
      else
        Current := NextEnabled(Current);
    end
    else
      Current := NextEnabled(Current);
  end;
  SetLength(Temp, 0);
end;

function TXTopology.Sub_007DC5AC(X, Y: Single): TXTopZone;
var
  N: LongInt;
  Z: TXTopZone;
begin
  N := High(FZones);
  SetLength(FZones, N + 2);
  Z := TXTopZone.Create(Self);
  FZones[N + 1] := Z;
  Z.FSeedX := X;
  Z.FSeedY := Y;
  Z.FIndex := N + 1;
  Result := Z;
end;

procedure TXTopology.Sub_007DC60C(AObject: TObject);
begin
  if not (AObject is TXGameObject) then
    Exit;
  FWorkA.Add(AObject);
end;

procedure TXTopology.Sub_007DC630;
begin
  FWorkA.Clear;
end;

procedure TXTopology.Sub_007DC63C(AObject: TObject);
begin
  if not (AObject is TXGroup) then
    Exit;
  FWorkB.Add(AObject);
end;

procedure TXTopology.Sub_007DC660;
begin
  FWorkB.Clear;
end;

procedure TXTopology.Sub_007DC66C(X0, Y0, X1, Y1: LongInt);
var
  X, Y, Z: LongInt;
begin
  for X := X0 to X1 do
    for Y := Y0 to Y1 do
      if Sub_007DAFB8(X, Y) >= 0 then
      begin
        Z := Sub_007DAFB8(X, Y);
        if X < FZones[Z].FMinX then FZones[Z].FMinX := X;
        if X > FZones[Z].FMaxX then FZones[Z].FMaxX := X;
        if Y < FZones[Z].FMinY then FZones[Z].FMinY := Y;
        if Y > FZones[Z].FMaxY then FZones[Z].FMaxY := Y;
      end;
end;

procedure TXTopology.Sub_007DC710;
var
  I, J, NextStart, GroupIndex, N, K, Z, Target, First, Last: LongInt;
begin
  N := High(FZones) + 1;
  for I := 0 to N - 1 do
  begin
    FZones[I].FComponent := -1;
    FZones[I].FVisited := False;
  end;
  FQueue.Capacity := N;
  GroupIndex := 0;
  for I := 0 to N - 1 do
    if (FZones[I].FCount > 0) and (FZones[I].FComponent < 0) then
    begin
      FZones[I].FComponent := GroupIndex;
      FZones[I].FVisited := True;
      FQueue.Clear;
      FQueue.Add(I);
      First := 0;
      Last := 0;
      while First <= Last do
      begin
        NextStart := FQueue.Count;
        for J := First to Last do
        begin
          Z := FQueue.Items[J];
          for K := High(FZones[Z].FNeighbours) downto 0 do
          begin
            Target := FZones[Z].FNeighbours[K].Target;
            if not FZones[Target].FVisited then
            begin
              FZones[Target].FComponent := GroupIndex;
              FZones[Target].FVisited := True;
              FQueue.Add(Target);
            end;
          end;
        end;
        First := NextStart;
        Last := FQueue.Count - 1;
      end;
      Inc(GroupIndex);
    end;
  FQueue.Clear;
  FQueue.Capacity := 0;
end;

function TXTopology.Sub_007DC8E0(AComponent, ARadius: LongInt; X, Y: Single; var AX, AY: Single): Boolean;
var
  BestX, BestY, OtherDistance, CX, CY, BestDistance, R, I, CurrentComponent: LongInt;
  Grid: TPoint;
  Point: TAffineVector;

  { 0x7DC87C }
  function SameComponent(X, Y: LongInt): Boolean;
  begin
    if Sub_0050FBA0(Sub_007DAFB8(X, Y), 0, High(FZones)) then
      Result := FZones[Sub_007DAFB8(X, Y)].FComponent = AComponent
    else
      Result := False;
  end;

begin
  OtherDistance := PositionLeftover;
  { the original clamps X and Y to the map here and drops both results (0x7DC929, 0x7DC963) }
  AX := X;
  AY := Y;
  Result := True;
  if AComponent >= 0 then
  begin
    Grid := World(Self).Sub_007D9374(Sub_004A2144(X, 0, Y));
    CX := Grid.X;
    CY := Grid.Y;
    if Sub_0050FBA0(Sub_007DAFB8(CX, CY), 0, High(FZones)) then
      CurrentComponent := FZones[Sub_007DAFB8(CX, CY)].FComponent
    else
      CurrentComponent := -1;
    if CurrentComponent <> AComponent then
    begin
      Result := False;
      if ARadius >= 0 then
        CurrentComponent := ARadius
      else
      begin
        ARadius := Sub_004A6D18(FWidth - CX, CX);
        CurrentComponent := Sub_004A6D18(ARadius, Sub_004A6D18(FHeight - CY, CY));
      end;
      BestX := -1;
      BestY := -1;
      BestDistance := MaxInt;
      for R := 0 to CurrentComponent do
        if (BestX < 0) or (BestY < 0) then
          for I := 0 to R * 2 do
          begin
            if SameComponent(CX - R, CY - R + I) and (Abs(R - I) < BestDistance) then
            begin
              BestX := CX - R; BestY := CY - R + I; BestDistance := OtherDistance;
            end;
            if SameComponent(CX + R, CY - R + I) and (Abs(R - I) < BestDistance) then
            begin
              BestX := CX + R; BestY := CY - R + I; BestDistance := OtherDistance;
            end;
            if SameComponent(CX - R + I, CY - R) and (Abs(R - I) < BestDistance) then
            begin
              BestX := CX - R + I; BestY := CY - R; BestDistance := Abs(R - I);
            end;
            if SameComponent(CX - R + I, CY + R) and (Abs(R - I) < BestDistance) then
            begin
              BestX := CX - R + I; BestY := CY + R; BestDistance := OtherDistance;
            end;
          end;
      if (BestX >= 0) and (BestY >= 0) then
      begin
        Point := World(Self).Sub_007D93CC(BestY, BestX);
        Result := True;
        AX := Point[0];
        AY := Point[2];
      end;
    end;
  end;
end;

{ PORT: -1 for a region of water (the attacker is a ship), else a number as large as an address. A region never has
  both, the borders of the water separate them. }
function TXTopology.PortLeftover(AComponent: LongInt): LongInt;
const
  cTagWater = 87;                                   { gc_collisiontag_water }
var
  I: LongInt;
  P: TPoint;
begin
  Result := MaxInt;
  for I := 0 to High(FZones) do
    if FZones[I].FComponent = AComponent then
    begin
      P := World(Self).Sub_007D9374(Sub_004A2144(FZones[I].FCenterX, 0, FZones[I].FCenterY));
      if (P.X >= 0) and (P.X < FWidth) and (P.Y >= 0) and (P.Y < FHeight) then
        if Sub_007DAFB8(P.X, P.Y) = I then          { the centre may lie outside of its own zone }
        begin
          if World(Self).FCells[P.Y][P.X].FTag = cTagWater then
            Result := -1;
          Exit;
        end;
    end;
end;

procedure TXTopology.Sub_007DCBC0;
var
  I, J: LongInt;
  Saved: LongInt;
  CI: TXCollisionInterface;
begin
  CI := World(Self).CollisionInterface;
  Saved := CI.FPriority;
  CI.FPriority := FOwner;
  SetLength(FZones, 0);
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
    begin
      Sub_007DAFF8(I, J, -1);
      Sub_007DB07C(I, J, -1);
      FCells[I][J].ZoneIndex := -1;
      FCells[I][J].PathIndex := -1;
    end;
  FCurrentZone := -1;
  Sub_007DCDF0(0, 0, FWidth - 1, FHeight - 1);
  Sub_007DD27C(0, 0, FWidth - 1, FHeight - 1);
  Sub_007DD574(-FWidth / 4, -FHeight / 4, FWidth / 4, FHeight / 4);
  Sub_007DDD78;
  Sub_007DDE58(True);
  for I := 0 to High(FZones) do
  begin
    FZones[I].FMinX := MaxInt; FZones[I].FMaxX := -MaxInt;
    FZones[I].FMinY := MaxInt; FZones[I].FMaxY := -MaxInt;
  end;
  Sub_007DC66C(0, 0, FWidth - 1, FHeight - 1);
  Sub_007DC710;
  CI.FPriority := Saved;
end;

procedure TXTopology.Sub_007DCDF0(X0, Y0, X1, Y1: LongInt);
var
  Distance, SelectedZone, SelectedPath, MaxI, MaxJ, GridX, GridY, I, J, HalfX, HalfY, CX, CY: LongInt;
  NewX, NewY: Single;
  Changed: Boolean;
  Z: TXTopZone;

  { 0x7DCD68 }
  procedure CheckIndices(X, Y: LongInt);
  begin
    if Sub_007DB18C(X, Y) and (Sub_007DAFB8(X, Y) >= 0) and (Sub_007DB03C(X, Y) = Distance) and
      (SelectedZone < 0) and (SelectedPath < 0) then
    begin
      SelectedZone := Sub_007DAFB8(X, Y);
      SelectedPath := Sub_007DB03C(X, Y) + 1;
    end;
  end;

begin
  HalfX := FZoneSize div 2;
  HalfY := FZoneSize div 2;
  MaxI := FWidth div FZoneSize;
  MaxJ := FHeight div FZoneSize;
  for I := 0 to High(FZones) do
  begin
    Z := FZones[I];
    if Z.FRegular then
    begin
      CX := Floor(2 * Z.FSeedX + FWidth / 2);
      CY := Floor(2 * Z.FSeedY + FHeight / 2);
      if (CX >= X0) and (CX <= X1) and (CY >= Y0) and (CY <= Y1) and not Sub_007DB1C4(CX, CY) and
        (Sub_007DAFB8(CX, CY) < 0) then
      begin
        Sub_007DAFF8(CX, CY, I);
        Sub_007DB07C(CX, CY, 0);
        Z.FCenterX := Z.FSeedX;
        Z.FCenterY := Z.FSeedY;
      end;
    end;
  end;
  for J := 0 to MaxJ do
    for I := 0 to MaxI do
    begin
      GridX := FZoneSize * I + HalfX;
      GridY := FZoneSize * J + HalfY;
      if (GridX >= X0) and (GridX <= X1) and (GridY >= Y0) and (GridY <= Y1) and not Sub_007DB1C4(GridX, GridY) and
        (Sub_007DAFB8(GridX, GridY) < 0) then
      begin
        NewX := (FZoneSize / 2 + FZoneSize * I - FWidth / 2) / 2;
        NewY := (FZoneSize / 2 + FZoneSize * J - FHeight / 2) / 2;
        Sub_007DC5AC(NewX, NewY).FRegular := True;
        SelectedZone := High(FZones);
        Sub_007DAFF8(GridX, GridY, SelectedZone);
        Sub_007DB07C(GridX, GridY, 0);
      end;
    end;
  Distance := 0;
  repeat
    Changed := False;
    for I := X0 to X1 do
      for J := Y0 to Y1 do
        if (Sub_007DAFB8(I, J) < 0) and not Sub_007DB1C4(I, J) then
        begin
          SelectedZone := -1;
          SelectedPath := -1;
          CheckIndices(I - 1, J);
          CheckIndices(I + 1, J);
          CheckIndices(I, J - 1);
          CheckIndices(I, J + 1);
          CheckIndices(I - 1, J - 1);
          CheckIndices(I - 1, J + 1);
          CheckIndices(I + 1, J - 1);
          CheckIndices(I + 1, J + 1);
          if SelectedZone >= 0 then
          begin
            Sub_007DAFF8(I, J, SelectedZone);
            Sub_007DB07C(I, J, SelectedPath);
            Changed := True;
          end;
        end;
    Inc(Distance);
  until not Changed or (Distance > FMaxRadius);
end;

procedure TXTopology.Sub_007DD27C(X0, Y0, X1, Y1: LongInt);
var
  SelectedZone, Distance, X, Reuse, Y, I, J: LongInt;
  Changed: Boolean;
  NewX, NewY: Single;

  { 0x7DD194 }
  procedure CheckIndices(X, Y: LongInt);
  begin
    if Sub_007DB18C(X, Y) and not Sub_007DB1C4(X, Y) and ((Sub_007DAFB8(X, Y) < 0) or
      ((Sub_007DAFB8(X, Y) <> SelectedZone) and (Sub_007DB03C(X, Y) > Distance + 1))) then
    begin
      Sub_007DAFF8(X, Y, SelectedZone);
      Sub_007DB07C(X, Y, Distance + 1);
      Changed := True;
    end;
  end;

  { 0x7DD22C }
  function GetNextFreeZone(After: LongInt): LongInt;
  var
    K: LongInt;
  begin
    Result := -1;
    for K := After + 1 to High(FZones) do
      if not FZones[K].FRegular and FZones[K].FVisited then
      begin
        Result := K;
        Break;
      end;
  end;

begin
  Reuse := GetNextFreeZone(-1);
  for X := X0 to X1 do
    for Y := Y0 to Y1 do
      if not Sub_007DB1C4(X, Y) and (Sub_007DAFB8(X, Y) < 0) then
      begin
        NewX := (X + 0.5 - FWidth / 2) / 2;
        NewY := (Y + 0.5 - FHeight / 2) / 2;
        if Sub_004A6B30(Reuse, 0, High(FZones)) then
        begin
          SelectedZone := Reuse;
          Reuse := GetNextFreeZone(Reuse);
        end
        else
        begin
          Sub_007DC5AC(NewX, NewY);
          SelectedZone := High(FZones);
        end;
        Sub_007DAFF8(X, Y, SelectedZone);
        Sub_007DB07C(X, Y, 0);
        for Distance := 0 to FMaxRadius - 1 do
        begin
          Changed := False;
          for I := -Distance to Distance do
            for J := -Distance to Distance do
              if Sub_007DB18C(X + I, Y + J) and (Sub_007DAFB8(X + I, Y + J) = SelectedZone) and
                (Sub_007DB03C(X + I, Y + J) = Distance) then
              begin
                CheckIndices(X + I + 1, Y + J);
                CheckIndices(X + I - 1, Y + J);
                CheckIndices(X + I, Y + J + 1);
                CheckIndices(X + I, Y + J - 1);
                CheckIndices(X + I + 1, Y + J + 1);
                CheckIndices(X + I + 1, Y + J - 1);
                CheckIndices(X + I - 1, Y + J + 1);
                CheckIndices(X + I - 1, Y + J - 1);
              end;
          if not Changed then
            Break;
        end;
      end;
end;

procedure TXTopology.Sub_007DD574(X0, Y0, X1, Y1: Single);
var
  I, Distance, CX, CY, MinX, MaxX, MinY, MaxY, J, K, Y: LongInt;
  Z: TXTopZone;
  Changed: Boolean;

  { 0x7DD50C }
  function CheckIndices(X, Y, ZoneIndex, PathIndex: LongInt): Boolean;
  begin
    if Sub_007DB18C(X, Y) and (Sub_007DAFB8(X, Y) = ZoneIndex) and (Sub_007DB03C(X, Y) < 0) then
    begin
      Sub_007DB07C(X, Y, PathIndex);
      Result := True;
    end
    else
      Result := False;
  end;

begin
  MinX := Sub_004A6E54(Floor(2 * X0 + FWidth / 2), 0, FWidth - 1);
  MaxX := Sub_004A6E54(Ceil(2 * X1 + FWidth / 2), 0, FWidth - 1);
  MinY := Sub_004A6E54(Floor(2 * Y0 + FHeight / 2), 0, FHeight - 1);
  MaxY := Sub_004A6E54(Ceil(2 * Y1 + FHeight / 2), 0, FHeight - 1);
  for I := 0 to High(FZones) do
    FZones[I].FVisited := False;
  for I := 0 to High(FZones) do
    with FZones[I] do
      if (FSeedX >= X0) and (FSeedX <= X1) and (FSeedY >= Y0) and (FSeedY <= Y1) then
      begin
        FCount := 0;
        FCenterX := 0;
        FCenterY := 0;
        FVisited := True;
      end;
  for I := MinX to MaxX do
    for J := MinY to MaxY do
    begin
      K := Sub_007DAFB8(I, J);
      if (K >= 0) and FZones[K].FVisited then
        with FZones[K] do
        begin
          FCenterX := I + FCenterX;
          FCenterY := J + FCenterY;
          Inc(FCount);
        end;
    end;
  for I := 0 to High(FZones) do
  begin
    Z := FZones[I];
    if Z.FVisited and (Z.FCount > 0) then
    begin
      Z.FCenterX := Z.FCenterX / Z.FCount;
      Z.FCenterY := Z.FCenterY / Z.FCount;
      Z.FCenterX := (Z.FCenterX - FWidth / 2) / 2;
      Z.FCenterY := (Z.FCenterY - FHeight / 2) / 2;
      if Abs(2 * Z.FCenterX - Floor(2 * Z.FCenterX)) < 0.000001 then
        Z.FCenterX := Z.FCenterX + 0.25;
      if Abs(2 * Z.FCenterY - Floor(2 * Z.FCenterY)) < 0.000001 then
        Z.FCenterY := Z.FCenterY + 0.25;
      CX := Floor(2 * Z.FCenterX + FWidth / 2);
      CY := Floor(2 * Z.FCenterY + FHeight / 2);
      if Sub_007DB1C4(CX, CY) then
      begin
        Z.FCenterX := Z.FSeedX;
        Z.FCenterY := Z.FSeedY;
      end;
    end;
  end;
  for I := MinX to MaxX do
    for J := MinY to MaxY do
    begin
      K := Sub_007DAFB8(I, J);
      if (K >= 0) and FZones[K].FVisited then
        Sub_007DB07C(I, J, -1);
    end;
  for I := 0 to High(FZones) do
  begin
    Z := FZones[I];
    if Z.FVisited and (Z.FCount > 0) then
    begin
      CX := Floor(2 * Z.FCenterX + FWidth / 2);
      CY := Floor(2 * Z.FCenterY + FHeight / 2);
      Sub_007DB07C(CX, CY, 0);
      Distance := 0;
      repeat
        Changed := False;
        for J := CX - Distance to CX + Distance do
          for Y := CY - Distance to CY + Distance do
            if Sub_007DB18C(J, Y) and (Sub_007DB03C(J, Y) = Distance) and (Sub_007DAFB8(J, Y) = I) then
            begin
              Changed := CheckIndices(J, Y - 1, I, Distance + 1) or Changed;
              Changed := CheckIndices(J, Y + 1, I, Distance + 1) or Changed;
              Changed := CheckIndices(J - 1, Y, I, Distance + 1) or Changed;
              Changed := CheckIndices(J + 1, Y, I, Distance + 1) or Changed;
              Changed := CheckIndices(J - 1, Y - 1, I, Distance + 1) or Changed;
              Changed := CheckIndices(J - 1, Y + 1, I, Distance + 1) or Changed;
              Changed := CheckIndices(J + 1, Y - 1, I, Distance + 1) or Changed;
              Changed := CheckIndices(J + 1, Y + 1, I, Distance + 1) or Changed;
            end;
        Inc(Distance);
      until not Changed;
    end;
  end;
end;

procedure TXTopology.Sub_007DDBF0(X0, Y0, X1, Y1: LongInt);
var
  I, J, K: LongInt;

  { 0x7DDB44 }
  procedure ProceedIndices(X, Y, NX, NY, ZoneIndex: LongInt);
  var
    Other: LongInt;
  begin
    if Sub_007DB18C(NX, NY) and (Sub_007DAFB8(NX, NY) >= 0) then
      if ZoneIndex <> Sub_007DAFB8(NX, NY) then
      begin
        Other := Sub_007DAFB8(NX, NY);
        FZones[ZoneIndex].Sub_007DA198(Other, X, Y, NX, NY);
        FZones[Other].Sub_007DA198(ZoneIndex, NX, NY, X, Y);
      end;
  end;

begin
  for I := X0 to X1 do
    for J := Y0 to Y1 do
      if Sub_007DAFB8(I, J) >= 0 then
      begin
        K := Sub_007DAFB8(I, J);
        ProceedIndices(I, J, I - 1, J, K);
        ProceedIndices(I, J, I + 1, J, K);
        ProceedIndices(I, J, I, J - 1, K);
        ProceedIndices(I, J, I, J + 1, K);
        ProceedIndices(I, J, I - 1, J - 1, K);
        ProceedIndices(I, J, I + 1, J - 1, K);
        ProceedIndices(I, J, I - 1, J + 1, K);
        ProceedIndices(I, J, I + 1, J + 1, K);
      end;
  for I := 0 to High(FZones) do
    for J := 0 to High(FZones[I].FNeighbours) do
      if not FZones[I].FNeighbours[J].Ready then
        Sub_007DEBE4(I, FZones[I].FNeighbours[J].Target, FZones[I].FNeighbours[J].Track);
end;

procedure TXTopology.Sub_007DDD78;
var
  I: LongInt;
begin
  for I := 0 to High(FZones) do
    SetLength(FZones[I].FNeighbours, 0);
  Sub_007DDBF0(0, 0, FWidth - 1, FHeight - 1);
end;

procedure TXTopology.Sub_007DDE58(Full: Boolean);
var
  Used, I, Distance, J, K, Current, OtherZone: LongInt;

  { 0x7DDDCC }
  procedure AddNeighbour(ZoneIndex, Other, ACost: LongInt);
  begin
    if High(FZones[ZoneIndex].FHops) < Used then
      SetLength(FZones[ZoneIndex].FHops, Used + 1);
    FZones[ZoneIndex].FHops[Used].Target := Other;
    FZones[ZoneIndex].FHops[Used].Cost := ACost;
    FZones[Other].FVisited := True;
    Inc(Used);
  end;

begin
  for I := High(FZones) downto 0 do
    FZones[I].FVisited := False;
  for J := High(FZones) downto 0 do
    if Full or (High(FZones[J].FHops) < 0) then
    begin
      Used := 0;
      SetLength(FZones[J].FHops, Sqr(FHopRadius * 2 + 1));
      AddNeighbour(J, J, 0);
      for Distance := 1 to FHopRadius do
        for I := Used - 1 downto 0 do
        begin
          Current := FZones[J].FHops[I].Target;
          for K := High(FZones[Current].FNeighbours) downto 0 do
          begin
            OtherZone := FZones[Current].FNeighbours[K].Target;
            if not FZones[OtherZone].FVisited then
              AddNeighbour(J, OtherZone, Distance);
          end;
        end;
      SetLength(FZones[J].FHops, Used);
      for I := High(FZones[J].FHops) downto 0 do
        FZones[FZones[J].FHops[I].Target].FVisited := False;
    end;
end;

procedure TXTopology.Sub_007DE030(AMode: LongInt);
var
  Obj: TXGameObject;
  Move: TXTrackPoint;
  I, Nearest, Cursor: LongInt;
  Distance, BestDistance, AX, AY, BX, BY: Single;
  Grid: TPoint;
  Found: Boolean;
  Point, Target: TAffineVector;
  W: TXWorld;
begin
  for I := 0 to FWorkA.Count - 1 do
  begin
    Obj := ObjAt(FWorkA, I);
    Move := MoveOf(Obj);
    if Move.F1C then
      Point := Move.F10
    else
      Point := Obj.Position.Sub_00890D28;
    if not IsNan(Sub_004A31FC(Point)) then
    begin
      W := World(Self);
      Grid := W.Sub_007D9374(Point);
      if not W.CollisionInterface.Sub_0084A7D8(Grid.X, Grid.Y) then
      begin
        Found := False;
        if W.CollisionInterface.Sub_0084A5A4(Point, Target, FMaskMode) then
          Found := True
        else
        begin
          BestDistance := MaxInt;
          Nearest := -1;
          for Cursor := 0 to High(FZones) do
          begin
            Distance := Sub_005103E0(Point, Sub_004A2144(FZones[Cursor].FCenterX, 0, FZones[Cursor].FCenterY));
            if Distance < BestDistance then
            begin
              BestDistance := Distance;
              Nearest := Cursor;
              Found := True;
            end;
          end;
          if Found then
          begin
            Sub_007DB468(AMode, Point[0], Point[2], FZones[Nearest].FCenterX, FZones[Nearest].FCenterY,
              AX, AY, BX, BY);
            Target := Sub_004A2144(BX, 0, BY);
          end;
        end;
        if Found then
        begin
          Move.Sub_007D23D8(Target);
          Move.Sub_007D23CC(True);
        end;
      end;
    end;
  end;
end;

procedure TXTopology.Sub_007DE2C0(X0, Y0, X1, Y1: LongInt);
var
  I, J, K, CellX, CellY, NX, NY, MinX, MinY, MaxX, MaxY, BoundMinX, BoundMinY, BoundMaxX, BoundMaxY,
  ScanMinX, ScanMaxX, ScanMinY, ScanMaxY, ZoneIndex: LongInt;
  Saved: LongInt;
  ZoneLabel, ChainDistance, Distance, Direction, FirstZone, LastZone, OriginalDistance: LongInt;
  WorldMinX, WorldMinY, WorldMaxX, WorldMaxY: Single;
  ClearHops: Boolean;
  Z: TXTopZone;
  W: TXWorld;

  { 0x7DE200 }
  function FindVal(X, Y, ZoneIndex, Distance: LongInt; var AX, AY: LongInt): Boolean;
  var
    MinX, MaxX, MinY, MaxY, I, J: LongInt;
  begin
    MinX := Sub_004A6D18(X - 1, 0);
    MaxX := Sub_004A6D10(X + 1, FWidth - 1);
    MinY := Sub_004A6D18(Y - 1, 0);
    MaxY := Sub_004A6D10(Y + 1, FHeight - 1);
    for I := MinX to MaxX do
      for J := MinY to MaxY do
        if ((I <> X) or (J <> Y)) and (FCells[I, J].ZoneIndex = ZoneIndex) and (FCells[I, J].PathIndex = Distance) then
        begin
          AX := I;
          AY := J;
          Result := True;
          Exit;
        end;
    Result := False;
  end;

begin
  X0 := Sub_004A6E54(X0, 0, FWidth - 1);
  Y0 := Sub_004A6E54(Y0, 0, FHeight - 1);
  X1 := Sub_004A6E54(X1, 0, FWidth - 1);
  Y1 := Sub_004A6E54(Y1, 0, FHeight - 1);
  if (X0 <= X1) and (Y0 <= Y1) then
  begin
    W := World(Self);
    Saved := W.CollisionInterface.FPriority;
    W.CollisionInterface.FPriority := FOwner;
    if W.QuadTreesChanged then
      W.Sub_007D9BF4;
    for I := 0 to High(FZones) do
    begin
      FZones[I].F31 := False;
      FZones[I].FVisited := FZones[I].FCount = 0;
    end;
    FirstZone := High(FZones) + 1;
    LastZone := -1;
    for I := X0 to X1 do
      for J := Y0 to Y1 do
      begin
        ZoneIndex := Sub_007DAFB8(I, J);
        if ZoneIndex >= 0 then
        begin
          FZones[ZoneIndex].F31 := True;
          FZones[ZoneIndex].FVisited := True;
          if ZoneIndex < FirstZone then FirstZone := ZoneIndex;
          if ZoneIndex > LastZone then LastZone := ZoneIndex;
        end;
      end;
    MinX := FWidth - 1; MaxX := 0; MinY := FHeight - 1; MaxY := 0;
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        ZoneIndex := Sub_007DAFB8(I, J);
        if (ZoneIndex > High(FZones)) or ((ZoneIndex >= 0) and FZones[ZoneIndex].F31) then
        begin
          Sub_007DAFF8(I, J, -1);
          Sub_007DB07C(I, J, -1);
          if I < MinX then MinX := I;
          if I > MaxX then MaxX := I;
          if J < MinY then MinY := J;
          if J > MaxY then MaxY := J;
        end;
      end;
    WorldMinX := (MinX - FWidth / 2) / 2;
    WorldMaxX := (MaxX - FWidth / 2) / 2;
    WorldMinY := (MinY - FHeight / 2) / 2;
    WorldMaxY := (MaxY - FHeight / 2) / 2;
    BoundMinX := FWidth - 1; BoundMaxX := 0; BoundMinY := FHeight - 1; BoundMaxY := 0;
    for I := FirstZone to LastZone do
    begin
      Z := FZones[I];
      if Z.F31 then
      begin
        Z.Sub_007DA3B4(BoundMinX, BoundMinY, BoundMaxX, BoundMaxY);
        for J := High(FZones[I].FNeighbours) downto 0 do
          FZones[Z.FNeighbours[J].Target].Sub_007DA3B4(BoundMinX, BoundMinY, BoundMaxX, BoundMaxY);
      end;
    end;
    Sub_007DCDF0(MinX, MinY, MaxX, MaxY);
    Sub_007DD27C(MinX, MinY, MaxX, MaxY);
    Sub_007DD574(WorldMinX, WorldMinY, WorldMaxX, WorldMaxY);
    for I := 0 to High(FZones) do
      with FZones[I] do
      begin
        F2C := False;
        ClearHops := False;
        if F31 then
        begin
          F2C := True;
          ClearHops := True;
        end
        else
        begin
          for J := 0 to High(FNeighbours) do
            if Self.FZones[FNeighbours[J].Target].F31 then
            begin
              F2C := True;
              Break;
            end;
          for J := 0 to High(FHops) do
            if Self.FZones[FHops[J].Target].F31 then
            begin
              ClearHops := True;
              Break;
            end;
        end;
        if F2C then SetLength(FNeighbours, 0);
        if ClearHops then SetLength(FHops, 0);
      end;
    for I := 0 to High(FZones) do
      with FZones[I] do
        for J := High(FNeighbours) downto 0 do
          if Self.FZones[FNeighbours[J].Target].F2C then
          begin
            FCount := High(FNeighbours) + 1;
            for K := J to FCount - 2 do
              FNeighbours[K] := FNeighbours[K + 1];
            SetLength(FNeighbours, FCount - 1);
          end;
    MinX := FWidth - 1; MaxX := 0; MinY := FHeight - 1; MaxY := 0;
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        ZoneIndex := Sub_007DAFB8(I, J);
        if (ZoneIndex >= 0) and FZones[ZoneIndex].F2C then
        begin
          if I < MinX then MinX := I;
          if I > MaxX then MaxX := I;
          if J < MinY then MinY := J;
          if J > MaxY then MaxY := J;
        end;
      end;
    Sub_007DDBF0(MinX, MinY, MaxX, MaxY);
    Sub_007DDE58(False);
    W.CollisionInterface.FPriority := FOtherValue;
    ScanMinX := Sub_004A6D18(X0 - 1, 0);
    ScanMaxX := Sub_004A6D10(X1 + 1, FWidth - 1);
    ScanMinY := Sub_004A6D18(Y0 - 1, 0);
    ScanMaxY := Sub_004A6D10(Y1 + 1, FHeight - 1);
    for I := ScanMinX to ScanMaxX do
      for J := ScanMinY to ScanMaxY do
        if FCells[I, J].PathIndex >= 0 then
        begin
          ZoneLabel := FCells[I, J].ZoneIndex;
          ChainDistance := FCells[I, J].PathIndex;
          FCells[I, J].ZoneIndex := -1;
          FCells[I, J].PathIndex := -1;
          CellX := I;
          CellY := J;
          OriginalDistance := ChainDistance;
          Distance := ChainDistance + 1;
          Direction := 1;
          while Distance <> ChainDistance do
          begin
            NX := -1;
            NY := -1;
            if not FindVal(CellX, CellY, ZoneLabel, Distance, NX, NY) then
            begin
              if ChainDistance = 0 then
                Break;
              if FindVal(CellX, CellY, ZoneLabel, 0, NX, NY) then
                Distance := 0
              else
              begin
                if (OriginalDistance <= 0) or not FindVal(I, J, ZoneLabel, OriginalDistance - 1, NX, NY) then
                  Break;
                Distance := OriginalDistance - 1;
                Direction := -Direction;
              end;
            end;
            if (NX >= 0) and (NY >= 0) then
            begin
              FCells[NX, NY].ZoneIndex := -1;
              FCells[NX, NY].PathIndex := -1;
              CellX := NX;
              CellY := NY;
              Distance := Distance + Direction;
            end;
          end;
        end;
    Sub_007DC66C(BoundMinX, BoundMinY, BoundMaxX, BoundMaxY);
    Sub_007DC710;
    W.CollisionInterface.FPriority := Saved;
  end;
end;

procedure TXTopology.Sub_007DEBE4(FromZone, ToZone: LongInt; var Points: TXTopTrackPoints);
var
  X, Y, AX, AY, BX, BY, DistanceA, DistanceB, I, Neighbour, K: LongInt;
  Found: Boolean;

  { 0x7DEB84 }
  function Step(NX, NY, Distance, ZoneIndex: LongInt): Boolean;
  begin
    if Sub_007DB18C(NX, NY) and (Sub_007DB03C(NX, NY) = Distance) and (Sub_007DAFB8(NX, NY) = ZoneIndex) then
    begin
      X := NX;
      Y := NY;
      Result := True;
    end
    else
      Result := False;
  end;

  procedure Walk(Zone: LongInt);
  begin
    Found := Found or Step(X - 1, Y, I - 1, Zone);
    Found := Found or Step(X + 1, Y, I - 1, Zone);
    Found := Found or Step(X, Y - 1, I - 1, Zone);
    Found := Found or Step(X, Y + 1, I - 1, Zone);
    Found := Found or Step(X - 1, Y - 1, I - 1, Zone);
    Found := Found or Step(X - 1, Y + 1, I - 1, Zone);
    Found := Found or Step(X + 1, Y - 1, I - 1, Zone);
    Found := Found or Step(X + 1, Y + 1, I - 1, Zone);
  end;

begin
  Neighbour := FZones[FromZone].Sub_007DA334(ToZone);
  if Neighbour >= 0 then
  begin
    if High(FZones[FromZone].FNeighbours[Neighbour].Track) + 1 > 0 then
    begin
      SetLength(Points, High(FZones[FromZone].FNeighbours[Neighbour].Track) + 1);
      for I := 0 to High(FZones[FromZone].FNeighbours[Neighbour].Track) do
        Points[I] := FZones[FromZone].FNeighbours[Neighbour].Track[I];
    end
    else
    begin
      AX := FZones[FromZone].FNeighbours[Neighbour].X0;
      AY := FZones[FromZone].FNeighbours[Neighbour].Y0;
      BX := FZones[FromZone].FNeighbours[Neighbour].X1;
      BY := FZones[FromZone].FNeighbours[Neighbour].Y1;
      DistanceA := Sub_007DB03C(AX, AY);
      DistanceB := Sub_007DB03C(BX, BY);
      Neighbour := DistanceA + DistanceB + 1;
      Inc(Neighbour);
      SetLength(Points, Neighbour);
      X := AX;
      Y := AY;
      for I := DistanceA downto 0 do
      begin
        Points[I].X := ((X - FWidth / 2) + 0.5) / 2;
        Points[I].Y := ((Y - FHeight / 2) + 0.5) / 2;
        Points[I].Z := -1;
        Points[I].Enabled := True;
        if I > 0 then
        begin
          Found := False;
          Walk(FromZone);
        end;
      end;
      X := BX;
      Y := BY;
      for I := DistanceB downto 0 do
      begin
        K := DistanceA + DistanceB + 1 - I;
        Points[K].X := ((X - FWidth / 2) + 0.5) / 2;
        Points[K].Y := ((Y - FHeight / 2) + 0.5) / 2;
        Points[K].Z := -1;
        Points[K].Enabled := True;
        if I > 0 then
        begin
          Found := False;
          Walk(ToZone);
        end;
      end;
    end;
  end
  else
    SetLength(Points, 0);
end;

{ PORT: takes the numbers of the last question back, where nobody has changed them since }
procedure TXTopology.ForgetMarks;
var
  I: LongInt;
begin
  for I := MarkedCount - 1 downto 0 do
    if (Marked[I].X < FWidth) and (Marked[I].Y < FHeight) then
      with FCells[Marked[I].X, Marked[I].Y] do
        if (ZoneIndex = Marked[I].NewZone) and (PathIndex = Marked[I].NewPath) then
        begin
          ZoneIndex := Marked[I].Zone;
          PathIndex := Marked[I].Path;
        end;
  MarkedCount := 0;
end;

function TXTopology.Sub_007DFE14(var Points: TXTopTrackPoints; SX, SY, EX, EY: Single): Boolean;
var
  N: LongInt;
  StartV, TempV, EndV: TAffineVector;
  EndX, EndY, EndDistance, StartX, StartY, StartDistance, CX, CY, NX, NY: LongInt;
  NeighbourX, NeighbourY, OutX, OutY, LabelValue, I, J, A, B, Direction, Steps: LongInt;
  W: TXWorld;
  CI: TXCollisionInterface;

  { 0x7DF0F4 }
  procedure AppendPoint(X, Y: Single);
  begin
    N := High(Points) + 1;
    SetLength(Points, N + 1);
    Points[N].X := X;
    Points[N].Y := Y;
    Points[N].Z := -1;
    Points[N].Enabled := True;
  end;

  { 0x7DF160 }
  function HasExit(X, Y, AX, AY: LongInt): Boolean;
  var
    DX, DY, L, R, T, B, I, J: LongInt;
  begin
    DX := Abs(X - AX);
    DY := Abs(Y - AY);
    Result := False;
    if (DX <= 1) and (DY <= 1) and (DX + DY > 0) then
    begin
      if AX > 0 then L := -1 else L := 0;
      if AX < FWidth - 1 then R := 1 else R := 0;
      if AY > 0 then T := -1 else T := 0;
      if AY < FHeight - 1 then B := 1 else B := 0;
      for I := L to R do
        for J := T to B do
          if ((I <> 0) or (J <> 0)) and (Abs(AX + I - X) <= 1) and (Abs(AY + J - Y) <= 1) then
            if not CI.Sub_0084A7D8(AX + I, AY + J) then
            begin
              Result := True;
              Exit;
            end;
    end;
  end;

  { 0x7DF278 }
  function CachedPoint(var X, Y, LabelValue: LongInt): LongInt;
  var
    MinX, MaxX, MinY, MaxY, I, J: LongInt;
  begin
    if LabelValue < 0 then
    begin
      Result := FCells[X, Y].PathIndex;
      LabelValue := FCells[X, Y].ZoneIndex;
    end
    else if FCells[X, Y].ZoneIndex = LabelValue then
      Result := FCells[X, Y].PathIndex
    else
      Result := -1;
    if Result < 0 then
    begin
      MinX := Sub_004A6D18(X - 1, 0);
      MaxX := Sub_004A6D10(X + 1, FWidth - 1);
      MinY := Sub_004A6D18(Y - 1, 0);
      MaxY := Sub_004A6D10(Y + 1, FHeight - 1);
      for I := MinX to MaxX do
        for J := MinY to MaxY do
          if ((I <> X) or (J <> Y)) and (FCells[I, J].PathIndex >= 0) and
            ((LabelValue < 0) or (FCells[I, J].ZoneIndex = LabelValue)) then
          begin
            Result := FCells[I, J].PathIndex;
            LabelValue := FCells[I, J].ZoneIndex;
            X := I;
            Y := J;
            Exit;
          end;
    end;
  end;

  { 0x7DF3FC }
  function WalkSegment(Direction, LabelValue: LongInt): LongInt;
  var
    MinX, MaxX, MinY, MaxY, I, J, DX, DY: LongInt;
    MarkX, MarkY, MarkDX, MarkDY, NextMark: LongInt;    { PORT: see the end of the loop }
  begin
    Result := 0;
    MarkX := -1;
    MarkY := -1;
    MarkDX := 0;
    MarkDY := 0;
    NextMark := 1;
    SetLength(Points, 0);
    AppendPoint(StartV[0], StartV[2]);
    if LabelValue >= 0 then
    begin
      EndDistance := FCells[EndX, EndY].PathIndex;
      StartDistance := FCells[StartX, StartY].PathIndex;
      CX := StartX;
      CY := StartY;
      DX := 0;
      DY := 0;
      while (Abs(CX - EndX) > 0) or (Abs(CY - EndY) > 0) do
      begin
        NX := -1;
        NY := -1;
        if StartDistance + Direction >= 0 then
        begin
          if Sub_0050FBA0(CX + DX, 0, FWidth - 1) and Sub_0050FBA0(CY + DY, 0, FHeight - 1) and
            (FCells[CX + DX, CY + DY].ZoneIndex = LabelValue) and
            (FCells[CX + DX, CY + DY].PathIndex = StartDistance + Direction) then
          begin
            NX := CX + DX;
            NY := CY + DY;
          end;
          if NX < 0 then
          begin
            MinX := Sub_004A6D18(CX - 1, 0);
            MaxX := Sub_004A6D10(CX + 1, FWidth - 1);
            MinY := Sub_004A6D18(CY - 1, 0);
            MaxY := Sub_004A6D10(CY + 1, FHeight - 1);
            for I := MinX to MaxX do
              for J := MinY to MaxY do
                if (FCells[I, J].ZoneIndex = LabelValue) and (FCells[I, J].PathIndex = StartDistance + Direction) then
                begin
                  NX := I;
                  NY := J;
                end;
          end;
        end;
        if NX < 0 then
        begin
          MinX := Sub_004A6D18(CX - 1, 0);
          MaxX := Sub_004A6D10(CX + 1, FWidth - 1);
          MinY := Sub_004A6D18(CY - 1, 0);
          MaxY := Sub_004A6D10(CY + 1, FHeight - 1);
          for I := MinX to MaxX do
            for J := MinY to MaxY do
              if ((I <> CX) or (J <> CY)) and (FCells[I, J].ZoneIndex = LabelValue) and
                (((StartDistance + Direction <= 0) and (FCells[I, J].PathIndex >= FCells[StartX, StartY].PathIndex)) or
                ((Direction > 0) and (StartDistance + Direction > 0) and (FCells[I, J].PathIndex = 0))) then
              begin
                { PORT: ShortDetour. From the number 0 backwards the way goes on at the last number of the ring. The
                  original takes any neighbour whose number is not below that of the start, often 1: that leads straight
                  back, the side counts as closed, and the unit walks round the long side }
                if SyncGuardOn[sgShortDetour] and (NX >= 0) and (StartDistance + Direction <= 0) and
                  (FCells[I, J].PathIndex < FCells[NX, NY].PathIndex) then
                begin
                  Inc(SyncGuardCount[sgShortDetour].Acted);
                  Continue;
                end;
                NX := I;
                NY := J;
              end;
        end;
        if (NX >= 0) and (NY >= 0) then
        begin
          if (NX - CX <> DX) or (NY - CY <> DY) then
          begin
            TempV := W.Sub_007D93CC(CY, CX);
            AppendPoint(TempV[0], TempV[2]);
            DX := NX - CX;
            DY := NY - CY;
          end;
          CX := NX;
          CY := NY;
          StartDistance := FCells[NX, NY].PathIndex;
          if (CX = StartX) and (CY = StartY) then
          begin
            Result := 0;
            SetLength(Points, 1);
            Break;
          end;
          Inc(Result);
          { PORT: the marks can lead into a ring without the start and the end; the original walks there for ever and
            adds points until the memory is full. The next step depends on the cell and the last direction only and
            the marks do not change here, so a state that comes again proves the ring. A walk that ends never has
            one. The compared state moves on after 1, 2, 4, 8, .. steps. A ring counts as no way. }
          if (CX = MarkX) and (CY = MarkY) and (DX = MarkDX) and (DY = MarkDY) then
          begin
            Result := 0;
            SetLength(Points, 1);
            Break;
          end;
          if Result = NextMark then
          begin
            MarkX := CX;
            MarkY := CY;
            MarkDX := DX;
            MarkDY := DY;
            NextMark := NextMark * 2;
          end;
        end
        else
        begin
          Result := 0;
          SetLength(Points, 1);
          Break;
        end;
      end;
      if Result > 0 then
      begin
        if ((EndX - CX <> DX) or (EndY - CY <> DY)) and ((EndX - CX <> 0) or (EndY - CY <> 0)) then
        begin
          TempV := W.Sub_007D93CC(CY, CX);
          AppendPoint(TempV[0], TempV[2]);
        end;
        TempV := W.Sub_007D93CC(EndY, EndX);
        AppendPoint(TempV[0], TempV[2]);
      end;
    end;
    AppendPoint(EndV[0], EndV[2]);
  end;

  { 0x7DF9D0 }
  function Trace(X, Y, LabelValue: LongInt; var AX, AY: LongInt): Boolean;
  var
    Best, Distance, CX, CY, PrevX, PrevY, NX, NY, MinX, MaxX, MinY, MaxY, I, J, StepCount: LongInt;
    Found: Boolean;
  begin
    if Sub_0050FBA0(X, 0, FWidth - 1) and Sub_0050FBA0(Y, 0, FHeight - 1) then
    begin
      CX := X;
      CY := Y;
      PrevX := -1;
      PrevY := -1;
      AX := -1;
      AY := -1;
      Distance := 0;
      Result := True;
      while FCells[CX, CY].PathIndex < 0 do
      begin
        if SyncGuardOn[sgPlanAlone] then                   { PORT }
        begin
          if MarkedCount >= Length(Marked) then SetLength(Marked, MarkedCount * 2 + 1024);
          Marked[MarkedCount].X := CX;
          Marked[MarkedCount].Y := CY;
          Marked[MarkedCount].Zone := FCells[CX, CY].ZoneIndex;
          Marked[MarkedCount].Path := FCells[CX, CY].PathIndex;
          Marked[MarkedCount].NewZone := LabelValue;
          Marked[MarkedCount].NewPath := Distance;
          Inc(MarkedCount);
        end;
        FCells[CX, CY].PathIndex := Distance;
        FCells[CX, CY].ZoneIndex := LabelValue;
        Inc(Distance);
        Found := False;
        NX := -1;
        NY := -1;
        Best := 0;
        MinX := Sub_004A6D18(CX - 1, 0);
        MaxX := Sub_004A6D10(CX + 1, FWidth - 1);
        MinY := Sub_004A6D18(CY - 1, 0);
        MaxY := Sub_004A6D10(CY + 1, FHeight - 1);
        for I := MinX to MaxX do
          for J := MinY to MaxY do
            if ((I <> CX) or (J <> CY)) and (Abs(I - PrevX) + Abs(J - PrevY) > 1) then
              if CI.Sub_0084A7D8(I, J) and (Abs(I - CX) + Abs(J - CY) > Best) and HasExit(CX, CY, I, J) then
              begin
                NX := I;
                NY := J;
                Best := Abs(I - CX) + Abs(J - CY);
                Found := True;
              end;
        if not Found or (FCells[NX, NY].PathIndex > 0) or
          ((FCells[NX, NY].ZoneIndex >= 0) and (FCells[NX, NY].ZoneIndex <> LabelValue)) then
        begin
          if not Sub_0050FBA0(X, 1, FWidth - 2) or not Sub_0050FBA0(Y, 1, FHeight - 2) then
            if not Sub_0050FBA0(NX, 1, FWidth - 2) or not Sub_0050FBA0(NY, 1, FHeight - 2) then
              Exit;
          Result := False;
          AX := CX;
          AY := CY;
          StepCount := FCells[AX, AY].PathIndex;
          FCells[AX, AY].ZoneIndex := -1;
          FCells[AX, AY].PathIndex := -1;
          CX := AX;
          CY := AY;
          for Distance := StepCount - 1 downto 0 do
          begin
            MinX := Sub_004A6D18(CX - 1, 0);
            MaxX := Sub_004A6D10(CX + 1, FWidth - 1);
            MinY := Sub_004A6D18(CY - 1, 0);
            MaxY := Sub_004A6D10(CY + 1, FHeight - 1);
            for I := MinX to MaxX do
              for J := MinY to MaxY do
                if FCells[I, J].PathIndex = Distance then
                begin
                  CX := I;
                  CY := J;
                  FCells[CX, CY].ZoneIndex := -1;
                  FCells[CX, CY].PathIndex := -1;
                end;
          end;
          Exit;
        end;
        PrevX := CX;
        PrevY := CY;
        CX := NX;
        CY := NY;
      end;
    end
    else
    begin
      Result := False;
      AX := CX;      { PORT: unspecified output coordinates in the original (uninitialised) }
      AY := CY;
    end;
  end;

var
  Alone: Boolean;                                          { PORT }
begin
  Alone := SyncGuardOn[sgPlanAlone];
  if Alone then
  begin
    EnterCriticalSection(MarkLock);
    ForgetMarks;
  end;
  try
  W := World(Self);
  CI := W.CollisionInterface;
  CX := -1; CY := -1;
  SetLength(Points, 0);
  Result := False;
  StartV := Sub_004A2144(SX, 0, SY);
  EndV := Sub_004A2144(EX, 0, EY);
  if Sub_004A6B30(SX, -W.Width / 4, W.Width / 4) and Sub_004A6B30(SY, -W.Height / 4, W.Height / 4) and
    Sub_004A6B30(EX, -W.Width / 4, W.Width / 4) and Sub_004A6B30(EY, -W.Height / 4, W.Height / 4) then
  begin
    StartX := Floor(SX * 2) + W.Width div 2;
    StartY := Floor(SY * 2) + W.Height div 2;
    EndX := Floor(EX * 2) + W.Width div 2;
    EndY := Floor(EY * 2) + W.Height div 2;
    NeighbourX := -1;
    NeighbourY := -1;
    for I := -1 to 1 do
      for J := -1 to 1 do
        if ((I <> 0) or (J <> 0)) and Sub_0050FBA0(StartX + I, 0, FWidth - 1) and
          Sub_0050FBA0(StartY + J, 0, FHeight - 1) and not CI.Sub_0084A7D8(StartX + I, StartY + J) then
        begin
          NeighbourX := StartX + I;
          NeighbourY := StartY + J;
        end;
    if (NeighbourX >= 0) and (NeighbourY >= 0) then
    begin
      LabelValue := -1;
      A := CachedPoint(StartX, StartY, LabelValue);
      B := CachedPoint(EndX, EndY, LabelValue);
      if (A < 0) or (B < 0) then
      begin
        Inc(FCurrentZone);
        A := FCurrentZone;
        if not Trace(StartX, StartY, A, OutX, OutY) then
          Trace(OutX, OutY, A, CX, CY);
      end;
      LabelValue := -1;
      A := CachedPoint(StartX, StartY, LabelValue);
      B := CachedPoint(EndX, EndY, LabelValue);
      if (A < 0) or (B < 0) then
      begin
        AppendPoint(StartV[0], StartV[2]);
        AppendPoint(EndV[0], EndV[2]);
      end
      else if (Abs(StartX - EndX) <= 1) and (Abs(StartY - EndY) <= 1) then
      begin
        AppendPoint(StartV[0], StartV[2]);
        TempV := W.Sub_007D93CC(StartY, StartX);
        if Sub_004A3910(StartV, TempV) > 0 then
          AppendPoint(TempV[0], TempV[2]);
        TempV := W.Sub_007D93CC(EndY, EndX);
        if Sub_004A3910(EndV, TempV) > 0 then
          AppendPoint(TempV[0], TempV[2]);
        AppendPoint(EndV[0], EndV[2]);
        Result := True;
        Exit;
      end
      else
      begin
        if B > A then
          Direction := -1
        else
          Direction := 1;
        Steps := WalkSegment(Direction, LabelValue);
        if (Steps = 0) or (Abs(B - A) < Steps) then
          Steps := WalkSegment(-Direction, LabelValue);
        Result := Steps > 0;
      end;
    end;
  end;
  finally
    if Alone then LeaveCriticalSection(MarkLock);
  end;
end;

procedure TXTopology.Sub_007E028C(X, Y, ZoneIndex: LongInt; var Points: TXTopTrackPoints);
var
  Distance, CX, CY, Original: LongInt;
  Found: Boolean;

  { 0x7E023C }
  function CenterStep(NX, NY, UnusedDistance: LongInt): Boolean;
  begin
    if (Sub_007DAFB8(NX, NY) = ZoneIndex) and (Sub_007DB03C(NX, NY) = Distance - 1) then
    begin
      CX := NX;
      CY := NY;
      Result := True;
    end
    else
      Result := False;
  end;

begin
  SetLength(Points, 0);
  if Sub_007DAFB8(X, Y) = ZoneIndex then
  begin
    Distance := Sub_007DB03C(X, Y);
    Original := Distance;
    CX := X;
    CY := Y;
    SetLength(Points, Distance + 2);
    while Distance >= 0 do
    begin
      Points[Original - Distance].X := ((CX - FWidth / 2) + 0.5) / 2;
      Points[Original - Distance].Y := ((CY - FHeight / 2) + 0.5) / 2;
      Found := False;
      Found := Found or CenterStep(CX - 1, CY, Distance - 1);
      Found := Found or CenterStep(CX + 1, CY, Distance - 1);
      Found := Found or CenterStep(CX, CY - 1, Distance - 1);
      Found := Found or CenterStep(CX, CY + 1, Distance - 1);
      Found := Found or CenterStep(CX - 1, CY - 1, Distance - 1);
      Found := Found or CenterStep(CX - 1, CY + 1, Distance - 1);
      Found := Found or CenterStep(CX + 1, CY - 1, Distance - 1);
      Found := Found or CenterStep(CX + 1, CY + 1, Distance - 1);
      Dec(Distance);
    end;
    Points[Original + 1].X := FZones[ZoneIndex].FCenterX;
    Points[Original + 1].Y := FZones[ZoneIndex].FCenterY;
  end;
end;

function TXTopology.Sub_007E04C4(Start: LongInt; FirstTarget: Boolean): LongInt;
var
  I, Current, Goal, Pending, N, Other: LongInt;
  Candidate: Single;
begin
  Result := -1;
  if Sub_0050FBA0(Start, 0, High(FZones)) then
  begin
    Pending := 0;
    for I := 0 to High(FZones) do
      with FZones[I] do
      begin
        F24 := MaxInt;
        F28 := -1;
        F2E := False;
        if F2D then
        begin
          SetLength(FRoute, 0);
          Inc(Pending);
        end;
      end;
    if FZones[Start].F2D then
      with FZones[Start] do
      begin
        SetLength(FRoute, 1);
        FRoute[0].X := FCenterX;
        FRoute[0].Y := FCenterY;
        F2D := False;
        Dec(Pending);
        Result := Start;
        if FirstTarget then
          Exit;
      end;
    FZones[Start].F24 := 0;
    FZones[Start].F2E := True;
    Current := Start;
    while Pending > 0 do
    begin
      with FZones[Current] do
        for I := 0 to High(FNeighbours) do
        begin
          Other := FNeighbours[I].Target;
          if not Self.FZones[Other].F2E then
          begin
            Candidate := Sqrt(Sqr(FCenterX - Self.FZones[Other].FCenterX) + Sqr(FCenterY - Self.FZones[Other].FCenterY)) *
              Self.FZones[Other].F34 + F24;
            if Candidate < Self.FZones[Other].F24 then
            begin
              Self.FZones[Other].F24 := Candidate;
              Self.FZones[Other].F28 := Current;
            end;
          end;
        end;
      Candidate := MaxInt;
      Current := -1;
      for I := 0 to High(FZones) do
        if (not FZones[I].F2E) and (FZones[I].F24 < Candidate) then
        begin
          Current := I;
          Candidate := FZones[I].F24;
        end;
      if Current < 0 then
        Break;
      FZones[Current].F2E := True;
      if FZones[Current].F2D then
      begin
        Dec(Pending);
        if Result < 0 then
          Result := Current;
        if FirstTarget then
          Break;
      end;
    end;
    for Goal := 0 to High(FZones) do
      if FZones[Goal].F2D and FZones[Goal].F2E then
      begin
        N := 1;
        Other := Goal;
        repeat
          Other := FZones[Other].F28;
          Inc(N);
        until Other = Start;
        with FZones[Goal] do
        begin
          SetLength(FRoute, N);
          FRoute[N - 1].X := FCenterX;
          FRoute[N - 1].Y := FCenterY;
          Other := Goal;
          for I := N - 2 downto 0 do
          begin
            Other := Self.FZones[Other].F28;
            FRoute[I].X := Self.FZones[Other].FCenterX;
            FRoute[I].Y := Self.FZones[Other].FCenterY;
          end;
        end;
      end;
  end;
end;

function TXTopology.Sub_007E0810(Start, Target: LongInt): Boolean;
var
  I: LongInt;
begin
  for I := 0 to High(FZones) do
    FZones[I].F2D := I = Target;
  Result := Sub_007E04C4(Start, True) >= 0;
end;

function TXTopology.Sub_007E0854(Start: LongInt; ExpandPortals: Boolean): Boolean;
var
  I, J, Current, B, Pending, M, N, D, T: LongInt;
  OtherCost, Level, Candidate: Single;
  More: Boolean;
begin
  Result := False;
  for I := 0 to High(FZones) do
    with FZones[I] do
    begin
      F24 := -1;
      F28 := -1;
      FVisited := False;
      SetLength(FRoute, 0);
    end;
  FZones[Start].F24 := 0;
  More := True;
  Level := 0;
  Pending := 0;
  for I := 0 to High(FZones) do
    if FZones[I].F2D then
      Inc(Pending);
  while More do
  begin
    More := False;
    for I := 0 to High(FZones) do
      with FZones[I] do
        if (F24 = Level) and not FVisited then
        begin
          for J := 0 to High(FNeighbours) do
          begin
            T := FNeighbours[J].Target;
            if Self.FZones[T].F24 < 0 then
            begin
              Self.FZones[T].F24 := F24 + 1;
              Self.FZones[T].F28 := I;
              if Self.FZones[T].F2D then
                Dec(Pending);
            end
            else if F24 + 1 = Self.FZones[T].F24 then
            begin
              Current := Self.FZones[T].F28;
              Candidate := Sqr(FCenterX - Self.FZones[T].FCenterX) + Sqr(FCenterY - Self.FZones[T].FCenterY);
              OtherCost := Sqr(Self.FZones[Current].FCenterX - Self.FZones[T].FCenterX) +
                Sqr(Self.FZones[Current].FCenterY - Self.FZones[T].FCenterY);
              if Candidate < OtherCost then
                Self.FZones[T].F28 := I;
            end;
          end;
          FVisited := True;
          if Pending > 0 then
            More := True;
        end;
    Level := Level + 1;
  end;
  for J := 0 to High(FZones) do
    if FZones[J].F2D and (FZones[J].F24 >= 0) then
    begin
      D := Sub_004A6A5C(FZones[J].F24);
      SetLength(FZones[J].FRoute, D + 1);
      Current := J;
      for I := D downto 0 do
        if Current >= 0 then
        begin
          FZones[J].FRoute[D - I].X := FZones[Current].FCenterX;
          FZones[J].FRoute[D - I].Y := FZones[Current].FCenterY;
          FZones[J].FRoute[D - I].Z := Current;
          FZones[J].FRoute[D - I].Enabled := True;
          Current := FZones[Current].F28;
          if Current < 0 then
            Break;
        end;
      if ExpandPortals then
        with FZones[J] do
        begin
          Current := 0;
          while Current < High(FRoute) do
          begin
            I := FRoute[Current].Z;
            B := FRoute[Current + 1].Z;
            if (I >= 0) and (B >= 0) and not Self.FZones[I].Sub_007DA370(B) then
            begin
              Self.Sub_007DEBE4(I, B, FAlternative);
              N := High(FRoute) + 1;
              M := High(FAlternative) + 1;
              Inc(N, M);
              SetLength(FRoute, N);
              for I := N - 1 downto Current + M + 1 do
                FRoute[I] := FRoute[I - M];
              for I := Current + 1 to Current + M do
                FRoute[I] := FAlternative[I - Current - 1];
              Current := Current + M + 1;
            end
            else
              Inc(Current);
          end;
        end;
      Result := True;
    end
    else
      Result := False;
end;

procedure TXTopology.Sub_007E0D7C;
begin
  Sub_007E0D8C(FOtherIndex, FOtherValue, ctpoGreater);
end;

{ GetPath: plan the paths of every path game object (0x7E0D8C). }
procedure TXTopology.Sub_007E0D8C(AMode, AContext: LongInt; AOption: TXCollisionTestPriorityOption);
var
  I, J, SegmentIndex, X, Y, First, AfterGroup, AltEnd, AX, AY, StartZone, GroupZone: LongInt;
  CurrentZone, HeadLimit, TailLimit, SavedContext, RouteHigh, SearchPoint, LastPathCount, Anchor, Total, Count: LongInt;
  SX, SY, EX, EY: Single;
  AnyTarget, UnusedFlag, UnusedTailFlag, AllowHead, AllowTail: Boolean;
  Grid: TPoint;
  SavedFlags: TXCollisionTestPriorityOption;
  CategoryValue: Byte;
  RoutePoint, InsertedPoint, StartPoint, CurrentPoint, NearPoint, FarPoint, Point: TAffineVector;
  W: TXWorld;
  CI: TXCollisionInterface;
  Obj: TXGameObject;
  Move: TXTrackPoint;
  HostWay: TSyncWay;                                       { PORT }

  function Work(Index: LongInt): TXGameObject;
  begin
    Result := ObjAt(FWorkA, Index);
  end;

  function PointPos(Index: LongInt): TAffineVector;
  begin
    Result := Move.Sub_007D5A2C(Index).FPosition;
  end;

  function ZoneCell(V: Single; Size: LongInt): LongInt;
  begin
    Result := Sub_004A6AD4(2 * V) + Size div 2;
  end;

begin
  if FWorkA.Count > 0 then
  begin
    W := World(Self);
    SavedContext := Sub_007DB0C0.FPriority;
    SavedFlags := Sub_007DB0C0.FTestPriorityOption;
    Sub_007DB0C0.FPriority := AContext;
    Sub_007DB0C0.FTestPriorityOption := AOption;
    for J := 0 to FWorkA.Count - 1 do
      Work(J).Tag := 0;
    AnyTarget := False;
    for J := 0 to FWorkA.Count - 1 do
    begin
      Point := Work(J).StateTargetPosition;
      CI := W.CollisionInterface;
      Grid := W.Sub_007D9374(Point);
      if not CI.Sub_0084A7D8(Grid.X, Grid.Y) then
      begin
        if CI.Sub_0084A5A4(Work(J).StateTargetPosition, Point, FMaskMode) then
        begin
          Work(J).Sub_007CA574(Point);
          AnyTarget := True;
        end
        else
          Work(J).Tag := -1;
      end
      else
        AnyTarget := True;
    end;
    if not AnyTarget then
      if W.CollisionInterface.Sub_0084A5A4(Work(0).StateTargetPosition, Point, -1) then
      begin
        Count := Sub_004A6A5C(Sqrt(GameSettingsDistribution));
        Point[0] := Floor(Count * Point[0]) / Count;
        Point[2] := Floor(Count * Point[2]) / Count;
        for J := 0 to FWorkA.Count - 1 do
        begin
          Obj := Work(J);
          EX := Random / Count;
          EY := Random / Count;
          Obj.Sub_007CA574(Sub_004A2338(Point, Sub_004A2144(EX, 0, EY)));
          Obj.Tag := 0;
        end;
      end;
    First := -1;
    Total := FWorkA.Count;
    for J := 0 to Total - 1 do
    begin
      Obj := Work(J);
      if Obj.Tag = -1 then
        for I := First + 1 to First + Total do
        begin
          CategoryValue := Obj.Sub_007CA6C4;
          if (CategoryValue <= 0) or (Work(I mod Total).Sub_007CA6C4 = CategoryValue) then
            if Work(I mod Total).Tag = 0 then
            begin
              Work(J).Sub_007CA574(Work(I mod Total).StateTargetPosition);
              First := I mod Total;
              Break;
            end;
        end;
    end;
    Sub_007DE030(AMode);
    if W.QuadTreesChanged then
      W.Sub_007D9BF4;
    for J := 0 to High(FZones) do
      with FZones[J] do
      begin
        F2C := False;
        F2D := False;
        FCostY := 0;        { first assigned object }
        FCostX := 0;        { assigned object count }
      end;
    { Group objects by their target zone. Negative targets advance singly. }
    First := 0;
    repeat
      SX := Work(First).StateTargetPosition[0];
      SY := Work(First).StateTargetPosition[2];
      X := ZoneCell(SX, FWidth);
      Y := ZoneCell(SY, FHeight);
      StartZone := Sub_007DAFB8(X, Y);
      if StartZone >= 0 then
      begin
        FZones[StartZone].FCostX := 1;
        FZones[StartZone].FCostY := First;
        AfterGroup := First + 1;
        for J := First + 1 to FWorkA.Count - 1 do
        begin
          SX := Work(J).StateTargetPosition[0];
          SY := Work(J).StateTargetPosition[2];
          X := ZoneCell(SX, FWidth);
          Y := ZoneCell(SY, FHeight);
          GroupZone := Sub_007DAFB8(X, Y);
          if GroupZone = StartZone then
          begin
            if J <> AfterGroup then
              FWorkA.Exchange(AfterGroup, J);
            Inc(AfterGroup);
            Inc(FZones[StartZone].FCostX);
          end;
        end;
      end
      else
        AfterGroup := First + 1;
      First := AfterGroup;
    until First > FWorkA.Count - 1;
    { Within each target group, sort by the current graphical position's zone. }
    First := 0;
    repeat
      SX := Work(First).StateTargetPosition[0];
      SY := Work(First).StateTargetPosition[2];
      X := ZoneCell(SX, FWidth);
      Y := ZoneCell(SY, FHeight);
      AfterGroup := Sub_007DAFB8(X, Y);
      if AfterGroup >= 0 then
      begin
        for J := 0 to FZones[AfterGroup].FCostX - 1 do
        begin
          SX := Work(First + J).Position.X;
          SY := Work(First + J).Position.Z;
          X := ZoneCell(SX, FWidth);
          Y := ZoneCell(SY, FHeight);
          StartZone := Sub_007DAFB8(X, Y);
          for I := J + 1 to FZones[AfterGroup].FCostX - 1 do
          begin
            SX := Work(First + I).Position.X;
            SY := Work(First + I).Position.Z;
            X := ZoneCell(SX, FWidth);
            Y := ZoneCell(SY, FHeight);
            GroupZone := Sub_007DAFB8(X, Y);
            if GroupZone < StartZone then
            begin
              FWorkA.Exchange(First + J, First + I);
              StartZone := GroupZone;
            end;
          end;
        end;
        Inc(First, FZones[AfterGroup].FCostX);
      end
      else
        Inc(First);
    until First > FWorkA.Count - 1;
    for J := 0 to FWorkA.Count - 1 do
    begin
      Obj := Work(J);
      MoveOf(Obj).Sub_007D5AC0;
      SX := Obj.StateTargetPosition[0];
      SY := Obj.StateTargetPosition[2];
      X := Floor(2 * SX) + FWidth div 2;
      Y := Floor(2 * SY) + FHeight div 2;
      StartZone := Sub_007DAFB8(X, Y);
      if StartZone >= 0 then
        FZones[StartZone].F2C := True;
    end;
    Sub_007DB0C0.FTestPriorityOption := SavedFlags;
    { A target zone builds one shared route; per-object paths retain native ownership. }
    for StartZone := 0 to High(FZones) do
      if FZones[StartZone].F2C then
      begin
        HeadLimit := -1;
        TailLimit := -1;
        I := -1;
        for J := 0 to High(FZones) do
        begin
          FZones[J].F2D := False;
          FZones[J].F30 := False;
        end;
        for J := FZones[StartZone].FCostY to FZones[StartZone].FCostY + FZones[StartZone].FCostX - 1 do
        begin
          Obj := Work(J);
          Move := MoveOf(Obj);
          if not Move.F1C then
          begin
            SX := Obj.Position.X;
            SY := Obj.Position.Z;
          end
          else
          begin
            SX := Move.F10[0];
            SY := Move.F10[2];
          end;
          X := ZoneCell(SX, FWidth);
          Y := ZoneCell(SY, FHeight);
          First := Sub_007DAFB8(X, Y);
          if First >= 0 then
            FZones[First].F2D := True;
        end;
        Sub_007E0854(StartZone, True);
        for J := 0 to High(FZones) do
          if FZones[J].F2D then
            Sub_007DB4DC(FZones[J].FRoute);
        for J := FZones[StartZone].FCostY to FZones[StartZone].FCostY + FZones[StartZone].FCostX - 1 do
        begin
          Obj := Work(J);
          Move := MoveOf(Obj);
          if not Move.F1C then
            CurrentPoint := Sub_004A2144(Obj.Position.X, 0, Obj.Position.Z)
          else
            CurrentPoint := Move.F10;
          Point := Obj.StateTargetPosition;
          SX := CurrentPoint[0];
          SY := CurrentPoint[2];
          X := Floor(2 * SX) + FWidth div 2;
          Y := Floor(2 * SY) + FHeight div 2;
          CurrentZone := Sub_007DAFB8(X, Y);
          if (CurrentZone >= 0) and (High(FZones[CurrentZone].FRoute) >= 0) then
          begin
            if SyncGuardOn[sgPlanAlone] then               { PORT: nothing from the man before }
            begin
              I := -1;
              HeadLimit := -1;
              TailLimit := -1;
              SearchPoint := -1;
              Anchor := -1;
            end;
            if (I >= 0) and (I <> CurrentZone) then
            begin
              HeadLimit := -1;
              TailLimit := -1;
            end;
            if (((HeadLimit = -1) and (TailLimit = -1)) or (TailLimit = 0)) and
              Sub_007DB414(AMode, CurrentPoint[0], CurrentPoint[2], Point[0], Point[2]) then
            begin
              Move.Sub_007D5A40(CurrentPoint);
              if Sub_005103E0(CurrentPoint, Point) > 1E-6 then
                Move.Sub_007D5A40(Point);
              if (HeadLimit = -1) and (TailLimit = -1) then
              begin
                HeadLimit := 0;
                TailLimit := 0;
              end;
            end
            else
            begin
              with FZones[CurrentZone] do
                if not F30 then
                begin
                  Self.Sub_007DB5E4(FRoute, Self.FMode, False);
                  Self.Sub_007DB9C8(FRoute, AMode);
                  F30 := True;
                end;
              Move.Sub_007D5A40(CurrentPoint);
              for I := 0 to High(FZones[CurrentZone].FRoute) do
                if FZones[CurrentZone].FRoute[I].Enabled then
                begin
                  RoutePoint := Sub_004A2144(FZones[CurrentZone].FRoute[I].X, 0, FZones[CurrentZone].FRoute[I].Y);
                  Move.Sub_007D5A40(RoutePoint);
                end;
              Move.Sub_007D5A40(Point);
              UnusedTailFlag := True;
              AllowHead := True;
              AllowTail := True;

              if UnusedTailFlag then
              begin
                { Trim the tail using the target group's previous visibility boundary. }
                if TailLimit <= 0 then
                begin
                  { the counter is used after the loop: Delphi leaves -1 when no point stops it (0x7E1B6E) }
                  First := Move.Sub_007D1E20 - 2;
                  while First >= 0 do
                  begin
                    RoutePoint := PointPos(First);
                    if not Sub_007DB414(AMode, Point[0], Point[2], RoutePoint[0], RoutePoint[2]) then
                    begin
                      UnusedFlag := False;
                      Break;
                    end;
                    Dec(First);
                  end;
                  Inc(First);
                  if TailLimit < 0 then
                    TailLimit := First;
                end
                else
                begin
                  First := Move.Sub_007D1E20 - 1;
                  if TailLimit < Move.Sub_007D1E20 then
                  begin
                    RoutePoint := PointPos(TailLimit);
                    if not Sub_007DB414(AMode, Point[0], Point[2], RoutePoint[0], RoutePoint[2]) then
                    begin
                      First := Move.Sub_007D1E20 - 1;
                      for I := TailLimit + 1 to Move.Sub_007D1E20 - 2 do
                      begin
                        RoutePoint := PointPos(I);
                        if Sub_007DB414(AMode, RoutePoint[0], RoutePoint[2], Point[0], Point[2]) then
                        begin
                          First := I;
                          Break;
                        end;
                      end;
                    end
                    else
                    begin
                      First := 1;
                      for I := TailLimit - 1 downto 1 do
                      begin
                        RoutePoint := PointPos(I);
                        if not Sub_007DB414(AMode, RoutePoint[0], RoutePoint[2], Point[0], Point[2]) then
                        begin
                          First := I + 1;
                          Break;
                        end;
                      end;
                    end;
                  end;
                end;
                if First < Move.Sub_007D1E20 - 1 then
                begin
                  for I := Move.Sub_007D1E20 - 2 downto First + 1 do
                    Move.Sub_007D5A8C(I);
                end
                else if AllowTail then
                begin
                  RouteHigh := High(FZones[CurrentZone].FRoute);
                  LastPathCount := Move.Sub_007D1E20;
                  First := -1;
                  Anchor := -1;
                  if LastPathCount > 2 then
                  begin
                    RoutePoint := PointPos(LastPathCount - 3);
                    AX := ZoneCell(RoutePoint[0], FWidth);
                    AY := ZoneCell(RoutePoint[2], FHeight);
                    if Sub_007DAFB8(AX, AY) <> StartZone then
                    begin
                      Anchor := LastPathCount - 3;
                      for I := High(FZones[CurrentZone].FRoute) - 1 downto 0 do
                        if FZones[CurrentZone].FRoute[I].Enabled and (FZones[CurrentZone].FRoute[I].X = RoutePoint[0]) and
                          (FZones[CurrentZone].FRoute[I].Y = RoutePoint[2]) then
                        begin
                          First := I;
                          Break;
                        end;
                      SearchPoint := -1;
                      for I := RouteHigh - 2 downto First do
                      begin
                        RoutePoint := Sub_004A2144(FZones[CurrentZone].FRoute[I].X, 0, FZones[CurrentZone].FRoute[I].Y);
                        if Sub_007DB414(AMode, RoutePoint[0], RoutePoint[2], FZones[CurrentZone].FRoute[First].X,
                          FZones[CurrentZone].FRoute[First].Y) then
                        begin
                          SearchPoint := I;
                          Break;
                        end;
                      end;
                    end
                    else
                    begin
                      SearchPoint := -1;
                      Anchor := LastPathCount - 2;
                      for I := High(FZones[CurrentZone].FRoute) - 1 downto 0 do
                        if FZones[CurrentZone].FRoute[I].Enabled then
                        begin
                          Dec(Anchor);
                          AX := ZoneCell(FZones[CurrentZone].FRoute[I].X, FWidth);
                          AY := ZoneCell(FZones[CurrentZone].FRoute[I].Y, FHeight);
                          if Sub_007DAFB8(AX, AY) <> StartZone then
                          begin
                            SearchPoint := I;
                            Break;
                          end;
                        end;
                    end;
                  end;
                  { PORT: SearchPoint keeps the native uninitialised state when the count is <= 2 (here: the value
                    of the previous iteration). }
                  if (SearchPoint >= 0) and Sub_007DB414(AMode, Point[0], Point[2],
                    FZones[CurrentZone].FRoute[SearchPoint].X, FZones[CurrentZone].FRoute[SearchPoint].Y) then
                  begin
                    AfterGroup := SearchPoint;
                    for I := SearchPoint downto 0 do
                    begin
                      if (PointPos(Anchor)[0] = FZones[CurrentZone].FRoute[I].X) and
                        (PointPos(Anchor)[2] = FZones[CurrentZone].FRoute[I].Y) then
                        Dec(Anchor);
                      if not Sub_007DB414(AMode, Point[0], Point[2], FZones[CurrentZone].FRoute[I].X,
                        FZones[CurrentZone].FRoute[I].Y) then
                        Break;
                      if not Sub_007DB414(AMode, PointPos(Anchor)[0], PointPos(Anchor)[2],
                        FZones[CurrentZone].FRoute[I].X, FZones[CurrentZone].FRoute[I].Y) then
                        Break;
                      AfterGroup := I;
                    end;
                    for I := RouteHigh - 1 downto AfterGroup do
                      if (PointPos(LastPathCount - 3)[0] = FZones[CurrentZone].FRoute[I].X) and
                        (PointPos(LastPathCount - 3)[2] = FZones[CurrentZone].FRoute[I].Y) then
                      begin
                        Move.Sub_007D5A8C(LastPathCount - 3);
                        LastPathCount := Move.Sub_007D1E20;
                      end;
                    RoutePoint[0] := FZones[CurrentZone].FRoute[AfterGroup].X;
                    RoutePoint[2] := FZones[CurrentZone].FRoute[AfterGroup].Y;
                    Move.Sub_007D5A2C(LastPathCount - 2).FPosition := RoutePoint;
                  end
                  else
                  begin
                    SX := Obj.StateTargetPosition[0];
                    SY := Obj.StateTargetPosition[2];
                    EX := PointPos(LastPathCount - 2)[0];
                    EY := PointPos(LastPathCount - 2)[2];
                    if not Sub_007DB414(FMode, SX, SY, EX, EY) then
                    begin
                      AX := ZoneCell(SX, FWidth);
                      AY := ZoneCell(SY, FHeight);
                      Sub_007E028C(AX, AY, StartZone, FZones[StartZone].FAlternative);
                      RouteHigh := Move.Sub_007D1E20;
                      AfterGroup := RouteHigh - 2;
                      if RouteHigh > 2 then
                      begin
                        RoutePoint := PointPos(RouteHigh - 3);
                        for I := 0 to High(FZones[StartZone].FAlternative) do
                        begin
                          InsertedPoint := Sub_004A2144(FZones[StartZone].FAlternative[I].X, 0,
                            FZones[StartZone].FAlternative[I].Y);
                          Move.Sub_007D5A50(RouteHigh - 1, InsertedPoint);
                          if Sub_007DB414(AMode, RoutePoint[0], RoutePoint[2], InsertedPoint[0], InsertedPoint[2]) then
                          begin
                            Move.Sub_007D5A8C(RouteHigh - 2);
                            Break;
                          end;
                        end;
                      end;
                      AltEnd := Move.Sub_007D1E20 - 1;
                    end
                    else
                    begin
                      AfterGroup := Move.Sub_007D1E20 - 2;
                      AltEnd := Move.Sub_007D1E20 - 1;
                    end;
                    Grid := W.Sub_007D9374(PointPos(AfterGroup));
                    while (AfterGroup > 0) and not W.CollisionInterface.Sub_0084A7D8(Grid.X, Grid.Y) do
                    begin
                      Dec(AfterGroup);
                      Grid := W.Sub_007D9374(PointPos(AfterGroup));
                    end;
                    SetLength(FZones[StartZone].FAlternative, AltEnd - AfterGroup + 1);
                    for I := AfterGroup to AltEnd do
                    begin
                      FZones[StartZone].FAlternative[I - AfterGroup].X := PointPos(AfterGroup)[0];
                      FZones[StartZone].FAlternative[I - AfterGroup].Y := PointPos(AfterGroup)[2];
                      FZones[StartZone].FAlternative[I - AfterGroup].Enabled := True;
                      Move.Sub_007D5A8C(AfterGroup);
                    end;
                    Sub_007DB9C8(FZones[StartZone].FAlternative, AMode);
                    for I := 0 to High(FZones[StartZone].FAlternative) do
                    begin
                      RoutePoint := Sub_004A2144(FZones[StartZone].FAlternative[I].X, 0,
                        FZones[StartZone].FAlternative[I].Y);
                      Move.Sub_007D5A50(AfterGroup + I, RoutePoint);
                    end;
                  end;
                end;
                { Trim or repair the path head with an independent cached visibility boundary. }
                if HeadLimit < 0 then
                begin
                  { the counter is used after the loop: Delphi leaves the count when no point stops it (0x7E277C) }
                  First := 1;
                  while First < Move.Sub_007D1E20 do
                  begin
                    RoutePoint := PointPos(First);
                    if not Sub_007DB414(AMode, CurrentPoint[0], CurrentPoint[2], RoutePoint[0], RoutePoint[2]) then
                      Break;
                    Inc(First);
                  end;
                  Dec(First);
                  HeadLimit := First;
                end
                else
                begin
                  First := 0;
                  if HeadLimit < Move.Sub_007D1E20 then
                    RoutePoint := PointPos(HeadLimit)
                  else
                    RoutePoint := PointPos(Move.Sub_007D1E20 - 1);
                  if not Sub_007DB414(AMode, CurrentPoint[0], CurrentPoint[2], RoutePoint[0], RoutePoint[2]) then
                  begin
                    for I := HeadLimit - 1 downto 1 do
                      if I < Move.Sub_007D1E20 then
                      begin
                        RoutePoint := PointPos(I);
                        if Sub_007DB414(AMode, CurrentPoint[0], CurrentPoint[2], RoutePoint[0], RoutePoint[2]) then
                        begin
                          First := I;
                          Break;
                        end;
                      end;
                  end
                  else
                  begin
                    if HeadLimit < Move.Sub_007D1E20 then
                      First := HeadLimit
                    else
                      First := Move.Sub_007D1E20 - 1;
                    for I := HeadLimit + 1 to Move.Sub_007D1E20 - 1 do
                    begin
                      RoutePoint := PointPos(I);
                      if not Sub_007DB414(AMode, RoutePoint[0], RoutePoint[2], CurrentPoint[0], CurrentPoint[2]) then
                      begin
                        First := I - 1;
                        Break;
                      end;
                    end;
                  end;
                end;
                if First > 0 then
                begin
                  for I := First - 1 downto 1 do
                    Move.Sub_007D5A8C(I);
                end
                else if AllowHead then
                begin
                  First := -1;
                  Anchor := -1;
                  SearchPoint := -1;
                  if Move.Sub_007D1E20 > 2 then
                  begin
                    RoutePoint := PointPos(2);
                    AX := ZoneCell(RoutePoint[0], FWidth);
                    AY := ZoneCell(RoutePoint[2], FHeight);
                    if Sub_007DAFB8(AX, AY) <> CurrentZone then
                    begin
                      Anchor := 2;
                      for I := 1 to High(FZones[CurrentZone].FRoute) do
                        if FZones[CurrentZone].FRoute[I].Enabled and (FZones[CurrentZone].FRoute[I].X = RoutePoint[0]) and
                          (FZones[CurrentZone].FRoute[I].Y = RoutePoint[2]) then
                        begin
                          First := I;
                          Break;
                        end;
                      for I := 1 to First do
                      begin
                        RoutePoint := Sub_004A2144(FZones[CurrentZone].FRoute[I].X, 0, FZones[CurrentZone].FRoute[I].Y);
                        if Sub_007DB414(AMode, RoutePoint[0], RoutePoint[2], FZones[CurrentZone].FRoute[First].X,
                          FZones[CurrentZone].FRoute[First].Y) then
                        begin
                          SearchPoint := I;
                          Break;
                        end;
                      end;
                    end
                    else
                    begin
                      Anchor := 1;
                      for I := 1 to High(FZones[CurrentZone].FRoute) do
                        if FZones[CurrentZone].FRoute[I].Enabled then
                        begin
                          Inc(Anchor);
                          AX := ZoneCell(FZones[CurrentZone].FRoute[I].X, FWidth);
                          AY := ZoneCell(FZones[CurrentZone].FRoute[I].Y, FHeight);
                          if Sub_007DAFB8(AX, AY) <> CurrentZone then
                          begin
                            SearchPoint := I;
                            Break;
                          end;
                        end;
                    end;
                  end;
                  if (SearchPoint >= 0) and Sub_007DB414(AMode, CurrentPoint[0], CurrentPoint[2],
                    FZones[CurrentZone].FRoute[SearchPoint].X, FZones[CurrentZone].FRoute[SearchPoint].Y) then
                  begin
                    AfterGroup := SearchPoint;
                    for I := SearchPoint to High(FZones[CurrentZone].FRoute) do
                    begin
                      if (PointPos(Anchor)[0] = FZones[CurrentZone].FRoute[I].X) and
                        (PointPos(Anchor)[2] = FZones[CurrentZone].FRoute[I].Y) then
                        Inc(Anchor);
                      if not Sub_007DB414(AMode, CurrentPoint[0], CurrentPoint[2], FZones[CurrentZone].FRoute[I].X,
                        FZones[CurrentZone].FRoute[I].Y) then
                        Break;
                      if not Sub_007DB414(AMode, PointPos(Anchor)[0], PointPos(Anchor)[2],
                        FZones[CurrentZone].FRoute[I].X, FZones[CurrentZone].FRoute[I].Y) then
                        Break;
                      AfterGroup := I;
                    end;
                    for I := 1 to AfterGroup do
                      if (PointPos(2)[0] = FZones[CurrentZone].FRoute[I].X) and
                        (PointPos(2)[2] = FZones[CurrentZone].FRoute[I].Y) then
                        Move.Sub_007D5A8C(2);
                    RoutePoint[0] := FZones[CurrentZone].FRoute[AfterGroup].X;
                    RoutePoint[2] := FZones[CurrentZone].FRoute[AfterGroup].Y;
                    Move.Sub_007D5A2C(1).FPosition := RoutePoint;
                  end
                  else
                  begin
                    SX := CurrentPoint[0];
                    SY := CurrentPoint[2];
                    EX := PointPos(1)[0];
                    EY := PointPos(1)[2];
                    if not Sub_007DB414(FMode, SX, SY, EX, EY) then
                    begin
                      AX := ZoneCell(SX, FWidth);
                      AY := ZoneCell(SY, FHeight);
                      Sub_007E028C(AX, AY, CurrentZone, FZones[CurrentZone].FAlternative);
                      RouteHigh := Move.Sub_007D1E20;
                      AfterGroup := 0;
                      if RouteHigh > 2 then
                      begin
                        RoutePoint := PointPos(2);
                        for I := 0 to High(FZones[CurrentZone].FAlternative) do
                        begin
                          InsertedPoint := Sub_004A2144(FZones[CurrentZone].FAlternative[I].X, 0,
                            FZones[CurrentZone].FAlternative[I].Y);
                          Move.Sub_007D5A50(I + 1, InsertedPoint);
                          if Sub_007DB414(AMode, RoutePoint[0], RoutePoint[2], InsertedPoint[0], InsertedPoint[2]) then
                          begin
                            Move.Sub_007D5A8C(I + 2);
                            Break;
                          end;
                        end;
                      end;
                      AltEnd := Move.Sub_007D1E20 + 1 - RouteHigh;
                    end
                    else
                    begin
                      AfterGroup := 0;
                      AltEnd := 1;
                    end;
                    Grid := W.Sub_007D9374(PointPos(AltEnd));
                    while (AltEnd < Move.Sub_007D1E20 - 1) and not W.CollisionInterface.Sub_0084A7D8(Grid.X, Grid.Y) do
                    begin
                      Inc(AltEnd);
                      Grid := W.Sub_007D9374(PointPos(AltEnd));
                    end;
                    { Keep the native distinction: builder CurrentZone, smoother/extracted storage StartZone. }
                    SetLength(FZones[StartZone].FAlternative, AltEnd - AfterGroup + 1);
                    for I := AfterGroup to AltEnd do
                    begin
                      FZones[StartZone].FAlternative[I - AfterGroup].X := PointPos(AfterGroup)[0];
                      FZones[StartZone].FAlternative[I - AfterGroup].Y := PointPos(AfterGroup)[2];
                      FZones[StartZone].FAlternative[I - AfterGroup].Enabled := True;
                      Move.Sub_007D5A8C(AfterGroup);
                    end;
                    Sub_007DB9C8(FZones[StartZone].FAlternative, AMode);
                    for I := 0 to High(FZones[StartZone].FAlternative) do
                    begin
                      CurrentPoint := Sub_004A2144(FZones[StartZone].FAlternative[I].X, 0,
                        FZones[StartZone].FAlternative[I].Y);
                      Move.Sub_007D5A50(AfterGroup + I, CurrentPoint);
                    end;
                    Grid := W.Sub_007D9374(PointPos(0));
                    AnyTarget := Sub_007DB0C0.Sub_0084A7D8(Grid.X, Grid.Y);
                    SegmentIndex := 0;
                    { Native loop tests AfterGroup rather than SegmentIndex; do not silently repair it. }
                    while not AnyTarget and (AfterGroup < Move.Sub_007D1E20 - 1) do
                    begin
                      InsertedPoint := PointPos(SegmentIndex);
                      StartPoint := PointPos(SegmentIndex + 1);
                      AnyTarget := Sub_007DB468(AMode, InsertedPoint[0], InsertedPoint[2], StartPoint[0],
                        StartPoint[2], NearPoint[0], NearPoint[2], FarPoint[0], FarPoint[2]);
                      if Sub_004A3910(FarPoint, InsertedPoint) > 0 then
                        Break;
                      Inc(SegmentIndex);
                    end;
                    if SegmentIndex > 0 then
                    begin
                      for I := SegmentIndex downto 1 do
                        Move.Sub_007D5A8C(I);
                      Move.Sub_007D5A50(1, FarPoint);
                    end;
                  end;
                  if HeadLimit = 0 then
                    HeadLimit := -1;
                end;
              end;
            end;
            I := Sub_007DAFB8(X, Y);      { only for a unit that has a route (0x7E3468); others jump over it }
          end;
          MoveOf(Work(J)).Sub_007D1D34(-1);
        end;
      end;
    if SyncGuardOn[sgSendWays] then                        { PORT: the way of the host has come before the own plan }
      for J := 0 to FWorkA.Count - 1 do
        if SyncWays.Get(Work(J).FUniqueID, Work(J).StateTargetPosition[0], Work(J).StateTargetPosition[2],
          GetTickCount64, HostWay) then
          MoveOf(Work(J)).PortTakeWay(HostWay, False);
    Sub_007DB0C0.FPriority := SavedContext;
    Sub_007E38C4;
  end;
end;

function TXTopology.Sub_007E34DC(Start, Goal, Limit: LongInt): LongInt;
var
  Depth, VisitedCount, I, J: LongInt;
begin
  if Start = Goal then
  begin
    Result := 0;
    Exit;
  end;
  if (Start >= 0) and (Start <= High(FZones)) and (Goal >= 0) and (Goal <= High(FZones)) then
  begin
    for I := 0 to High(FZones) do
      with FZones[I] do
      begin
        F24 := -1;
        F28 := -1;
        FVisited := False;
      end;
    FZones[Start].F24 := 0;
    Depth := 0;
    VisitedCount := 1;
    while (VisitedCount > 0) and (FZones[Goal].F24 < 0) and ((Limit < 0) or (Depth < Limit)) do
    begin
      VisitedCount := 0;
      for I := 0 to High(FZones) do
        with FZones[I] do
          if (F24 = Depth) and not FVisited then
          begin
            for J := 0 to High(FNeighbours) do
              if Self.FZones[FNeighbours[J].Target].F24 < 0 then
                Self.FZones[FNeighbours[J].Target].F24 := Depth + 1;
            FVisited := True;
            Inc(VisitedCount);
          end;
      Inc(Depth);
    end;
    Result := Sub_004A6A5C(FZones[Goal].F24);
  end
  else
    Result := -1;
end;

function TXTopology.Sub_007E3680(X0, Y0, X1, Y1: Single; Special: Boolean): Single;
var
  StartZone, EndZone, AMode, I, Saved, Last: LongInt;
  AGrid, BGrid: TPoint;
  Z: TXTopZone;
  A, B: TAffineVector;
begin
  A := Sub_004A2144(X0, 0, Y0);
  B := Sub_004A2144(X1, 0, Y1);
  AGrid := World(Self).Sub_007D9374(A);
  BGrid := World(Self).Sub_007D9374(B);
  StartZone := Sub_007DAFB8(AGrid.X, AGrid.Y);
  EndZone := Sub_007DAFB8(BGrid.X, BGrid.Y);
  if (StartZone >= 0) and (EndZone >= 0) then
  begin
    if Special then
      AMode := FOtherIndex
    else
      AMode := FMode;
    if Sub_007DB414(AMode, A[0], A[2], B[0], B[2]) then
      Result := Sub_005103E0(A, B)
    else
    begin
      for I := 0 to High(FZones) do
        FZones[I].F2D := False;
      FZones[StartZone].F2D := True;
      Sub_007E0854(EndZone, True);
      Z := FZones[StartZone];
      Sub_007DB5E4(Z.FRoute, FMode, False);
      if Special then
      begin
        Saved := Sub_007DB0C0.FPriority;
        Sub_007DB0C0.FPriority := FOtherValue;
        Sub_007DB9C8(Z.FRoute, AMode);
        Sub_007DB0C0.FPriority := Saved;
      end;
      if High(Z.FRoute) >= 0 then
      begin
        Result := Sqrt(Sqr(X0 - Z.FRoute[0].X) + Sqr(Y0 - Z.FRoute[0].Y));
        for I := 0 to High(Z.FRoute) - 1 do
          Result := Result + Sqrt(Sqr(Z.FRoute[I + 1].X - Z.FRoute[I].X) + Sqr(Z.FRoute[I + 1].Y - Z.FRoute[I].Y));
        Last := High(Z.FRoute);
        Result := Result + Sqrt(Sqr(X1 - Z.FRoute[Last].X) + Sqr(Y1 - Z.FRoute[Last].Y));
      end
      else
        Result := -1;
    end;
  end
  else
    Result := -1;
end;

procedure TXTopology.Sub_007E38C4;
var
  I: LongInt;
begin
  for I := 0 to High(FZones) do
  begin
    SetLength(FZones[I].FRoute, 0);
    SetLength(FZones[I].FAlternative, 0);
  end;
end;

procedure TXTopology.Sub_007E3920(const AFileName: AnsiString);
var
  S: TStream;
begin
  S := Sub_004C32FC(AFileName, $FFFF, False);
  try
    Sub_007E3970(S);
  finally
    S.Free;
  end;
end;

procedure TXTopology.Sub_007E3970(Stream: TStream);
var
  I, J, N, PlayerID, ObjectID, Version: LongInt;
  Group: TXGroup;
  NameBits: LongInt;
begin
  if Stream <> nil then
  begin
    Stream.Write(FWidth, 4);
    Stream.Write(FHeight, 4);
    Stream.Write(FZoneSize, 4);
    Stream.Write(FMaxRadius, 4);
    Stream.Write(FOwner, 4);
    Stream.Write(FOtherValue, 4);
    Stream.Write(FMode, 4);
    Stream.Write(FOtherIndex, 4);
    Stream.Write(FMaskMode, 4);
    Stream.Write(FMaskCount, 4);
    Stream.Write(FHopRadius, 4);
    N := FWorkA.Count;
    Stream.Write(N, 4);
    for I := 0 to N - 1 do
    begin
      ObjectID := ObjAt(FWorkA, I).UniqueID;
      Stream.Write(ObjectID, 4);
    end;
    N := FWorkB.Count;
    Stream.Write(N, 4);
    for I := 0 to N - 1 do
    begin
      Group := TXGroup(FWorkB.Items[I]);
      PlayerID := TXPlayer(Group.GetPlayer).Sub_0078E2B0;
      Stream.Write(PlayerID, 4);
      { PORT: 32-bit on disk. The original writes the raw AnsiString pointer of the group name (+$0C), not the
        characters; the value only means something to the process that wrote it. }
      NameBits := LongInt(PtrUInt(Pointer(Group.Name)));
      Stream.Write(NameBits, 4);
    end;
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        N := FZoneMap[I, J];
        Stream.Write(N, 4);
      end;
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        N := FPathMap[I, J];
        Stream.Write(N, 4);
      end;
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        N := FCells[I, J].ZoneIndex;
        Stream.Write(N, 4);
        N := FCells[I, J].PathIndex;
        Stream.Write(N, 4);
      end;
    N := High(FZones) + 1;
    Stream.Write(N, 4);
    for I := 0 to N - 1 do
      FZones[I].Sub_007DA414(Stream);
    Version := 0;
    Stream.Write(Version, 4);
  end;
end;

procedure TXTopology.Sub_007E3C94(const AFileName: AnsiString);
var
  S: TStream;
begin
  if Sub_004C3618(AFileName) then
  begin
    S := nil;
    try
      S := Sub_004C32FC(AFileName, $20, False);
      Sub_007E3CF4(S);
    finally
      S.Free;
    end;
  end;
end;

procedure TXTopology.Sub_007E3CF4(Stream: TStream);
var
  I, J, N, PlayerID, ObjectID, Version: LongInt;
  NameBits: LongInt;
  Obj: TObject;
  Group: TXGroup;
  Players: TXPlayers;
begin
  if Stream <> nil then
  begin
    Stream.Read(FWidth, 4);
    Stream.Read(FHeight, 4);
    Stream.Read(FZoneSize, 4);
    Stream.Read(FMaxRadius, 4);
    Stream.Read(FOwner, 4);
    Stream.Read(FOtherValue, 4);
    Stream.Read(FMode, 4);
    Stream.Read(FOtherIndex, 4);
    Stream.Read(FMaskMode, 4);
    Stream.Read(FMaskCount, 4);
    Stream.Read(FHopRadius, 4);
    Stream.Read(N, 4);
    FWorkA.Clear;
    for I := 0 to N - 1 do
    begin
      Stream.Read(ObjectID, 4);
      Obj := GamePlayers.Sub_0078FA24(ObjectID);
      if Obj <> nil then
        FWorkA.Add(Obj);
    end;
    Stream.Read(N, 4);
    FWorkB.Clear;
    for I := 0 to N - 1 do
    begin
      Stream.Read(PlayerID, 4);
      Stream.Read(NameBits, 4);   { PORT: 32-bit on disk (raw AnsiString pointer, see Sub_007E3970) }
      Players := GamePlayers;
      if (PlayerID >= 0) and (PlayerID < Players.Sub_0078FFF4) then
      begin
        {$IFDEF CPU32}
        Group := TXGroup(TXGroups(Players.Sub_0078F8E4(PlayerID).FGroups).Sub_007C0104(PAnsiString(@NameBits)^));
        {$ELSE}
        Group := nil;   { PORT: a 32-bit string pointer cannot be followed in a 64-bit process }
        {$ENDIF}
        if Group <> nil then
          FWorkB.Add(Group);
      end;
    end;
    SetLength(FZoneMap, FWidth, FHeight);
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        Stream.Read(N, 4);
        FZoneMap[I, J] := N;
      end;
    SetLength(FPathMap, FWidth, FHeight);
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        Stream.Read(N, 4);
        FPathMap[I, J] := N;
      end;
    SetLength(FCells, FWidth, FHeight);
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        Stream.Read(N, 4);
        FCells[I, J].ZoneIndex := N;
        Stream.Read(N, 4);
        FCells[I, J].PathIndex := N;
      end;
    Stream.Read(N, 4);
    SetLength(FZones, N);
    for I := 0 to N - 1 do
      FZones[I].Sub_007DA868(Stream);
    Stream.Read(Version, 4);
  end;
end;

initialization
  InitCriticalSection(MarkLock);
end.
