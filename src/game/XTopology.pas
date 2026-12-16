unit XTopology;

interface

uses Classes, OSWPersistentClasses, OSWVectorLists, XCollisionMask;

type
  TXTopology = class;

  TXConnection = record // @size $08
    Zone: Integer; // @offset $00
    Distance: Integer; // @offset $04
  end;

  TXTopTrackPoint = record // @size $10
    X: Single; // @offset $00
    Y: Single; // @offset $04
    Index: Integer; // @offset $08
    Flags: Byte; // @offset $0C
  end;

  TXTopTrackPoints = array of TXTopTrackPoint;

  TXNeighbour = record // @size $1C
    Zone: Integer; // @offset $00
    Direct: Boolean; // @offset $04
    SourceColumn: Integer; // @offset $08
    SourceRow: Integer; // @offset $0C
    TargetColumn: Integer; // @offset $10
    TargetRow: Integer; // @offset $14
    Points: TXTopTrackPoints; // @offset $18
  end;

  TXBypassInfo = record // @size $08
    First: Integer; // @offset $00
    Second: Integer; // @offset $04
  end;


  TXTopZone = class(TObject) // @size $64
  public
    FIndex: Integer; // @offset $04
    FCellCount: Integer; // @offset $08
    FSeedX: Single; // @offset $0C
    FSeedY: Single; // @offset $10
    FCenterX: Single; // @offset $14
    FCenterY: Single; // @offset $18
    FPathObjectCount: Integer; // @offset $1C
    FArea: Integer; // @offset $20
    FDistance: Single; // @offset $24
    FPrevious: Integer; // @offset $28
    FBlocked: Boolean; // @offset $2C
    FNeedPath: Boolean; // @offset $2D
    FVisited: Boolean; // @offset $2E
    FChecked: Boolean; // @offset $2F
    FRegionBorder: Boolean; // @offset $30
    FZoneFlags: Byte; // @offset $31
    FPathFlags: Byte; // @offset $32
    FWeight: Single; // @offset $34
    FMinI: Integer; // @offset $38
    FMaxI: Integer; // @offset $3C
    FMinJ: Integer; // @offset $40
    FMaxJ: Integer; // @offset $44
    FBuffer: Pointer; // @offset $48
    FRegion: Integer; // @offset $4C
    FOwner: TXTopology; // @offset $50
    FNeighbours: array of TXNeighbour; // @offset $54
    FConnections: array of TXConnection; // @offset $58
    FTrackPoints: TXTopTrackPoints; // @offset $5C
    FExitPoints: TXTopTrackPoints; // @offset $60
    procedure SaveToBinStream(Stream: TStream); // @addr $7DA414
    procedure LoadFromBinStream(Stream: TStream); // @addr $7DA868
    constructor Create(Owner: TXTopology); // @addr $7D9FC4
    destructor Destroy; override; // @addr $7DA104
    procedure AddNeighbour(ZoneIndex, FromColumn, FromRow, ToColumn, ToRow: Integer); // @addr $7DA198
    function GetLinkIndex(ZoneIndex: Integer): Integer; // @addr $7DA334
    function CheckTrace(ZoneIndex: Integer): Boolean; // @addr $7DA370
    procedure ResetExtents(var MinI, MinJ, MaxI, MaxJ: Integer); // @addr $7DA3B4
  end;

  {$M+}
  TXTopology = class(TObject) // @size $54
  public
    FWidth: Integer; // @offset $04
    FHeight: Integer; // @offset $08
    FZoneSize: Integer; // @offset $0C
    FMaxZoneSize: Integer; // @offset $10
    FWorld: TObject; // @offset $14
    FTopologyPriority: Integer; // @offset $18
    FPathPriority: Integer; // @offset $1C
    FTopologyQTIndex: Integer; // @offset $20
    FPathQTIndex: Integer; // @offset $24
    FPosSearchRadius: Integer; // @offset $28
    FBufferSize: Integer; // @offset $2C
    FConnectionRadius: Integer; // @offset $30
    FMaxBypassIndex: Integer; // @offset $34
    FPathGameObjects: TPersistentObjectList; // @offset $38
    FPathGroups: TPersistentObjectList; // @offset $3C
    FRegionQueue: TIntegerList; // @offset $40
    FZoneIndex: array of array of Integer; // @offset $44
    FRoutingIndex: array of array of Integer; // @offset $48
    FZones: array of TXTopZone; // @offset $4C
    FZonePairs: array of array of TXBypassInfo; // @offset $50
    procedure SetTopologyPriority(val: Integer); // @addr $7DB0D0
    procedure SetPathPriority(val: Integer); // @addr $7DB0F8
    procedure SetBufferSize(val: Integer); // @addr $7DB120
    procedure SetConnectionRadius(val: Integer); // @addr $7DB17C
    procedure ClearPathGameObjects; // @addr $7DC630
    procedure ClearPathGroups; // @addr $7DC660
    procedure BuildTopology; // @addr $7DCBC0
    procedure UpdateTopology(MinI, MinJ, MaxI, MaxJ: Integer); // @addr $7DE2C0
    procedure GetPath; overload; // @addr $7E0D7C
    procedure GetPath(Level, Priority: Integer; Comparison: TXCollisionTestPriorityOption); overload; // @addr $7E0D8C @identity BuildObjectPaths
    procedure FreePathData; // @addr $7E38C4
    function GetPositionInRegion(X, Y: Single; Region, SearchRadius: Integer;
      var NearestX, NearestY: Single): Boolean; // @addr $7DC8E0
    function GetGraphDistance(stind, endind, maxdist: Integer): Integer; // @addr $7E34DC
    function GetPathDistance(stx, sty, endx, endy: Single; birregular: Boolean): Single; // @addr $7E3680
    procedure SaveToBinFile(const filename: AnsiString); // @addr $7E3920
    procedure LoadFromBinFile(const filename: AnsiString); // @addr $7E3C94
    procedure BuildConnections(Refresh: Boolean); // @addr $7DDE58
    procedure FindUncollidedPositions(Level: Integer); // @addr $7DE030
    procedure AddPathGameObject(Value: TObject); // @addr $7DC60C
    procedure AddPathGroup(Value: TObject); // @addr $7DC63C
    function GetCollisionInterface: TXCollisionInterface; // @addr $7DB0C0
    procedure SetSize(NewWidth, NewHeight: Integer); // @addr $7DB364
    procedure SetTopZonesMap(Row, Column, Value: Integer); // @addr $7DAFF8
    procedure SetTopDistMap(Row, Column, Value: Integer); // @addr $7DB07C
    function GetTopDistMap(Row, Column: Integer): Integer; // @addr $7DB03C
    procedure SaveToBinStream(Stream: TStream); // @addr $7E3970
    procedure LoadFromBinStream(Stream: TStream); // @addr $7E3CF4
    constructor Create(World: TObject; NewWidth, NewHeight: Integer); // @addr $7DAD44
    destructor Destroy; override; // @addr $7DAEF0
    function GetTopZonesMap(Row, Column: Integer): Integer; // @addr $7DAFB8
    function CheckIndicesRange(Row, Column: Integer): Boolean; // @addr $7DB18C
    function CheckCollision(Row, Column: Integer): Boolean; // @addr $7DB1C4
    function CheckCollisionExt(X, Y: Single): Boolean; // @addr $7DB1E4
    function TraceLine(Level: Integer; StartX, StartY, EndX, EndY: Single): Boolean; overload; // @addr $7DB414
    function TraceLine(Level: Integer; StartX, StartY, EndX, EndY: Single;
      var PreviousX, PreviousY, HitX, HitY: Single): Boolean; overload; // @addr $7DB468 @identity TraceLevel
    procedure MinimizeTrackPoints(var Points: TXTopTrackPoints); // @addr $7DB4DC
    procedure SmoothTrackPoints(var Points: TXTopTrackPoints; Level: Integer; Compact: Boolean); // @addr $7DB5E4
    function AvoidIrregularCollision(var Points: TXTopTrackPoints; Level: Integer): Boolean; // @addr $7DB9C8
    function GetPathAroundCollision(StartX, StartY, EndX, EndY: Single;
      var Points: TXTopTrackPoints): Boolean; // @addr $7DFE14
    function AddTopZone(X, Y: Single): TXTopZone; // @addr $7DC5AC
    procedure GetZoneCenterWavePath(Source, Target: Integer; var Points: TXTopTrackPoints); // @addr $7DEBE4
    procedure GetPathToZoneCenter(StartI, StartJ, ZoneIndex: Integer; var Points: TXTopTrackPoints); // @addr $7E028C
    function GetDeikstraPath(Destination: Integer; StopAtFirst: Boolean): Integer; overload; // @addr $7E04C4
    function GetDeikstraPath(Destination, Source: Integer): Boolean; overload; // @addr $7E0810 @identity CanBuildZonePath
    procedure FindNeighbours(MinI, MinJ, MaxI, MaxJ: Integer); // @addr $7DDBF0
    procedure BuildMainZones(MinI, MinJ, MaxI, MaxJ: Integer); // @addr $7DCDF0
    procedure BuildAdditionalZones(MinI, MinJ, MaxI, MaxJ: Integer); // @addr $7DD27C
    procedure ShiftZoneCenters(MinI, MinJ, MaxI, MaxJ: Single); // @addr $7DD574
    procedure UpdateZonesExtents(MinI, MinJ, MaxI, MaxJ: Integer); // @addr $7DC66C
    procedure FindAllNeighbours; // @addr $7DDD78
    procedure CalculateRegions; // @addr $7DC710
    function GetGraphWavePath(Destination: Integer; IncludeConnectionPaths: Boolean): Boolean; // @addr $7E0854
  published
    property Width: Integer read FWidth write FWidth;
    property Height: Integer read FHeight write FHeight;
    property ZoneSize: Integer read FZoneSize write FZoneSize;
    property MaxZoneSize: Integer read FMaxZoneSize write FMaxZoneSize;
    property World: TObject read FWorld write FWorld;
    property TopologyPriority: Integer read FTopologyPriority write SetTopologyPriority;
    property PathPriority: Integer read FPathPriority write SetPathPriority;
    property DefCollisionInterface: TXCollisionInterface read GetCollisionInterface;
    property TopologyQTIndex: Integer read FTopologyQTIndex write FTopologyQTIndex;
    property PathQTIndex: Integer read FPathQTIndex write FPathQTIndex;
    property PosSearchRadius: Integer read FPosSearchRadius write FPosSearchRadius;
    property BufferSize: Integer read FBufferSize write SetBufferSize;
    property ConnectionRadius: Integer read FConnectionRadius write SetConnectionRadius;
    property MaxBypassIndex: Integer read FMaxBypassIndex write FMaxBypassIndex;
  end;
  {$M-}

implementation

uses XWorld, XProject, XGameObject, XGroup, XPlayer, OSWGeometry, Math, XMath, OSWApplicationFileIO, XMisc;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

{ @routine $7D9FC4 TXTopZone_Create }
constructor TXTopZone.Create(Owner: TXTopology);
begin
  FSeedX := 0;
  FSeedY := 0;
  FCellCount := 0;
  FCenterX := 0;
  FCenterY := 0;
  FPathObjectCount := 0;
  FArea := 0;
  FDistance := 0;
  FPrevious := -1;
  FBlocked := False;
  FNeedPath := False;
  FVisited := False;
  FChecked := False;
  FRegionBorder := False;
  FZoneFlags := 0;
  FPathFlags := 0;
  FWeight := 0;
  FOwner := Owner;
  FMinI := High(Integer);
  FMaxI := -High(Integer);
  FMinJ := High(Integer);
  FMaxJ := -High(Integer);
  if Assigned(FOwner) and (FOwner.FBufferSize > 0) then
  begin
    GetMem(FBuffer, FOwner.FBufferSize);
    if Assigned(FBuffer) then
      FillChar(FBuffer^, FOwner.FBufferSize, 0);
  end
  else
    FBuffer := nil;
  FRegion := -1;
  SetLength(FNeighbours, 0);
  SetLength(FConnections, 0);
  SetLength(FTrackPoints, 0);
  SetLength(FExitPoints, 0);
end;
{ @end $7D9FC4 }

{ @routine $7DA104 TXTopZone_Destroy }
destructor TXTopZone.Destroy;
begin
  if Assigned(FBuffer) then
  begin
    FreeMem(FBuffer);
    FBuffer := nil;
  end;
  SetLength(FExitPoints, 0);
  SetLength(FTrackPoints, 0);
  SetLength(FConnections, 0);
  SetLength(FNeighbours, 0);
  inherited Destroy;
end;
{ @end $7DA104 }

{ @routine $7DA198 TXTopZone_AddNeighbour }
procedure TXTopZone.AddNeighbour(ZoneIndex, FromColumn, FromRow, ToColumn, ToRow: Integer);
var
  StartX, StartY, FinishX, FinishY: Single;
  Index, BestCost, BestIndex, NewIndex: Integer;
begin
  if not Assigned(FOwner) or not IsInRangeI(ZoneIndex, 0, High(FOwner.FZones)) or
     not Assigned(FOwner.FZones[ZoneIndex]) then
    Exit;
  BestCost := -1;
  BestIndex := -1;
  for Index := Low(FNeighbours) to High(FNeighbours) do
    with FNeighbours[Index] do
      if Zone = ZoneIndex then
      begin
        BestIndex := Index;
        BestCost := FOwner.GetTopDistMap(SourceColumn, SourceRow) +
                    FOwner.GetTopDistMap(TargetColumn, TargetRow);
        Break;
      end;
  if BestIndex < 0 then
  begin
    NewIndex := High(FNeighbours) + 1;
    SetLength(FNeighbours, NewIndex + 1);
    StartX := FCenterX;
    StartY := FCenterY;
    FinishX := FOwner.FZones[ZoneIndex].FCenterX;
    FinishY := FOwner.FZones[ZoneIndex].FCenterY;
    FNeighbours[NewIndex].Zone := ZoneIndex;
    FNeighbours[NewIndex].Direct := FOwner.TraceLine(FOwner.FTopologyQTIndex, StartX, StartY, FinishX, FinishY);
    FNeighbours[NewIndex].SourceColumn := FromColumn;
    FNeighbours[NewIndex].SourceRow := FromRow;
    FNeighbours[NewIndex].TargetColumn := ToColumn;
    FNeighbours[NewIndex].TargetRow := ToRow;
    SetLength(FNeighbours[NewIndex].Points, 0);
  end
  else if FOwner.GetTopDistMap(FromColumn, FromRow) +
          FOwner.GetTopDistMap(ToColumn, ToRow) < BestCost then
  begin
    with FNeighbours[BestIndex] do
    begin
      SourceColumn := FromColumn;
      SourceRow := FromRow;
      TargetColumn := ToColumn;
      TargetRow := ToRow;
    end;
  end;
end;
{ @end $7DA198 }

{ @routine $7DA334 TXTopZone_GetLinkIndex }
function TXTopZone.GetLinkIndex(ZoneIndex: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := Low(FNeighbours) to High(FNeighbours) do
    if FNeighbours[I].Zone = ZoneIndex then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $7DA334 }

{ @routine $7DA370 TXTopZone_CheckTrace }
function TXTopZone.CheckTrace(ZoneIndex: Integer): Boolean;
var
  Index: Integer;
begin
  Result := False;
  for Index := Low(FNeighbours) to High(FNeighbours) do
    if ZoneIndex = FNeighbours[Index].Zone then
    begin
      Result := FNeighbours[Index].Direct;
      Break;
    end;
end;
{ @end $7DA370 }

{ @routine $7DA3B4 TXTopZone_ResetExtents }
procedure TXTopZone.ResetExtents(var MinI, MinJ, MaxI, MaxJ: Integer);
begin
  if MinI > FMinI then MinI := FMinI;
  if MinJ > FMinJ then MinJ := FMinJ;
  if MaxI < FMaxI then MaxI := FMaxI;
  if MaxJ < FMaxJ then MaxJ := FMaxJ;
  FMinI := High(Integer);
  FMaxI := -High(Integer);
  FMinJ := High(Integer);
  FMaxJ := -High(Integer);
end;
{ @end $7DA3B4 }

{ @routine $7DA414 TXTopZone_SaveToBinStream }
procedure TXTopZone.SaveToBinStream(Stream: TStream);
var
  Index, PointIndex: Integer;
  Count, PointCount, Version: Integer;
begin
  if Assigned(Stream) then
  begin
    Stream.Write(FIndex, SizeOf(FIndex));
    Stream.Write(FCellCount, SizeOf(FCellCount));
    Stream.Write(FSeedX, SizeOf(FSeedX));
    Stream.Write(FSeedY, SizeOf(FSeedY));
    Stream.Write(FCenterX, SizeOf(FCenterX));
    Stream.Write(FCenterY, SizeOf(FCenterY));
    Stream.Write(FPathObjectCount, SizeOf(FPathObjectCount));
    Stream.Write(FArea, SizeOf(FArea));
    Stream.Write(FIndex, SizeOf(FIndex));
    Stream.Write(FDistance, SizeOf(FDistance));
    Stream.Write(FPrevious, SizeOf(FPrevious));
    Stream.Write(FBlocked, SizeOf(FBlocked));
    Stream.Write(FNeedPath, SizeOf(FNeedPath));
    Stream.Write(FVisited, SizeOf(FVisited));
    Stream.Write(FChecked, SizeOf(FChecked));
    Stream.Write(FRegionBorder, SizeOf(FRegionBorder));
    Stream.Write(FZoneFlags, SizeOf(FZoneFlags));
    Stream.Write(FPathFlags, SizeOf(FPathFlags));
    Stream.Write(FWeight, SizeOf(FWeight));
    Count := High(FNeighbours) + 1;
    Stream.Write(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
      with FNeighbours[Index] do
      begin
        Stream.Write(Zone, SizeOf(Zone));
        Stream.Write(Direct, SizeOf(Direct));
        Stream.Write(SourceColumn, SizeOf(SourceColumn));
        Stream.Write(SourceRow, SizeOf(SourceRow));
        Stream.Write(TargetColumn, SizeOf(TargetColumn));
        Stream.Write(TargetRow, SizeOf(TargetRow));
        PointCount := High(Points) + 1;
        Stream.Write(PointCount, SizeOf(PointCount));
        for PointIndex := 0 to PointCount - 1 do
          with Points[PointIndex] do
          begin
            Stream.Write(X, SizeOf(X));
            Stream.Write(Y, SizeOf(Y));
            Stream.Write(Index, SizeOf(Index));
            Stream.Write(Flags, SizeOf(Flags));
          end;
      end;
    Count := High(FConnections) + 1;
    Stream.Write(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
      with FConnections[Index] do
      begin
        Stream.Write(Zone, SizeOf(Zone));
        Stream.Write(Distance, SizeOf(Distance));
      end;
    Count := High(FTrackPoints) + 1;
    Stream.Write(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
      with FTrackPoints[Index] do
      begin
        Stream.Write(X, SizeOf(X));
        Stream.Write(Y, SizeOf(Y));
        Stream.Write(Index, SizeOf(Index));
        Stream.Write(Flags, SizeOf(Flags));
      end;
    Count := High(FExitPoints) + 1;
    Stream.Write(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
      with FExitPoints[Index] do
      begin
        Stream.Write(X, SizeOf(X));
        Stream.Write(Y, SizeOf(Y));
        Stream.Write(Index, SizeOf(Index));
        Stream.Write(Flags, SizeOf(Flags));
      end;
    Version := 1;
    Stream.Write(Version, SizeOf(Version));
    Stream.Write(FRegion, SizeOf(FRegion))
  end;
end;
{ @end $7DA414 }

{ @routine $7DA868 TXTopZone_LoadFromBinStream }
procedure TXTopZone.LoadFromBinStream(Stream: TStream);
var
  Index, PointIndex: Integer;
  Count, PointCount, Version: Integer;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(FIndex, SizeOf(FIndex));
    Stream.Read(FCellCount, SizeOf(FCellCount));
    Stream.Read(FSeedX, SizeOf(FSeedX));
    Stream.Read(FSeedY, SizeOf(FSeedY));
    Stream.Read(FCenterX, SizeOf(FCenterX));
    Stream.Read(FCenterY, SizeOf(FCenterY));
    Stream.Read(FPathObjectCount, SizeOf(FPathObjectCount));
    Stream.Read(FArea, SizeOf(FArea));
    Stream.Read(FIndex, SizeOf(FIndex));
    Stream.Read(FDistance, SizeOf(FDistance));
    Stream.Read(FPrevious, SizeOf(FPrevious));
    Stream.Read(FBlocked, SizeOf(FBlocked));
    Stream.Read(FNeedPath, SizeOf(FNeedPath));
    Stream.Read(FVisited, SizeOf(FVisited));
    Stream.Read(FChecked, SizeOf(FChecked));
    Stream.Read(FRegionBorder, SizeOf(FRegionBorder));
    Stream.Read(FZoneFlags, SizeOf(FZoneFlags));
    Stream.Read(FPathFlags, SizeOf(FPathFlags));
    Stream.Read(FWeight, SizeOf(FWeight));
    if Assigned(FOwner) and (FOwner.FBufferSize > 0) then
    begin
      ReallocMem(FBuffer, FOwner.FBufferSize);
      if Assigned(FBuffer) then
        FillChar(FBuffer^, FOwner.FBufferSize, 0);
    end
    else
    begin
      if Assigned(FBuffer) then
        FreeMem(FBuffer);
      FBuffer := nil;
    end;
    Stream.Read(Count, SizeOf(Count));
    if Count < 0 then Count := 0;
    SetLength(FNeighbours, Count);
    for Index := 0 to Count - 1 do
      with FNeighbours[Index] do
      begin
        Stream.Read(Zone, SizeOf(Zone));
        Stream.Read(Direct, SizeOf(Direct));
        Stream.Read(SourceColumn, SizeOf(SourceColumn));
        Stream.Read(SourceRow, SizeOf(SourceRow));
        Stream.Read(TargetColumn, SizeOf(TargetColumn));
        Stream.Read(TargetRow, SizeOf(TargetRow));
        Stream.Read(PointCount, SizeOf(PointCount));
        if PointCount < 0 then PointCount := 0;
        SetLength(Points, PointCount);
        for PointIndex := 0 to PointCount - 1 do
          with Points[PointIndex] do
          begin
            Stream.Read(X, SizeOf(X));
            Stream.Read(Y, SizeOf(Y));
            Stream.Read(Index, SizeOf(Index));
            Stream.Read(Flags, SizeOf(Flags));
          end;
      end;
    Stream.Read(Count, SizeOf(Count));
    if Count < 0 then Count := 0;
    SetLength(FConnections, Count);
    for Index := 0 to Count - 1 do
      with FConnections[Index] do
      begin
        Stream.Read(Zone, SizeOf(Zone));
        Stream.Read(Distance, SizeOf(Distance));
      end;
    Stream.Read(Count, SizeOf(Count));
    if Count < 0 then Count := 0;
    SetLength(FTrackPoints, Count);
    for Index := 0 to Count - 1 do
      with FTrackPoints[Index] do
      begin
        Stream.Read(X, SizeOf(X));
        Stream.Read(Y, SizeOf(Y));
        Stream.Read(Index, SizeOf(Index));
        Stream.Read(Flags, SizeOf(Flags));
      end;
    Stream.Read(Count, SizeOf(Count));
    if Count < 0 then Count := 0;
    SetLength(FExitPoints, Count);
    for Index := 0 to Count - 1 do
      with FExitPoints[Index] do
      begin
        Stream.Read(X, SizeOf(X));
        Stream.Read(Y, SizeOf(Y));
        Stream.Read(Index, SizeOf(Index));
        Stream.Read(Flags, SizeOf(Flags));
      end;
    Stream.Read(Version, SizeOf(Version));
    if Version >= 1 then
      Stream.Read(FRegion, SizeOf(FRegion))
  end;
end;
{ @end $7DA868 }

{ @routine $7DAD44 TXTopology_Create }
constructor TXTopology.Create(World: TObject; NewWidth, NewHeight: Integer);
begin
  FZoneSize := 15;
  FMaxZoneSize := 15;
  FWorld := nil;
  FTopologyPriority := 90;
  FPathPriority := 70;
  FTopologyQTIndex := -1;
  FPathQTIndex := -1;
  FPosSearchRadius := 7;
  FBufferSize := 0;
  FConnectionRadius := 0;
  FMaxBypassIndex := -1;
  SetSize(NewWidth, NewHeight);
  SetLength(FZones, 0);
  FPathGameObjects := TPersistentObjectList.Create;
  FPathGroups := TPersistentObjectList.Create;
  FRegionQueue := TIntegerList.Create;
  FRegionQueue.ReleaseOnClear := False;
  if World is TXWorld then
  begin
    FWorld := World;
    TXWorld(FWorld).AddQuadTree(FTopologyPriority, ctpoGreater);
    TXWorld(FWorld).AddQuadTree(FPathPriority, ctpoGreater);
    FTopologyQTIndex := 0;
    FPathQTIndex := 1;
  end;
end;
{ @end $7DAD44 }

{ @routine $7DAEF0 TXTopology_Destroy }
destructor TXTopology.Destroy;
var
  Index: Integer;
begin
  FRegionQueue.Free;
  FPathGroups.Free;
  FPathGameObjects.Free;
  SetLength(FZoneIndex, 0, 0);
  SetLength(FRoutingIndex, 0, 0);
  SetLength(FZonePairs, 0, 0);
  for Index := High(FZones) downto 0 do
    FZones[Index].Free;
  SetLength(FZones, 0);
  inherited Destroy;
end;
{ @end $7DAEF0 }

{ @routine $7DAFB8 TXTopology_GetTopZonesMap }
function TXTopology.GetTopZonesMap(Row, Column: Integer): Integer;
begin
  if (Row >= 0) and (Row <= High(FZoneIndex)) and
     (Column >= 0) and (Column <= High(FZoneIndex[Row])) then
    Result := FZoneIndex[Row, Column]
  else
    Result := -1;
end;
{ @end $7DAFB8 }

{ @routine $7DAFF8 TXTopology_SetTopZonesMap }
procedure TXTopology.SetTopZonesMap(Row, Column, Value: Integer);
begin
  if (Row >= 0) and (Row <= High(FZoneIndex)) and
     (Column >= 0) and (Column <= High(FZoneIndex[Row])) then
    FZoneIndex[Row, Column] := Value;
end;
{ @end $7DAFF8 }

{ @routine $7DB03C TXTopology_GetTopDistMap }
function TXTopology.GetTopDistMap(Row, Column: Integer): Integer;
begin
  if (Row >= 0) and (Row <= High(FRoutingIndex)) and
     (Column >= 0) and (Column <= High(FRoutingIndex[Row])) then
    Result := FRoutingIndex[Row, Column]
  else
    Result := -1;
end;
{ @end $7DB03C }

{ @routine $7DB07C TXTopology_SetTopDistMap }
procedure TXTopology.SetTopDistMap(Row, Column, Value: Integer);
begin
  if (Row >= 0) and (Row <= High(FRoutingIndex)) and
     (Column >= 0) and (Column <= High(FRoutingIndex[Row])) then
    FRoutingIndex[Row, Column] := Value;
end;
{ @end $7DB07C }

{ @routine $7DB0C0 TXTopology_GetCollisionInterface }
function TXTopology.GetCollisionInterface: TXCollisionInterface;
begin
  if Assigned(FWorld) then
    Result := TXWorld(FWorld).FPriorityProbe
  else
    Result := nil;
end;
{ @end $7DB0C0 }

{ @routine $7DB0D0 TXTopology_SetTopologyPriority }
procedure TXTopology.SetTopologyPriority(val: Integer);
begin
  if Assigned(FWorld) then
    with TXWorld(FWorld) do
    begin
      FTopologyPriority := val;
      if (FTopologyQTIndex >= 0) and (FTopologyQTIndex <= High(FPriorityLevels)) then
      begin
        FPriorityLevels[FTopologyQTIndex].Priority := val;
        RecalcQuadTree(FTopologyQTIndex);
      end;
    end;
end;
{ @end $7DB0D0 }

{ @routine $7DB0F8 TXTopology_SetPathPriority }
procedure TXTopology.SetPathPriority(val: Integer);
begin
  if Assigned(FWorld) then
    with TXWorld(FWorld) do
    begin
      FPathPriority := val;
      if (FPathQTIndex >= 0) and (FPathQTIndex <= High(FPriorityLevels)) then
      begin
        FPriorityLevels[FPathQTIndex].Priority := val;
        RecalcQuadTree(FPathQTIndex);
      end;
    end;
end;
{ @end $7DB0F8 }

{ @routine $7DB120 TXTopology_SetBufferSize }
procedure TXTopology.SetBufferSize(val: Integer);
var
  Index, OldSize: Integer;
  WasNil: Boolean;
begin
  if val < 0 then
    val := 0;
  if val <> FBufferSize then
  begin
    OldSize := FBufferSize;
    if OldSize < 0 then
      OldSize := 0;
    for Index := Low(FZones) to High(FZones) do
    begin
      if not Assigned(FZones[Index]) then
        Continue;
      WasNil := FZones[Index].FBuffer = nil;
      ReallocMem(FZones[Index].FBuffer, val);
      if (val > 0) and Assigned(FZones[Index].FBuffer) then
      begin
        if WasNil then
          FillChar(FZones[Index].FBuffer^, val, 0)
        else if val > OldSize then
          FillChar(PByte(PtrUInt(FZones[Index].FBuffer) + PtrUInt(OldSize))^, val - OldSize, 0);
      end;
    end;
    FBufferSize := val;
  end;
end;
{ @end $7DB120 }

{ @routine $7DB17C TXTopology_SetConnectionRadius }
procedure TXTopology.SetConnectionRadius(val: Integer);
begin
  if val < 0 then
    val := 0;
  if val <> FConnectionRadius then
  begin
    FConnectionRadius := val;
    BuildConnections(True);
  end;
end;
{ @end $7DB17C }

{ @routine $7DB18C TXTopology_CheckIndicesRange }
function TXTopology.CheckIndicesRange(Row, Column: Integer): Boolean;
begin
  Result := InRange(Row, 0, FWidth - 1) and InRange(Column, 0, FHeight - 1);
end;
{ @end $7DB18C }

{ @routine $7DB1C4 TXTopology_CheckCollision }
function TXTopology.CheckCollision(Row, Column: Integer): Boolean;
begin
  if Assigned(FWorld) and Assigned(TXWorld(FWorld).FPriorityProbe) then
    Result := not TXWorld(FWorld).FPriorityProbe.TestMaskWithWorld(Row, Column)
  else
    Result := False;
end;
{ @end $7DB1C4 }

{ @routine $7DB1E4 TXTopology_CheckCollisionExt }
function TXTopology.CheckCollisionExt(X, Y: Single): Boolean;
var
  GridX, GridY: Single;
  CellX, CellY, I, J: Integer;
begin
  if not Assigned(FWorld) or not Assigned(TXWorld(FWorld).FPriorityProbe) then
  begin
    Result := False;
    Exit;
  end;
  GridX := 2 * X + TXWorld(FWorld).Width / 2;
  GridY := 2 * Y + TXWorld(FWorld).Height / 2;
  CellX := Math.Floor(GridX);
  CellY := Math.Floor(GridY);
  if Abs(GridX - CellX) < 1e-6 then
  begin
    if Abs(GridY - CellY) < 1e-6 then
    begin
      Result := True;
      for I := -1 to 0 do
        for J := -1 to 0 do
        begin
          Result := Result and not TXWorld(FWorld).FPriorityProbe.TestMaskWithWorld(CellX, CellY);
          if not Result then
            Exit;
        end;
    end
    else
      Result := not (TXWorld(FWorld).FPriorityProbe.TestMaskWithWorld(CellY, CellY) or
        TXWorld(FWorld).FPriorityProbe.TestMaskWithWorld(CellX - 1, CellY));
  end
  else if Abs(GridY - CellY) < 1e-6 then
    Result := not (TXWorld(FWorld).FPriorityProbe.TestMaskWithWorld(CellY, CellY) or
      TXWorld(FWorld).FPriorityProbe.TestMaskWithWorld(CellX, CellY - 1))
  else
    Result := not TXWorld(FWorld).FPriorityProbe.TestMaskWithWorld(CellX, CellY);
end;
{ @end $7DB1E4 }

{ @routine $7DB364 TXTopology_SetSize }
procedure TXTopology.SetSize(NewWidth, NewHeight: Integer);
var
  Row: Integer;
begin
  if NewWidth < 0 then NewWidth := 0;
  if NewHeight < 0 then NewHeight := 0;
  FWidth := NewWidth;
  FHeight := NewHeight;
  SetLength(FZoneIndex, NewWidth, NewHeight);
  SetLength(FRoutingIndex, NewWidth, NewHeight);
  SetLength(FZonePairs, NewWidth, NewHeight);
  if FHeight > 0 then
    for Row := 0 to FWidth - 1 do
    begin
      FillChar(FZoneIndex[Row][0], FHeight * SizeOf(Integer), $FF);
      FillChar(FRoutingIndex[Row][0], FHeight * SizeOf(Integer), $FF);
      FillChar(FZonePairs[Row][0], FHeight * SizeOf(TXBypassInfo), $FF);
    end;
end;
{ @end $7DB364 }

{ @routine $7DB414 TXTopology_TraceLine }
function TXTopology.TraceLine(Level: Integer; StartX, StartY, EndX, EndY: Single): Boolean;
var
  Start, Finish, Previous, Hit: TAffineVector;
begin
  if not Assigned(FWorld) or not Assigned(TXWorld(FWorld).FPriorityProbe) then
  begin
    Result := False;
    Exit;
  end;
  Start := AffineVectorMake(StartX, 0, StartY);
  Finish := AffineVectorMake(EndX, 0, EndY);
  Result := TXWorld(FWorld).FPriorityProbe.TraceLineQuadTree(
    Level, Start, Finish, False, Previous, Hit);
end;
{ @end $7DB414 }

{ @routine $7DB468 TXTopology_TraceLevel }
function TXTopology.TraceLine(Level: Integer; StartX, StartY, EndX, EndY: Single;
  var PreviousX, PreviousY, HitX, HitY: Single): Boolean; // @identity TraceLevel
var
  Start, Finish, Previous, Hit: TAffineVector;
begin
  if not Assigned(FWorld) or not Assigned(TXWorld(FWorld).FPriorityProbe) then
  begin
    PreviousX := 0;
    PreviousY := 0;
    HitX := 0;
    HitY := 0;
    Result := False;
    Exit;
  end;
  Start := AffineVectorMake(StartX, 0, StartY);
  Finish := AffineVectorMake(EndX, 0, EndY);
  Result := TXWorld(FWorld).FPriorityProbe.TraceLineQuadTree(
    Level, Start, Finish, True, Previous, Hit);
  PreviousX := Previous[0];
  PreviousY := Previous[2];
  HitX := Hit[0];
  HitY := Hit[2];
end;
{ @end $7DB468 }

{ @routine $7DB4DC TXTopology_MinimizeTrackPoints }
procedure TXTopology.MinimizeTrackPoints(var Points: TXTopTrackPoints);
var
  Count, InitialCount, I, J: Integer;
begin
  InitialCount := High(Points) + 1;
  Count := InitialCount;
  if InitialCount > 2 then
    for I := InitialCount - 2 downto 1 do
      if (Points[I - 1].X - Points[I].X = Points[I].X - Points[I + 1].X)
        and (Points[I - 1].Y - Points[I].Y = Points[I].Y - Points[I + 1].Y) then
      begin
        for J := I to Count - 2 do
          Points[J] := Points[J + 1];
        Count := Count - 1;
      end;
  SetLength(Points, Count);
end;
{ @end $7DB4DC }

{ @routine $7DB5E4 TXTopology_SmoothTrackPoints }
procedure TXTopology.SmoothTrackPoints(var Points: TXTopTrackPoints; Level: Integer; Compact: Boolean);
var
  First, Last, Count, Candidate, Index: Integer;
  // @nested $7DB5A0 GetNextIndex
  function GetNextIndex(After: Integer): Integer; // @addr $7DB5A0
  var
    Index: Integer;
  begin
    Result := -1;
    for Index := After + 1 to High(Points) do
      if Points[Index].Flags <> 0 then
      begin
        Result := Index;
        Break;
      end;
  end;

begin
  if High(Points) > 1 then
  begin
    First := GetNextIndex(-1);
    while (First >= 0) and (First < High(Points) - 1) do
    begin
      Count := High(Points) + 1;
      Last := First;
      for Candidate := First + 1 to Count - 1 do
        if Points[Candidate].Flags <> 0 then
        begin
          if not TraceLine(Level, Points[First].X, Points[First].Y,
             Points[Candidate].X, Points[Candidate].Y) then
            Break;
          Last := Candidate;
        end;
      Candidate := Last;
      if Compact then
      begin
        if Candidate > First + 1 then
        begin
          for Index := First + 1 to Count - (Candidate - First - 1) - 1 do
            Points[Index] := Points[Index + Candidate - First - 1];
          SetLength(Points, Count - (Candidate - First - 1));
        end;
        First := GetNextIndex(First);
      end
      else
      begin
        for Index := First + 1 to Candidate - 1 do
          Points[Index].Flags := 0;
        if Candidate > First then
          First := Candidate
        else
          First := GetNextIndex(First);
      end;
    end;
  end;
end;
{ @end $7DB5E4 }

{ @routine $7DB9C8 TXTopology_AvoidIrregularCollision }
function TXTopology.AvoidIrregularCollision(var Points: TXTopTrackPoints; Level: Integer): Boolean;
var
  First, Bound, Next, Padding: Integer;
  StartX, StartY, EndX, EndY, ProbeX, ProbeY, Factor, EdgeX, EdgeY, XOffset, YOffset: Single;
  Previous, Hit, Candidate, NextPrevious, NextHit, Direction: TAffineVector;
  Detour: TXTopTrackPoints;
  Cell, TargetCell: TCellPoint;
  Reachable, DetourReachable: Boolean;
  X, Y, I, Count, DetourCount: Integer;

  // @nested $7DB764 GetNextIndex
  function GetNextIndex(After: Integer): Integer; // @addr $7DB764
  var
    Index: Integer;
  begin
    Result := -1;
    for Index := After + 1 to High(Points) do
      if Points[Index].Flags <> 0 then
      begin
        Result := Index;
        Break;
      end;
  end;

  // @nested $7DB7A8 GetPathUncollidedPoint
  procedure GetPathUncollidedPoint(var Path: TXTopTrackPoints; var Start: Integer; var ExitPoint: TAffineVector); // @addr $7DB7A8
  var
    EndX, EndY, StartX, StartY: Single;
    Original, Next, X, Y, Index: Integer;
    Blocked: Boolean;
  begin
    Original := Start;
    X := Math.Floor(2 * ExitPoint[0] + TXWorld(FWorld).Width / 2);
    Y := Math.Floor(2 * ExitPoint[2] + TXWorld(FWorld).Height / 2);
    Blocked := CheckCollision(X, Y);
    while Blocked and (Start < High(Path) - 1) do
    begin
      Next := GetNextIndex(Start);
      if Next < 0 then
        Break;
      Start := Next;
      StartX := Path[Start].X;
      StartY := Path[Start].Y;
      Next := GetNextIndex(Start);
      if Next < 0 then
        Break;
      EndX := Path[Next].X;
      EndY := Path[Next].Y;
      Blocked := TraceLine(Level, StartX, StartY, EndX, EndY, ProbeX, ProbeY, ExitPoint[0], ExitPoint[2]);
      X := Math.Floor(2 * ExitPoint[0] + TXWorld(FWorld).Width / 2);
      Y := Math.Floor(2 * ExitPoint[2] + TXWorld(FWorld).Height / 2);
      Blocked := CheckCollision(X, Y);
    end;
    if not Blocked and (Start > Original) then
    begin
      Bound := High(Path);
      for Index := Original + 1 to Bound - (Start - Original) do
        Path[Index] := Path[Start + Index - Original];
      SetLength(Path, Bound + 1 - (Start - Original));
      Start := Original;
    end;
  end;

begin
  Result := True;
  First := GetNextIndex(-1);
  while (First >= 0) and (High(Points) > First) do
  begin
    StartX := Points[First].X;
    StartY := Points[First].Y;
    Next := GetNextIndex(First);
    if (Next >= 0) and (Next <= High(Points)) then
    begin
      EndX := Points[Next].X;
      EndY := Points[Next].Y;
      if (StartX <> EndX) or (StartY <> EndY) then
        Reachable := TraceLine(Level, StartX, StartY, EndX, EndY, Previous[0], Previous[2], Hit[0], Hit[2])
      else
        Reachable := True;
      if not Reachable then
      begin
        X := Math.Floor(2 * Previous[0] + TXWorld(FWorld).Width / 2);
        Y := Math.Floor(2 * Previous[2] + TXWorld(FWorld).Height / 2);
        if CheckCollisionExt(Previous[0], Previous[2]) then
        begin
          X := Math.Floor(2 * Hit[0] + TXWorld(FWorld).Width / 2);
          Y := Math.Floor(2 * Hit[2] + TXWorld(FWorld).Height / 2);
          if CheckCollision(X, Y) then
            Reachable := True
          else
          begin
            StartX := Hit[0];
            StartY := Hit[2];
            Reachable := TraceLine(Level, StartX, StartY, EndX, EndY, Previous[0], Previous[2], Hit[0], Hit[2]);
          end;
        end;
        if not Reachable then
        begin
          GetPathUncollidedPoint(Points, First, Hit);
          Next := GetNextIndex(First);
          if (Next < 0) or (Next > High(Points)) then
            Break;
          X := Math.Floor(2 * Hit[0] + TXWorld(FWorld).Width / 2);
          Y := Math.Floor(2 * Hit[2] + TXWorld(FWorld).Height / 2);
          Reachable := CheckCollision(X, Y);
        end;
      end;

      if not Reachable then
      begin
        repeat
          Direction := VectorSubtract(Hit, Previous);
          Direction[1] := 0;
          if VectorLength(Direction) > 0 then
          begin
            NormalizeVector(Direction);
            Factor := OSWGeometry.MinFloat(1, VectorDistance2D(Hit, AffineVectorMake(Points[Next].X, 0, Points[Next].Y)));
            ScaleVector(Direction, Factor);
            Candidate := AffineVectorMake(Hit[0] + Direction[0], 0, Hit[2] + Direction[2]);
            DetourReachable := TraceLine(Level, Hit[0], Hit[2], Candidate[0], Candidate[2],
              NextPrevious[0], NextPrevious[2], NextHit[0], NextHit[2]);
            Factor := VectorDistance2D(Hit, NextPrevious);
            if VectorDistance2D(Candidate, NextHit) = 0 then
            begin
              X := Math.Floor(2 * Candidate[0] + TXWorld(FWorld).Width / 2);
              Y := Math.Floor(2 * Candidate[2] + TXWorld(FWorld).Height / 2);
              if CheckCollision(X, Y) then
              begin
                Candidate := AffineVectorMake(Points[Next].X, 0, Points[Next].Y);
                TraceLine(Level, Hit[0], Hit[2], Candidate[0], Candidate[2],
                  NextPrevious[0], NextPrevious[2], NextHit[0], NextHit[2]);
                X := Math.Floor(2 * NextHit[0] + TXWorld(FWorld).Width / 2);
                Y := Math.Floor(2 * NextHit[2] + TXWorld(FWorld).Height / 2);
                if not CheckCollision(X, Y) then
                  Hit := NextHit
                else
                begin
                  GetPathUncollidedPoint(Points, First, NextHit);
                  Next := GetNextIndex(First);
                  if (Next < 0) or (Next > High(Points)) then
                    Break;
                  X := Math.Floor(2 * NextHit[0] + TXWorld(FWorld).Width / 2);
                  Y := Math.Floor(2 * NextHit[2] + TXWorld(FWorld).Height / 2);
                  if not CheckCollision(X, Y) then
                    Hit := NextHit;
                end;
              end;
              Break;
            end
            else if not DetourReachable and (1 / Sqrt(2.0) >= Factor) then
              Hit := NextHit;
          end
          else
            DetourReachable := True;
        until DetourReachable or (1 / Sqrt(2.0) < Factor) or (VectorDistance2D(Candidate, NextHit) = 0);

        if (Next < 0) or (Next > High(Points)) then
          Break;

        if not GetPathAroundCollision(Previous[0], Previous[2], Hit[0], Hit[2], Detour) then
          Result := False;
        if High(Detour) > 1 then
        begin
          Cell := TXWorld(FWorld).PositionToWorld(Previous);
          TargetCell := TXWorld(FWorld).PositionToWorld(AffineVectorMake(Points[First].X, 0, Points[First].Y));
          if (Cell.X = TargetCell.X) and (Cell.Y = TargetCell.Y) then
          begin
            Detour[0].X := Points[First].X;
            Detour[0].Y := Points[First].Y;
          end
          else
          begin
            if Points[First].X > Previous[0] then XOffset := 0.4999 else XOffset := 0.0001;
            if Points[First].Y > Previous[2] then YOffset := 0.4999 else YOffset := 0.0001;
            EdgeX := Math.Floor(2 * Previous[0]) / 2;
            EdgeY := Math.Floor(2 * Previous[2]) / 2;
            if LineIntersection(Previous[0], Previous[2], Points[First].X, Points[First].Y,
              EdgeX, EdgeY + YOffset, EdgeX + 0.5, EdgeY + YOffset, Candidate[0], Candidate[2]) then
            begin
              Detour[0].X := Candidate[0];
              Detour[0].Y := Candidate[2];
            end
            else if LineIntersection(Previous[0], Previous[2], Points[First].X, Points[First].Y,
              EdgeX + XOffset, EdgeY, EdgeX + XOffset, EdgeY + 0.5, Candidate[0], Candidate[2]) then
            begin
              Detour[0].X := Candidate[0];
              Detour[0].Y := Candidate[2];
            end;
          end;

          Cell := TXWorld(FWorld).PositionToWorld(Hit);
          TargetCell := TXWorld(FWorld).PositionToWorld(AffineVectorMake(Points[Next].X, 0, Points[Next].Y));
          if (Cell.X = TargetCell.X) and (Cell.Y = TargetCell.Y) then
          begin
            Detour[High(Detour)].X := Points[Next].X;
            Detour[High(Detour)].Y := Points[Next].Y;
          end
          else
          begin
            if Points[Next].X > Hit[0] then XOffset := 0.4999 else XOffset := 0.0001;
            if Points[Next].Y > Hit[2] then YOffset := 0.4999 else YOffset := 0.0001;
            EdgeX := Math.Floor(2 * Hit[0]) / 2;
            EdgeY := Math.Floor(2 * Hit[2]) / 2;
            if LineIntersection(Hit[0], Hit[2], Points[Next].X, Points[Next].Y,
              EdgeX, EdgeY + YOffset, EdgeX + 0.5, EdgeY + YOffset, Candidate[0], Candidate[2]) then
            begin
              Detour[High(Detour)].X := Candidate[0];
              Detour[High(Detour)].Y := Candidate[2];
            end
            else if LineIntersection(Hit[0], Hit[2], Points[Next].X, Points[Next].Y,
                EdgeX + XOffset, EdgeY, EdgeX + XOffset, EdgeY + 0.5, Candidate[0], Candidate[2]) then
            begin
              Detour[High(Detour)].X := Candidate[0];
              Detour[High(Detour)].Y := Candidate[2];
            end;
          end;
        end;

        if Next > First + 1 then
        begin
          for I := First + 1 to High(Points) - (Next - First - 1) do
            Points[I] := Points[I + Next - First - 1];
          SetLength(Points, High(Points) - (Next - First - 1) + 1);
        end;
        Count := High(Points) + 1;
        DetourCount := High(Detour) + 1;
        Count := Count + DetourCount;
        SetLength(Points, Count);
        for I := Count - 1 downto First + DetourCount + 1 do
          Points[I] := Points[I - DetourCount];
        for I := First + 1 to First + DetourCount do
          Points[I] := Detour[I - First - 1];
        if DetourCount > 0 then
          First := First + DetourCount
        else
          First := GetNextIndex(First);
      end
      else
        First := GetNextIndex(First);
    end
    else
      Break;
  end;
  SetLength(Detour, 0);
end;
{ @end $7DB9C8 }

{ @routine $7DC5AC TXTopology_AddTopZone }
function TXTopology.AddTopZone(X, Y: Single): TXTopZone;
var
  Index: Integer;
begin
  Index := High(FZones);
  SetLength(FZones, Index + 2);
  FZones[Index + 1] := TXTopZone.Create(Self);
  FZones[Index + 1].FSeedX := X;
  FZones[Index + 1].FSeedY := Y;
  FZones[Index + 1].FIndex := Index + 1;
  Result := FZones[Index + 1];
end;
{ @end $7DC5AC }

{ @routine $7DC60C TXTopology_AddPathGameObject }
procedure TXTopology.AddPathGameObject(Value: TObject);
begin
  if Value is TXGameObject then
    FPathGameObjects.Add(Value);
end;
{ @end $7DC60C }

{ @routine $7DC630 TXTopology_ClearPathGameObjects }
procedure TXTopology.ClearPathGameObjects;
begin
  FPathGameObjects.Clear;
end;
{ @end $7DC630 }

{ @routine $7DC63C TXTopology_AddPathGroup }
procedure TXTopology.AddPathGroup(Value: TObject);
begin
  if Value is TXGroup then
    FPathGroups.Add(Value);
end;
{ @end $7DC63C }

{ @routine $7DC660 TXTopology_ClearPathGroups }
procedure TXTopology.ClearPathGroups;
begin
  FPathGroups.Clear;
end;
{ @end $7DC660 }

{ @routine $7DC66C TXTopology_UpdateZonesExtents }
procedure TXTopology.UpdateZonesExtents(MinI, MinJ, MaxI, MaxJ: Integer);
var
  I, J, ZoneIndex, HighZone, StartI, EndI, StartJ, EndJ: Integer;
  Z: TXTopZone;
begin
  if (FWidth <= 0) or (FHeight <= 0) then Exit;
  StartI := MinI;
  if StartI < 0 then StartI := 0;
  EndI := MaxI;
  if EndI >= FWidth then EndI := FWidth - 1;
  StartJ := MinJ;
  if StartJ < 0 then StartJ := 0;
  EndJ := MaxJ;
  if EndJ >= FHeight then EndJ := FHeight - 1;
  HighZone := High(FZones);
  for I := StartI to EndI do
    for J := StartJ to EndJ do
    begin
      ZoneIndex := FZoneIndex[I, J];
      if (ZoneIndex >= 0) and (ZoneIndex <= HighZone) then
      begin
        Z := FZones[ZoneIndex];
        if Assigned(Z) then
        begin
          if Z.FMinI > I then Z.FMinI := I;
          if Z.FMaxI < I then Z.FMaxI := I;
          if J < Z.FMinJ then Z.FMinJ := J;
          if J > Z.FMaxJ then Z.FMaxJ := J;
        end;
      end;
    end;
end;
{ @end $7DC66C }

{ @routine $7DC710 TXTopology_CalculateRegions }
procedure TXTopology.CalculateRegions;
var
  Count, Index, QueueIndex, Next, Region, Start, Stop, ZoneIndex,
    NeighbourIndex, Target: Integer;
begin
  Count := High(FZones) + 1;
  for Index := 0 to Count - 1 do
  begin
    FZones[Index].FRegion := -1;
    FZones[Index].FChecked := False;
  end;
  FRegionQueue.SetCapacity(Count);
  Region := 0;
  for Index := 0 to Count - 1 do
  begin
    if (FZones[Index].FCellCount > 0) and (FZones[Index].FRegion < 0) then
    begin
      FZones[Index].FRegion := Region;
      FZones[Index].FChecked := True;
      FRegionQueue.Clear;
      FRegionQueue.Add(Index);
      Start := 0;
      Stop := 0;
      while Start <= Stop do
      begin
        Next := FRegionQueue.Count;
        for QueueIndex := Start to Stop do
        begin
          ZoneIndex := FRegionQueue[QueueIndex];
          for NeighbourIndex := High(FZones[ZoneIndex].FNeighbours) downto 0 do
          begin
            Target := FZones[ZoneIndex].FNeighbours[NeighbourIndex].Zone;
            if IsInRangeI(Target, 0, High(FZones)) and Assigned(FZones[Target]) and
               not FZones[Target].FChecked then
            begin
              FZones[Target].FRegion := Region;
              FZones[Target].FChecked := True;
              FRegionQueue.Add(Target);
            end;
          end;
        end;
        Start := Next;
        Stop := FRegionQueue.Count - 1;
      end;
      Region := Region + 1;
    end;
  end;
  FRegionQueue.Clear;
  FRegionQueue.SetCapacity(0);
end;
{ @end $7DC710 }

{ @routine $7DC8E0 TXTopology_GetPositionInRegion }
function TXTopology.GetPositionInRegion(X, Y: Single; Region, SearchRadius: Integer;
  var NearestX, NearestY: Single): Boolean;
var
  FoundX, FoundY, Distance, CenterX, CenterY, BestDistance: Integer;
  CurrentRegion, Limit, HorizontalLimit, Radius, Offset: Integer;
  Position: TAffineVector;
  Cell: TCellPoint;

  // @nested $7DC87C Check
  function Check(Row, Column: Integer): Boolean; // @addr $7DC87C
  var
    ZoneIdx: Integer;
  begin
    ZoneIdx := GetTopZonesMap(Row, Column);
    if IsInRangeI(ZoneIdx, 0, High(FZones)) and Assigned(FZones[ZoneIdx]) then
      Result := FZones[ZoneIdx].FRegion = Region
    else
      Result := False;
  end;

begin
  if not Assigned(FWorld) then
  begin
    NearestX := X;
    NearestY := Y;
    Result := False;
    Exit;
  end;
  ClampValue(X, -FWidth / 4, FWidth / 4);
  ClampValue(Y, -FHeight / 4, FHeight / 4);
  NearestX := X;
  NearestY := Y;
  Result := True;
  if Region >= 0 then
  begin
    Cell := TXWorld(FWorld).PositionToWorld(AffineVectorMake(X, 0, Y));
    CenterX := Cell.X;
    CenterY := Cell.Y;
    if IsInRangeI(GetTopZonesMap(CenterX, CenterY), 0, High(FZones)) and
       Assigned(FZones[GetTopZonesMap(CenterX, CenterY)]) then
      CurrentRegion := FZones[GetTopZonesMap(CenterX, CenterY)].FRegion
    else
      CurrentRegion := -1;
    if CurrentRegion <> Region then
    begin
      Result := False;
      if SearchRadius >= 0 then
        Limit := SearchRadius
      else
      begin
        HorizontalLimit := OSWGeometry.MaxInteger(FWidth - CenterX, CenterX);
        Limit := OSWGeometry.MaxInteger(HorizontalLimit, OSWGeometry.MaxInteger(FHeight - CenterY, CenterY));
      end;
      FoundX := -1;
      FoundY := -1;
      BestDistance := High(Integer);
      for Radius := 0 to Limit do
        if (FoundX < 0) or (FoundY < 0) then
          for Offset := 0 to 2 * Radius do
          begin
            Distance := Abs(Radius - Offset);
            if Check(CenterX - Radius, CenterY - Radius + Offset) and
              (Distance < BestDistance) then
            begin
              FoundX := CenterX - Radius;
              FoundY := CenterY - Radius + Offset;
              BestDistance := Distance;
            end;
            if Check(CenterX + Radius, CenterY - Radius + Offset) and
              (Distance < BestDistance) then
            begin
              FoundX := CenterX + Radius;
              FoundY := CenterY - Radius + Offset;
              BestDistance := Distance;
            end;
            if Check(CenterX - Radius + Offset, CenterY - Radius) and
              (Distance < BestDistance) then
            begin
              FoundX := CenterX - Radius + Offset;
              FoundY := CenterY - Radius;
              BestDistance := Distance;
            end;
            if Check(CenterX - Radius + Offset, CenterY + Radius) and
              (Distance < BestDistance) then
            begin
              FoundX := CenterX - Radius + Offset;
              FoundY := CenterY + Radius;
              BestDistance := Distance;
            end;
          end;
      if (FoundX >= 0) and (FoundY >= 0) then
      begin
        Position := TXWorld(FWorld).WorldToPosition(FoundY, FoundX);
        Result := True;
        NearestX := Position[0];
        NearestY := Position[2];
      end;
    end;
  end;
end;
{ @end $7DC8E0 }

{ @routine $7DCBC0 TXTopology_BuildTopology }
procedure TXTopology.BuildTopology;
var
  SavedPriority, I: Integer;
begin
  if not Assigned(FWorld) or not Assigned(TXWorld(FWorld).FPriorityProbe) then
    Exit;
  with TXWorld(FWorld).FPriorityProbe do
  begin
    SavedPriority := Priority;
    Priority := FTopologyPriority;
  end;
  for I := High(FZones) downto 0 do
    FZones[I].Free;
  SetLength(FZones, 0);
  if FHeight > 0 then
    for I := 0 to FWidth - 1 do
    begin
      FillChar(FZoneIndex[I][0], FHeight * SizeOf(Integer), $FF);
      FillChar(FRoutingIndex[I][0], FHeight * SizeOf(Integer), $FF);
      FillChar(FZonePairs[I][0], FHeight * SizeOf(TXBypassInfo), $FF);
    end;
  FMaxBypassIndex := -1;
  BuildMainZones(0, 0, FWidth - 1, FHeight - 1);
  BuildAdditionalZones(0, 0, FWidth - 1, FHeight - 1);
  ShiftZoneCenters(-FWidth / 4, -FHeight / 4, FWidth / 4, FHeight / 4);
  FindAllNeighbours;
  BuildConnections(True);
  for I := Low(FZones) to High(FZones) do
    with FZones[I] do
    begin
      FMinI := High(Integer);
      FMaxI := -High(Integer);
      FMinJ := High(Integer);
      FMaxJ := -High(Integer);
    end;
  UpdateZonesExtents(0, 0, FWidth - 1, FHeight - 1);
  CalculateRegions;
  TXWorld(FWorld).FPriorityProbe.Priority := SavedPriority;
end;
{ @end $7DCBC0 }

{ @routine $7DCDF0 TXTopology_BuildMainZones }
procedure TXTopology.BuildMainZones(MinI, MinJ, MaxI, MaxJ: Integer);
const
  cNbrDI: array[0..7] of Integer = (-1, 1, 0, 0, -1, -1, 1, 1);
  cNbrDJ: array[0..7] of Integer = (0, 0, -1, 1, -1, 1, -1, 1);
var
  Candidate, CandidateDistance, Wave: Integer;
  BlockCountI, BlockCountJ, CellI, CellJ, I, J: Integer;
  ReservedBlockI, ReservedBlockJ: Integer; // Unused native stack slots.
  HalfI, HalfJ, SeedI, ReservedSeed, SeedJ: Integer;
  Zone: TXTopZone;
  X, Y: Single;
  Changed, IsCleanFullGrid: Boolean;
  CurWave, NextWave, CandList, TmpWave: array of Integer;
  CurCount, NextCount, CandCount, K, D, NI, NJ, PackedIdx: Integer;

  // @nested $7DCD68 CheckIndices
  procedure CheckIndices(I, J: Integer); // @addr $7DCD68
  begin
    if CheckIndicesRange(I, J) and (GetTopZonesMap(I, J) >= 0)
      and (GetTopDistMap(I, J) = Wave) and (Candidate < 0) and (CandidateDistance < 0) then
    begin
      Candidate := GetTopZonesMap(I, J);
      CandidateDistance := GetTopDistMap(I, J) + 1;
    end;
  end;

  procedure PushCurWave(Idx: Integer);
  var
    NewCap: Integer;
  begin
    if CurCount >= Length(CurWave) then
    begin
      NewCap := Length(CurWave) * 2;
      if NewCap < 4096 then NewCap := 4096;
      SetLength(CurWave, NewCap);
    end;
    CurWave[CurCount] := Idx;
    Inc(CurCount);
  end;

  procedure PushNextWave(Idx: Integer);
  var
    NewCap: Integer;
  begin
    if NextCount >= Length(NextWave) then
    begin
      NewCap := Length(NextWave) * 2;
      if NewCap < 4096 then NewCap := 4096;
      SetLength(NextWave, NewCap);
    end;
    NextWave[NextCount] := Idx;
    Inc(NextCount);
  end;

  procedure PushCand(Idx: Integer);
  var
    NewCap: Integer;
  begin
    if CandCount >= Length(CandList) then
    begin
      NewCap := Length(CandList) * 2;
      if NewCap < 4096 then NewCap := 4096;
      SetLength(CandList, NewCap);
    end;
    CandList[CandCount] := Idx;
    Inc(CandCount);
  end;

begin
  if FZoneSize <= 0 then
    Exit;
  CurWave := nil;
  NextWave := nil;
  CandList := nil;
  IsCleanFullGrid := (Length(FZones) = 0) and (MinI = 0) and (MinJ = 0) and
    (MaxI = FWidth - 1) and (MaxJ = FHeight - 1) and (FWidth > 0) and (FHeight > 0);
  CurCount := 0;
  HalfI := FZoneSize div 2;
  HalfJ := FZoneSize div 2;
  BlockCountI := FWidth div FZoneSize;
  BlockCountJ := FHeight div FZoneSize;
  for I := Low(FZones) to High(FZones) do
    with FZones[I] do
    begin
      if FPathFlags <> 0 then
      begin
        SeedI := Math.Floor(2 * FSeedX + FWidth / 2);
        SeedJ := Math.Floor(2 * FSeedY + FHeight / 2);
        if (SeedI >= MinI) and (SeedI <= MaxI) and (SeedJ >= MinJ) and (SeedJ <= MaxJ)
          and not CheckCollision(SeedI, SeedJ) and (GetTopZonesMap(SeedI, SeedJ) < 0) then
        begin
          SetTopZonesMap(SeedI, SeedJ, I);
          SetTopDistMap(SeedI, SeedJ, 0);
          FCenterX := FSeedX;
          FCenterY := FSeedY;
        end;
      end;
    end;
  for J := 0 to BlockCountJ do
    for I := 0 to BlockCountI do
    begin
      CellI := HalfI + I * FZoneSize;
      CellJ := HalfJ + J * FZoneSize;
      if (CellI >= MinI) and (CellI <= MaxI) and (CellJ >= MinJ) and (CellJ <= MaxJ)
        and not CheckCollision(CellI, CellJ) and (GetTopZonesMap(CellI, CellJ) < 0) then
      begin
        X := (FZoneSize / 2 + I * FZoneSize - FWidth / 2) / 2;
        Y := (FZoneSize / 2 + J * FZoneSize - FHeight / 2) / 2;
        Zone := AddTopZone(X, Y);
        Zone.FPathFlags := 1;
        Candidate := High(FZones);
        SetTopZonesMap(CellI, CellJ, Candidate);
        SetTopDistMap(CellI, CellJ, 0);
        if IsCleanFullGrid then
          PushCurWave(CellI * FHeight + CellJ);
      end;
    end;
  if IsCleanFullGrid then
  begin
    { Deterministic multi-source frontier BFS: bit-identical to full-grid scan }
    Wave := 0;
    while (CurCount > 0) and (Wave <= FMaxZoneSize) do
    begin
      CandCount := 0;
      for K := 0 to CurCount - 1 do
      begin
        PackedIdx := CurWave[K];
        I := PackedIdx div FHeight;
        J := PackedIdx mod FHeight;
        for D := 0 to 7 do
        begin
          NI := I + cNbrDI[D];
          NJ := J + cNbrDJ[D];
          if (NI >= 0) and (NI < FWidth) and (NJ >= 0) and (NJ < FHeight) and
             (FZoneIndex[NI, NJ] = -1) then
          begin
            if not CheckCollision(NI, NJ) then
            begin
              FZoneIndex[NI, NJ] := -2;
              PushCand(NI * FHeight + NJ);
            end;
          end;
        end;
      end;
      if CandCount = 0 then Break;
      NextCount := 0;
      for K := 0 to CandCount - 1 do
      begin
        PackedIdx := CandList[K];
        I := PackedIdx div FHeight;
        J := PackedIdx mod FHeight;
        Candidate := -1;
        for D := 0 to 7 do
        begin
          NI := I + cNbrDI[D];
          NJ := J + cNbrDJ[D];
          if (NI >= 0) and (NI < FWidth) and (NJ >= 0) and (NJ < FHeight) and
             (FZoneIndex[NI, NJ] >= 0) and (FRoutingIndex[NI, NJ] = Wave) then
          begin
            Candidate := FZoneIndex[NI, NJ];
            Break;
          end;
        end;
        if Candidate >= 0 then
        begin
          FZoneIndex[I, J] := Candidate;
          FRoutingIndex[I, J] := Wave + 1;
          PushNextWave(PackedIdx);
        end
        else
          FZoneIndex[I, J] := -1;
      end;
      TmpWave := CurWave;
      CurWave := NextWave;
      NextWave := TmpWave;
      CurCount := NextCount;
      Inc(Wave);
    end;
  end
  else
  begin
    Wave := 0;
    repeat
      Changed := False;
      for I := MinI to MaxI do
        for J := MinJ to MaxJ do
          if (GetTopZonesMap(I, J) < 0) and not CheckCollision(I, J) then
          begin
            Candidate := -1;
            CandidateDistance := -1;
            CheckIndices(I - 1, J);
            CheckIndices(I + 1, J);
            CheckIndices(I, J - 1);
            CheckIndices(I, J + 1);
            CheckIndices(I - 1, J - 1);
            CheckIndices(I - 1, J + 1);
            CheckIndices(I + 1, J - 1);
            CheckIndices(I + 1, J + 1);
            if Candidate >= 0 then
            begin
              SetTopZonesMap(I, J, Candidate);
              SetTopDistMap(I, J, CandidateDistance);
              Changed := True;
            end;
          end;
      Wave := Wave + 1;
    until not Changed or (Wave > FMaxZoneSize);
  end;
end;
{ @end $7DCDF0 }

{ @routine $7DD27C TXTopology_BuildAdditionalZones }
procedure TXTopology.BuildAdditionalZones(MinI, MinJ, MaxI, MaxJ: Integer);
var
  ZoneIndex, Distance: Integer;
  I, J, Next, DI, DJ: Integer;
  X, Y: Single;
  Changed: Boolean;

  // @nested $7DD194 CheckIndices
  procedure CheckIndices(I, J: Integer); // @addr $7DD194
  begin
    if CheckIndicesRange(I, J) and not CheckCollision(I, J)
      and ((GetTopZonesMap(I, J) < 0) or ((GetTopZonesMap(I, J) <> ZoneIndex)
        and (GetTopDistMap(I, J) > Distance + 1))) then
    begin
      SetTopZonesMap(I, J, ZoneIndex);
      SetTopDistMap(I, J, Distance + 1);
      Changed := True;
    end;
  end;

  // @nested $7DD22C GetNextFreeZone
  function GetNextFreeZone(Previous: Integer): Integer; // @addr $7DD22C
  var
    Index: Integer;
  begin
    Result := -1;
    for Index := Previous + 1 to High(FZones) do
      if (FZones[Index].FPathFlags = 0) and FZones[Index].FChecked then
      begin
        Result := Index;
        Break;
      end;
  end;

begin
  Next := GetNextFreeZone(-1);
  for I := MinI to MaxI do
    for J := MinJ to MaxJ do
      if (GetTopZonesMap(I, J) < 0) and not CheckCollision(I, J) then
      begin
        X := (I + 0.5 - FWidth / 2) / 2;
        Y := (J + 0.5 - FHeight / 2) / 2;
        if IsInRangeI(Next, 0, High(FZones)) then
        begin
          ZoneIndex := Next;
          Next := GetNextFreeZone(Next);
        end
        else
        begin
          AddTopZone(X, Y);
          ZoneIndex := High(FZones);
        end;
        SetTopZonesMap(I, J, ZoneIndex);
        SetTopDistMap(I, J, 0);
        for Distance := 0 to FMaxZoneSize - 1 do
        begin
          Changed := False;
          for DI := -Distance to Distance do
            for DJ := -Distance to Distance do
              if CheckIndicesRange(I + DI, J + DJ) and (GetTopZonesMap(I + DI, J + DJ) = ZoneIndex)
                and (GetTopDistMap(I + DI, J + DJ) = Distance) then
              begin
                CheckIndices(I + DI + 1, J + DJ);
                CheckIndices(I + DI - 1, J + DJ);
                CheckIndices(I + DI, J + DJ + 1);
                CheckIndices(I + DI, J + DJ - 1);
                CheckIndices(I + DI + 1, J + DJ + 1);
                CheckIndices(I + DI + 1, J + DJ - 1);
                CheckIndices(I + DI - 1, J + DJ + 1);
                CheckIndices(I + DI - 1, J + DJ - 1);
              end;
          if not Changed then Break;
        end;
      end;
end;
{ @end $7DD27C }

{ @routine $7DD574 TXTopology_ShiftZoneCenters }
procedure TXTopology.ShiftZoneCenters(MinI, MinJ, MaxI, MaxJ: Single);
const
  cShiftDI: array[0..7] of Integer = (0, 0, -1, 1, -1, -1, 1, 1);
  cShiftDJ: array[0..7] of Integer = (-1, 1, 0, 0, -1, 1, -1, 1);
var
  Index, Distance, I, J, ZoneIndex, CellI, CellJ, FirstI, FirstJ, LastI, LastJ: Integer;
  HighZone, BfsHead, BfsTail, D, NI, NJ, NewCap: Integer;
  BfsI, BfsJ: array of Integer;
  Z: TXTopZone;
begin
  if (FWidth <= 0) or (FHeight <= 0) then
    Exit;
  FirstI := ClampValue(Math.Floor(2 * MinI + FWidth / 2), 0, FWidth - 1);
  LastI := ClampValue(Math.Ceil(2 * MaxI + FWidth / 2), 0, FWidth - 1);
  FirstJ := ClampValue(Math.Floor(2 * MinJ + FHeight / 2), 0, FHeight - 1);
  LastJ := ClampValue(Math.Ceil(2 * MaxJ + FHeight / 2), 0, FHeight - 1);
  HighZone := High(FZones);
  for Index := Low(FZones) to HighZone do FZones[Index].FChecked := False;
  for Index := Low(FZones) to HighZone do
    with FZones[Index] do
      if (FSeedX >= MinI) and (FSeedX <= MaxI) and (FSeedY >= MinJ) and (FSeedY <= MaxJ) then
      begin
        FCellCount := 0;
        FCenterX := 0;
        FCenterY := 0;
        FChecked := True;
      end;
  for Index := FirstI to LastI do
    for I := FirstJ to LastJ do
    begin
      ZoneIndex := FZoneIndex[Index, I];
      if (ZoneIndex >= 0) and (ZoneIndex <= HighZone) then
      begin
        Z := FZones[ZoneIndex];
        if Assigned(Z) and Z.FChecked then
        begin
          Z.FCenterX := Index + Z.FCenterX;
          Z.FCenterY := I + Z.FCenterY;
          Z.FCellCount := Z.FCellCount + 1;
        end;
      end;
    end;
  for Index := Low(FZones) to HighZone do
    with FZones[Index] do
      if FChecked and (FCellCount > 0) then
      begin
        FCenterX := FCenterX / FCellCount;
        FCenterY := FCenterY / FCellCount;
        FCenterX := (FCenterX - FWidth / 2) / 2;
        FCenterY := (FCenterY - FHeight / 2) / 2;
        if Abs(2 * FCenterX - Math.Floor(2 * FCenterX)) < 0.000001 then
          FCenterX := FCenterX + 0.25;
        if Abs(2 * FCenterY - Math.Floor(2 * FCenterY)) < 0.000001 then
          FCenterY := FCenterY + 0.25;
        CellI := Math.Floor(2 * FCenterX + FWidth / 2);
        CellJ := Math.Floor(2 * FCenterY + FHeight / 2);
        if CheckCollision(CellI, CellJ) then
        begin
          FCenterX := FSeedX;
          FCenterY := FSeedY;
        end;
      end;
  for Index := FirstI to LastI do
    for I := FirstJ to LastJ do
    begin
      ZoneIndex := FZoneIndex[Index, I];
      if (ZoneIndex >= 0) and (ZoneIndex <= HighZone) then
      begin
        Z := FZones[ZoneIndex];
        if Assigned(Z) and Z.FChecked then
          FRoutingIndex[Index, I] := -1;
      end;
    end;
  SetLength(BfsI, 512);
  SetLength(BfsJ, 512);
  for Index := Low(FZones) to HighZone do
    with FZones[Index] do
      if FChecked and (FCellCount > 0) then
      begin
        CellI := Math.Floor(2 * FCenterX + FWidth / 2);
        CellJ := Math.Floor(2 * FCenterY + FHeight / 2);
        SetTopDistMap(CellI, CellJ, 0);
        if (CellI >= 0) and (CellI < FWidth) and (CellJ >= 0) and (CellJ < FHeight) and
           (FZoneIndex[CellI, CellJ] = Index) then
        begin
          BfsHead := 0;
          BfsTail := 1;
          BfsI[0] := CellI;
          BfsJ[0] := CellJ;
          while BfsHead < BfsTail do
          begin
            I := BfsI[BfsHead];
            J := BfsJ[BfsHead];
            Inc(BfsHead);
            Distance := FRoutingIndex[I, J] + 1;
            for D := 0 to 7 do
            begin
              NI := I + cShiftDI[D];
              NJ := J + cShiftDJ[D];
              if (NI >= 0) and (NI < FWidth) and (NJ >= 0) and (NJ < FHeight) and
                 (FZoneIndex[NI, NJ] = Index) and (FRoutingIndex[NI, NJ] < 0) then
              begin
                FRoutingIndex[NI, NJ] := Distance;
                if BfsTail >= Length(BfsI) then
                begin
                  NewCap := Length(BfsI) * 2;
                  SetLength(BfsI, NewCap);
                  SetLength(BfsJ, NewCap);
                end;
                BfsI[BfsTail] := NI;
                BfsJ[BfsTail] := NJ;
                Inc(BfsTail);
              end;
            end;
          end;
        end;
      end;
end;
{ @end $7DD574 }

{ @routine $7DDBF0 TXTopology_FindNeighbours }
procedure TXTopology.FindNeighbours(MinI, MinJ, MaxI, MaxJ: Integer);
const
  cNDI: array[0..7] of Integer = (-1, 1, 0, 0, -1, 1, -1, 1);
  cNDJ: array[0..7] of Integer = (0, 0, -1, 1, -1, -1, 1, 1);
var
  I, J, D, NI, NJ, ZoneIndex, Target, HighZone: Integer;
  StartI, EndI, StartJ, EndJ: Integer;
  SrcZone, DstZone: TXTopZone;
begin
  if (FWidth <= 0) or (FHeight <= 0) then Exit;
  StartI := MinI;
  if StartI < 0 then StartI := 0;
  EndI := MaxI;
  if EndI >= FWidth then EndI := FWidth - 1;
  StartJ := MinJ;
  if StartJ < 0 then StartJ := 0;
  EndJ := MaxJ;
  if EndJ >= FHeight then EndJ := FHeight - 1;
  HighZone := High(FZones);
  for I := StartI to EndI do
    for J := StartJ to EndJ do
    begin
      ZoneIndex := FZoneIndex[I, J];
      if (ZoneIndex >= 0) and (ZoneIndex <= HighZone) then
      begin
        SrcZone := FZones[ZoneIndex];
        if Assigned(SrcZone) then
          for D := 0 to 7 do
          begin
            NI := I + cNDI[D];
            NJ := J + cNDJ[D];
            if (NI >= 0) and (NI < FWidth) and (NJ >= 0) and (NJ < FHeight) then
            begin
              Target := FZoneIndex[NI, NJ];
              if (Target >= 0) and (Target <> ZoneIndex) and (Target <= HighZone) then
              begin
                DstZone := FZones[Target];
                if Assigned(DstZone) then
                begin
                  SrcZone.AddNeighbour(Target, I, J, NI, NJ);
                  DstZone.AddNeighbour(ZoneIndex, NI, NJ, I, J);
                end;
              end;
            end;
          end;
      end;
    end;
  for I := Low(FZones) to HighZone do
    for J := Low(FZones[I].FNeighbours) to High(FZones[I].FNeighbours) do
      if not FZones[I].FNeighbours[J].Direct then
        with FZones[I].FNeighbours[J] do
          GetZoneCenterWavePath(I, Zone, Points);
end;
{ @end $7DDBF0 }

{ @routine $7DDD78 TXTopology_FindAllNeighbours }
procedure TXTopology.FindAllNeighbours;
var
  Index: Integer;
begin
  for Index := Low(FZones) to High(FZones) do
    SetLength(FZones[Index].FNeighbours, 0);
  FindNeighbours(0, 0, FWidth - 1, FHeight - 1);
end;
{ @end $7DDD78 }

{ @routine $7DDE58 TXTopology_BuildConnections }
procedure TXTopology.BuildConnections(Refresh: Boolean);
var
  Count, I, Distance, Source, ZoneIndex, N, NeighbourIndex: Integer;

  // @nested $7DDDCC AddNeighbour
  procedure AddNeighbour(Source, Target, Steps: Integer); // @addr $7DDDCC
  begin
    if High(FZones[Source].FConnections) < Count then
      SetLength(FZones[Source].FConnections, Count + 1);
    with FZones[Source].FConnections[Count] do
    begin
      Zone := Target;
      Distance := Steps;
    end;
    FZones[Target].FChecked := True;
    Inc(Count);
  end;

begin
  if FConnectionRadius < 0 then
    Exit;
  for I := High(FZones) downto Low(FZones) do
    if Assigned(FZones[I]) then
      FZones[I].FChecked := False;
  for Source := High(FZones) downto Low(FZones) do
    if Assigned(FZones[Source]) and (Refresh or (High(FZones[Source].FConnections) < 0)) then
    begin
      Count := 0;
      SetLength(FZones[Source].FConnections, Sqr(2 * FConnectionRadius + 1));
      AddNeighbour(Source, Source, 0);
      for Distance := 1 to FConnectionRadius do
        for I := Count - 1 downto 0 do
        begin
          ZoneIndex := FZones[Source].FConnections[I].Zone;
          if not IsInRangeI(ZoneIndex, 0, High(FZones)) or not Assigned(FZones[ZoneIndex]) then
            Continue;
          for N := High(FZones[ZoneIndex].FNeighbours) downto Low(FZones[ZoneIndex].FNeighbours) do
          begin
            NeighbourIndex := FZones[ZoneIndex].FNeighbours[N].Zone;
            if IsInRangeI(NeighbourIndex, 0, High(FZones)) and Assigned(FZones[NeighbourIndex]) and
               not FZones[NeighbourIndex].FChecked then
              AddNeighbour(Source, NeighbourIndex, Distance);
          end;
        end;
      SetLength(FZones[Source].FConnections, Count);
      for I := High(FZones[Source].FConnections) downto Low(FZones[Source].FConnections) do
        if IsInRangeI(FZones[Source].FConnections[I].Zone, 0, High(FZones)) and
           Assigned(FZones[FZones[Source].FConnections[I].Zone]) then
          FZones[FZones[Source].FConnections[I].Zone].FChecked := False;
    end;
end;
{ @end $7DDE58 }

{ @routine $7DE030 TXTopology_FindUncollidedPositions }
procedure TXTopology.FindUncollidedPositions(Level: Integer);
var
  ZoneIndex: Integer;
  I, NearestZone: Integer;
  Distance, BestDistance, PreviousX, PreviousY, X, Z: Single;
  Start, NearestPosition: TAffineVector;
  Cell: TCellPoint;
  Found: Boolean;
begin
  for I := 0 to FPathGameObjects.Count - 1 do
    with TXGameObject(FPathGameObjects.Get(I)) do
    begin
      if FMoveData.FUseOverride then Start := FMoveData.FOverridePosition
      else Start := FPosition.GetAsAffineVector;
      if not IsNan(VectorLength(Start)) then
        with TXWorld(FWorld) do
        begin
          Cell := PositionToWorld(Start);
          if FPriorityProbe.TestPriorityWithWorld(Cell.X, Cell.Y) then Continue;
          Found := False;
          if FPriorityProbe.GetUncollidedPosition(Start, NearestPosition, FPosSearchRadius) then
            Found := True
          else
          begin
            BestDistance := High(Integer);
            NearestZone := -1;
            for ZoneIndex := 0 to High(FZones) do
            begin
              Distance := VectorDistance2D(Start, AffineVectorMake(FZones[ZoneIndex].FCenterX, 0,
                FZones[ZoneIndex].FCenterY));
              if Distance < BestDistance then
              begin
                BestDistance := Distance;
                NearestZone := ZoneIndex;
                Found := True;
              end;
            end;
            if Found then
            begin
              TraceLine(Level, Start[0], Start[2], FZones[NearestZone].FCenterX,
                FZones[NearestZone].FCenterY, PreviousX, PreviousY, X, Z);
              NearestPosition := AffineVectorMake(X, 0, Z);
            end;
          end;
          if Found then
          begin
            FMoveData.SetExtPoint(NearestPosition);
            FMoveData.SetExtPointEnabled(True);
          end;
        end;
    end;
end;
{ @end $7DE030 }

{ @routine $7DE2C0 TXTopology_UpdateTopology }
procedure TXTopology.UpdateTopology(MinI, MinJ, MaxI, MaxJ: Integer);
var
  I, J, N, CurrentI, CurrentJ, NextI, NextJ,
    AreaMinI, AreaMinJ, AreaMaxI, AreaMaxJ,
    BoundsMinI, BoundsMinJ, BoundsMaxI, BoundsMaxJ,
    ScanMinI, ScanMaxI, ScanMinJ, ScanMaxJ,
    ZoneIndex, SavedPriority, FirstZone, FirstDistance, Distance, Step,
    LowZone, HighZone, StartDistance: Integer;
  Left, Top, Right, Bottom: Single;
  ReservedRefreshFlag: Boolean; // Reserved byte in the native stack frame.
  RefreshConnections: Boolean;
  Probe: TXCollisionInterface;
  World: TXWorld;

  // @nested $7DE200 FindVal
  function FindVal(CellI, CellJ, First, Second: Integer;
    var NeighbourI, NeighbourJ: Integer): Boolean; // @addr $7DE200
  var
    FirstI, LastI, FirstJ, LastJ, I, J: Integer;
  begin
    FirstI := MaxInteger(CellI - 1, 0);
    LastI := MinInteger(CellI + 1, Integer(FWidth - 1));
    FirstJ := MaxInteger(CellJ - 1, 0);
    LastJ := MinInteger(CellJ + 1, Integer(FHeight - 1));
    for I := FirstI to LastI do
      for J := FirstJ to LastJ do
        if ((I <> CellI) or (J <> CellJ)) and (FZonePairs[I, J].First = First)
          and (FZonePairs[I, J].Second = Second) then
        begin
          NeighbourI := I;
          NeighbourJ := J;
          Result := True;
          Exit;
        end;
    Result := False;
  end;

begin
  if (FWidth <= 0) or (FHeight <= 0) or not Assigned(FWorld) or not Assigned(TXWorld(FWorld).FPriorityProbe) then
    Exit;
  MinI := ClampValue(MinI, 0, FWidth - 1);
  MinJ := ClampValue(MinJ, 0, FHeight - 1);
  MaxI := ClampValue(MaxI, 0, FWidth - 1);
  MaxJ := ClampValue(MaxJ, 0, FHeight - 1);
  if (MinI <= MaxI) and (MinJ <= MaxJ) then
  begin
    Probe := TXWorld(FWorld).FPriorityProbe;
    SavedPriority := Probe.Priority;
    Probe.Priority := FTopologyPriority;
    World := TXWorld(FWorld);
    if World.FPrioritiesDirty then World.RecalcAllQuadTrees;

    for I := 0 to High(FZones) do
      if Assigned(FZones[I]) then
      begin
        FZones[I].FZoneFlags := 0;
        FZones[I].FChecked := FZones[I].FCellCount = 0;
      end;

    LowZone := High(FZones) + 1;
    HighZone := -1;
    for I := MinI to MaxI do
      for J := MinJ to MaxJ do
      begin
        ZoneIndex := GetTopZonesMap(I, J);
        if IsInRangeI(ZoneIndex, 0, High(FZones)) and Assigned(FZones[ZoneIndex]) then
        begin
          FZones[ZoneIndex].FZoneFlags := 1;
          FZones[ZoneIndex].FChecked := True;
          if ZoneIndex < LowZone then LowZone := ZoneIndex;
          if ZoneIndex > HighZone then HighZone := ZoneIndex;
        end;
      end;

    AreaMinI := FWidth - 1;
    AreaMaxI := 0;
    AreaMinJ := FHeight - 1;
    AreaMaxJ := 0;
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        ZoneIndex := GetTopZonesMap(I, J);
        if (ZoneIndex > High(FZones)) or ((ZoneIndex >= 0) and Assigned(FZones[ZoneIndex]) and (FZones[ZoneIndex].FZoneFlags <> 0)) then
        begin
          SetTopZonesMap(I, J, -1);
          SetTopDistMap(I, J, -1);
          if I < AreaMinI then AreaMinI := I;
          if I > AreaMaxI then AreaMaxI := I;
          if J < AreaMinJ then AreaMinJ := J;
          if J > AreaMaxJ then AreaMaxJ := J;
        end;
      end;

    Left := (AreaMinI - FWidth / 2) / 2;
    Right := (AreaMaxI - FWidth / 2) / 2;
    Top := (AreaMinJ - FHeight / 2) / 2;
    Bottom := (AreaMaxJ - FHeight / 2) / 2;
    BoundsMinI := FWidth - 1;
    BoundsMaxI := 0;
    BoundsMinJ := FHeight - 1;
    BoundsMaxJ := 0;
    for I := LowZone to HighZone do
      if Assigned(FZones[I]) then
        with FZones[I] do
          if FZoneFlags <> 0 then
          begin
            ResetExtents(BoundsMinI, BoundsMinJ, BoundsMaxI, BoundsMaxJ);
            for J := High(FZones[I].FNeighbours) downto 0 do
              if IsInRangeI(FNeighbours[J].Zone, 0, High(FZones)) and Assigned(FZones[FNeighbours[J].Zone]) then
                FZones[FNeighbours[J].Zone].ResetExtents(BoundsMinI, BoundsMinJ, BoundsMaxI, BoundsMaxJ);
          end;

    BuildMainZones(AreaMinI, AreaMinJ, AreaMaxI, AreaMaxJ);
    BuildAdditionalZones(AreaMinI, AreaMinJ, AreaMaxI, AreaMaxJ);
    ShiftZoneCenters(Left, Top, Right, Bottom);

    for I := 0 to High(FZones) do
      if Assigned(FZones[I]) then
        with FZones[I] do
        begin
          FBlocked := False;
          RefreshConnections := False;
          if FZoneFlags <> 0 then
          begin
            FBlocked := True;
            RefreshConnections := True;
          end
          else
          begin
            for J := 0 to High(FNeighbours) do
              if IsInRangeI(FNeighbours[J].Zone, 0, High(FZones)) and Assigned(FZones[FNeighbours[J].Zone]) and
                 (FZones[FNeighbours[J].Zone].FZoneFlags <> 0) then
              begin
                FBlocked := True;
                Break;
              end;
            for J := 0 to High(FConnections) do
              if IsInRangeI(FConnections[J].Zone, 0, High(FZones)) and Assigned(FZones[FConnections[J].Zone]) and
                 (FZones[FConnections[J].Zone].FZoneFlags <> 0) then
              begin
                RefreshConnections := True;
                Break;
              end;
          end;
          if FBlocked then SetLength(FNeighbours, 0);
          if RefreshConnections then SetLength(FConnections, 0);
        end;

    for I := 0 to High(FZones) do
      if Assigned(FZones[I]) then
        with FZones[I] do
          for J := High(FNeighbours) downto 0 do
            if not IsInRangeI(FNeighbours[J].Zone, 0, High(FZones)) or
               not Assigned(FZones[FNeighbours[J].Zone]) or
               FZones[FNeighbours[J].Zone].FBlocked then
            begin
              FCellCount := High(FNeighbours) + 1;
              for N := J to FCellCount - 2 do
                FNeighbours[N] := FNeighbours[N + 1];
              SetLength(FNeighbours, FCellCount - 1);
            end;

    AreaMinI := FWidth - 1;
    AreaMaxI := 0;
    AreaMinJ := FHeight - 1;
    AreaMaxJ := 0;
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        ZoneIndex := GetTopZonesMap(I, J);
        if IsInRangeI(ZoneIndex, 0, High(FZones)) and Assigned(FZones[ZoneIndex]) and FZones[ZoneIndex].FBlocked then
        begin
          if I < AreaMinI then AreaMinI := I;
          if I > AreaMaxI then AreaMaxI := I;
          if J < AreaMinJ then AreaMinJ := J;
          if J > AreaMaxJ then AreaMaxJ := J;
        end;
      end;

    FindNeighbours(AreaMinI, AreaMinJ, AreaMaxI, AreaMaxJ);
    BuildConnections(False);
    GetCollisionInterface.Priority := FPathPriority;
    ScanMinI := MaxInteger(MinI - 1, 0);
    ScanMaxI := MinInteger(MaxI + 1, Integer(FWidth - 1));
    ScanMinJ := MaxInteger(MinJ - 1, 0);
    ScanMaxJ := MinInteger(MaxJ + 1, Integer(FHeight - 1));
    for I := ScanMinI to ScanMaxI do
      for J := ScanMinJ to ScanMaxJ do
        if FZonePairs[I, J].Second >= 0 then
        begin
          FirstZone := FZonePairs[I, J].First;
          FirstDistance := FZonePairs[I, J].Second;
          FZonePairs[I, J].First := -1;
          FZonePairs[I, J].Second := -1;
          CurrentI := I;
          CurrentJ := J;
          StartDistance := FirstDistance;
          Distance := FirstDistance + 1;
          Step := 1;
          while Distance <> FirstDistance do
          begin
            NextI := -1;
            NextJ := -1;
            if not FindVal(CurrentI, CurrentJ, FirstZone, Distance, NextI, NextJ) then
            begin
              if FirstDistance = 0 then Break
              else if FindVal(CurrentI, CurrentJ, FirstZone, 0, NextI, NextJ) then
                Distance := 0
              else
              begin
                if (StartDistance <= 0) or
                  not FindVal(I, J, FirstZone, StartDistance - 1, NextI, NextJ) then Break;
                Distance := StartDistance - 1;
                Step := -Step;
              end;
            end;
            if (NextI >= 0) and (NextJ >= 0) then
            begin
              FZonePairs[NextI, NextJ].First := -1;
              FZonePairs[NextI, NextJ].Second := -1;
              CurrentI := NextI;
              CurrentJ := NextJ;
              Distance := Distance + Step;
            end;
          end;
        end;

    UpdateZonesExtents(BoundsMinI, BoundsMinJ, BoundsMaxI, BoundsMaxJ);
    CalculateRegions;
    TXWorld(FWorld).FPriorityProbe.Priority := SavedPriority;
  end;
end;
{ @end $7DE2C0 }

{ @routine $7DEBE4 TXTopology_GetZoneCenterWavePath }
procedure TXTopology.GetZoneCenterWavePath(Source, Target: Integer; var Points: TXTopTrackPoints);
var
  CellI, CellJ, StartI, StartJ, FinishI, FinishJ, StartDistance, FinishDistance,
    PointCount, TrackSize, I, Neighbour: Integer;
  Found: Boolean;

  // @nested $7DEB84 CheckIndices
  function CheckIndices(I, J, Distance, ZoneIndex: Integer): Boolean; // @addr $7DEB84
  begin
    if CheckIndicesRange(I, J) and (Distance = GetTopDistMap(I, J))
      and (GetTopZonesMap(I, J) = ZoneIndex) then
    begin
      CellI := I;
      CellJ := J;
      Result := True;
    end
    else Result := False;
  end;

begin
  if not IsInRangeI(Source, 0, High(FZones)) or not IsInRangeI(Target, 0, High(FZones)) or
     not Assigned(FZones[Source]) or not Assigned(FZones[Target]) then
  begin
    SetLength(Points, 0);
    Exit;
  end;
  Neighbour := FZones[Source].GetLinkIndex(Target);
  if Neighbour >= 0 then
  begin
    PointCount := High(FZones[Source].FNeighbours[Neighbour].Points) + 1;
    if PointCount > 0 then
    begin
      SetLength(Points, PointCount);
      for I := Low(FZones[Source].FNeighbours[Neighbour].Points) to High(FZones[Source].FNeighbours[Neighbour].Points) do
        Points[I] := FZones[Source].FNeighbours[Neighbour].Points[I];
    end
    else
    begin
      StartI := FZones[Source].FNeighbours[Neighbour].SourceColumn;
      StartJ := FZones[Source].FNeighbours[Neighbour].SourceRow;
      FinishI := FZones[Source].FNeighbours[Neighbour].TargetColumn;
      FinishJ := FZones[Source].FNeighbours[Neighbour].TargetRow;
      StartDistance := GetTopDistMap(StartI, StartJ);
      FinishDistance := GetTopDistMap(FinishI, FinishJ);
      if (StartDistance < 0) or (FinishDistance < 0) then
      begin
        SetLength(Points, 0);
        Exit;
      end;
      TrackSize := StartDistance + FinishDistance + 1 + 1;
      SetLength(Points, TrackSize);
      CellI := StartI;
      CellJ := StartJ;
      for I := StartDistance downto 0 do
      begin
        Points[I].X := (CellI - FWidth / 2 + 0.5) / 2;
        Points[I].Y := (CellJ - FHeight / 2 + 0.5) / 2;
        Points[I].Index := -1;
        Points[I].Flags := 1;
        if I > 0 then
        begin
          Found := False;
          Found := Found or CheckIndices(CellI - 1, CellJ, I - 1, Source);
          Found := Found or CheckIndices(CellI + 1, CellJ, I - 1, Source);
          Found := Found or CheckIndices(CellI, CellJ - 1, I - 1, Source);
          Found := Found or CheckIndices(CellI, CellJ + 1, I - 1, Source);
          Found := Found or CheckIndices(CellI - 1, CellJ - 1, I - 1, Source);
          Found := Found or CheckIndices(CellI - 1, CellJ + 1, I - 1, Source);
          Found := Found or CheckIndices(CellI + 1, CellJ - 1, I - 1, Source);
          Found := Found or CheckIndices(CellI + 1, CellJ + 1, I - 1, Source);
        end;
      end;
      CellI := FinishI;
      CellJ := FinishJ;
      for I := FinishDistance downto 0 do
      begin
        Points[StartDistance + FinishDistance + 1 - I].X := (CellI - FWidth / 2 + 0.5) / 2;
        Points[StartDistance + FinishDistance + 1 - I].Y := (CellJ - FHeight / 2 + 0.5) / 2;
        Points[StartDistance + FinishDistance + 1 - I].Index := -1;
        Points[StartDistance + FinishDistance + 1 - I].Flags := 1;
        if I > 0 then
        begin
          Found := False;
          Found := Found or CheckIndices(CellI - 1, CellJ, I - 1, Target);
          Found := Found or CheckIndices(CellI + 1, CellJ, I - 1, Target);
          Found := Found or CheckIndices(CellI, CellJ - 1, I - 1, Target);
          Found := Found or CheckIndices(CellI, CellJ + 1, I - 1, Target);
          Found := Found or CheckIndices(CellI - 1, CellJ - 1, I - 1, Target);
          Found := Found or CheckIndices(CellI - 1, CellJ + 1, I - 1, Target);
          Found := Found or CheckIndices(CellI + 1, CellJ - 1, I - 1, Target);
          Found := Found or CheckIndices(CellI + 1, CellJ + 1, I - 1, Target);
        end;
      end;
    end;
  end
  else SetLength(Points, 0);
end;
{ @end $7DEBE4 }

{ @routine $7DFE14 TXTopology_GetPathAroundCollision }
function TXTopology.GetPathAroundCollision(StartX, StartY, EndX, EndY: Single;
      var Points: TXTopTrackPoints): Boolean;
var
  EndI, EndJ, StartI, StartJ, CurrentI, CurrentJ, BlockedI, BlockedJ, JoinI, JoinJ: Integer;
  WriteIndex, NextI, NextJ, CurrentCost, EndCost, BoundaryId: Integer;
  StartPoint, EndPoint, Corner: TAffineVector;
  StartStep, EndStep, Direction, Length, TraceId: Integer;
  I, J: Integer;
  BypassBuilt: Boolean;
  World: TXWorld;

  // @nested $7DF0F4 AddPoint
  procedure AddPoint(X, Y: Single); // @addr $7DF0F4
  begin
    WriteIndex := High(Points) + 1;
    SetLength(Points, WriteIndex + 1);
    Points[WriteIndex].X := X;
    Points[WriteIndex].Y := Y;
    Points[WriteIndex].Index := -1;
    Points[WriteIndex].Flags := 1;
  end;

  // @nested $7DF160 CheckNeighbourCollision
  function CheckNeighbourCollision(SourceI, SourceJ, TargetI, TargetJ: Integer): Boolean; // @addr $7DF160
  var
    MinI, MaxI, MinJ, MaxJ, DeltaI, DeltaJ, I, J: Integer;
  begin
    DeltaI := Abs(SourceI - TargetI);
    DeltaJ := Abs(SourceJ - TargetJ);
    Result := False;
    if (DeltaI <= 1) and (DeltaJ <= 1) and (DeltaI + DeltaJ > 0) then
    begin
      if TargetI > 0 then MinI := -1 else MinI := 0;
      if TargetI < FWidth - 1 then MaxI := 1 else MaxI := 0;
      if TargetJ > 0 then MinJ := -1 else MinJ := 0;
      if TargetJ < FHeight - 1 then MaxJ := 1 else MaxJ := 0;
      for I := MinI to MaxI do
        for J := MinJ to MaxJ do
          if ((I <> 0) or (J <> 0)) and (Abs(TargetI + I - SourceI) <= 1) and
            (Abs(TargetJ + J - SourceJ) <= 1) and
            not GetCollisionInterface.TestPriorityWithWorld(TargetI + I, TargetJ + J) then
          begin
            Result := True;
            Exit;
          end;
    end;
  end;

  // @nested $7DF278 GetMapValue
  function GetMapValue(var CellI, CellJ, Id: Integer): Integer; // @addr $7DF278
  var
    MinI, MaxI, MinJ, MaxJ, I, J: Integer;
  begin
    if not (IsInRangeI(CellI, 0, High(FZonePairs)) and IsInRangeI(CellJ, 0, High(FZonePairs[CellI]))) then
    begin
      Result := -1;
      Exit;
    end;
    if Id < 0 then
    begin
      Result := FZonePairs[CellI, CellJ].Second;
      Id := FZonePairs[CellI, CellJ].First;
    end
    else if FZonePairs[CellI, CellJ].First = Id then Result := FZonePairs[CellI, CellJ].Second
    else Result := -1;

    if Result < 0 then
    begin
      MinI := MaxInteger(CellI - 1, 0);
      MaxI := MinInteger(CellI + 1, Integer(FWidth - 1));
      MinJ := MaxInteger(CellJ - 1, 0);
      MaxJ := MinInteger(CellJ + 1, Integer(FHeight - 1));
      for I := MinI to MaxI do
        for J := MinJ to MaxJ do
          if ((I <> CellI) or (J <> CellJ)) and (FZonePairs[I, J].Second >= 0) and
            ((Id < 0) or (FZonePairs[I, J].First = Id)) then
          begin
            Result := FZonePairs[I, J].Second;
            Id := FZonePairs[I, J].First;
            CellI := I;
            CellJ := J;
            Exit;
          end;
    end;
  end;

  // @nested $7DF3FC FillTrackPoints
  function FillTrackPoints(Direction, Id: Integer): Integer; // @addr $7DF3FC
  var
    MinJ, MaxJ, DI, DJ, MinI, MaxI, I, J: Integer;
  begin
    Result := 0;
    SetLength(Points, 0);
    AddPoint(StartPoint[0], StartPoint[2]);
    if (Id >= 0) and
       IsInRangeI(EndI, 0, High(FZonePairs)) and IsInRangeI(EndJ, 0, High(FZonePairs[EndI])) and
       IsInRangeI(StartI, 0, High(FZonePairs)) and IsInRangeI(StartJ, 0, High(FZonePairs[StartI])) then
    begin
      EndCost := FZonePairs[EndI, EndJ].Second;
      CurrentCost := FZonePairs[StartI, StartJ].Second;
      CurrentI := StartI;
      CurrentJ := StartJ;
      DI := 0;
      DJ := 0;
      while (Abs(CurrentI - EndI) > 0) or (Abs(CurrentJ - EndJ) > 0) do
      begin
        NextI := -1;
        NextJ := -1;
        if Direction + CurrentCost >= 0 then
        begin
          if IsInRangeI(DI + CurrentI, 0, FWidth - 1) and
            IsInRangeI(DJ + CurrentJ, 0, FHeight - 1) and
            (FZonePairs[DI + CurrentI, DJ + CurrentJ].First = Id) and
            (FZonePairs[DI + CurrentI, DJ + CurrentJ].Second = Direction + CurrentCost) then
          begin
            NextI := DI + CurrentI;
            NextJ := DJ + CurrentJ;
          end;
          if NextI < 0 then
          begin
            MinI := MaxInteger(CurrentI - 1, 0);
            MaxI := MinInteger(CurrentI + 1, Integer(FWidth - 1));
            MinJ := MaxInteger(CurrentJ - 1, 0);
            MaxJ := MinInteger(CurrentJ + 1, Integer(FHeight - 1));
            for I := MinI to MaxI do
              for J := MinJ to MaxJ do
                if (FZonePairs[I, J].First = Id) and (FZonePairs[I, J].Second = Direction + CurrentCost) then
                begin
                  NextI := I;
                  NextJ := J;
                end;
          end;
        end;
        if NextI < 0 then
        begin
          MinI := MaxInteger(CurrentI - 1, 0);
          MaxI := MinInteger(CurrentI + 1, Integer(FWidth - 1));
          MinJ := MaxInteger(CurrentJ - 1, 0);
          MaxJ := MinInteger(CurrentJ + 1, Integer(FHeight - 1));
          for I := MinI to MaxI do
            for J := MinJ to MaxJ do
              if ((I <> CurrentI) or (J <> CurrentJ)) and (FZonePairs[I, J].First = Id) then
                if ((Direction + CurrentCost <= 0) and
                  (FZonePairs[StartI, StartJ].Second <= FZonePairs[I, J].Second)) or
                  ((Direction > 0) and (Direction + CurrentCost > 0) and (FZonePairs[I, J].Second = 0)) then
                begin
                  NextI := I;
                  NextJ := J;
                end;
        end;
        if (NextI >= 0) and (NextJ >= 0) then
        begin
          if (NextI - CurrentI <> DI) or (NextJ - CurrentJ <> DJ) then
          begin
            Corner := TXWorld(FWorld).WorldToPosition(CurrentJ, CurrentI);
            AddPoint(Corner[0], Corner[2]);
            DI := NextI - CurrentI;
            DJ := NextJ - CurrentJ;
          end;
          CurrentI := NextI;
          CurrentJ := NextJ;
          CurrentCost := FZonePairs[NextI, NextJ].Second;
          if (CurrentI = StartI) and (CurrentJ = StartJ) then
          begin
            Result := 0;
            SetLength(Points, 1);
            Break;
          end;
          Result := Result + 1;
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
        if ((EndI - CurrentI <> DI) or (EndJ - CurrentJ <> DJ)) and
          ((EndI - CurrentI <> 0) or (EndJ - CurrentJ <> 0)) then
        begin
          Corner := TXWorld(FWorld).WorldToPosition(CurrentJ, CurrentI);
          AddPoint(Corner[0], Corner[2]);
        end;
        Corner := TXWorld(FWorld).WorldToPosition(EndJ, EndI);
        AddPoint(Corner[0], Corner[2]);
      end;
    end;
    AddPoint(EndPoint[0], EndPoint[2]);
  end;

  // @nested $7DF9D0 BuildBypassMap
  function BuildBypassMap(SourceI, SourceJ, Id: Integer; var LinkI, LinkJ: Integer): Boolean; // @addr $7DF9D0
  var
    BestDistance, Step, CurrentI, CurrentJ, PreviousI, PreviousJ, NextI, NextJ, MinJ, MaxJ: Integer;
    I, J, MinI, MaxI, Distance: Integer;
    Found: Boolean;
  begin
    if IsInRangeI(SourceI, 0, FWidth - 1) and IsInRangeI(SourceJ, 0, FHeight - 1) then
    begin
      CurrentI := SourceI;
      CurrentJ := SourceJ;
      PreviousI := -1;
      PreviousJ := -1;
      LinkI := -1;
      LinkJ := -1;
      Step := 0;
      Result := True;
      while FZonePairs[CurrentI, CurrentJ].Second < 0 do
      begin
        FZonePairs[CurrentI, CurrentJ].Second := Step;
        FZonePairs[CurrentI, CurrentJ].First := Id;
        Step := Step + 1;
        Found := False;
        NextI := -1;
        NextJ := -1;
        BestDistance := 0;
        MinI := MaxInteger(CurrentI - 1, 0);
        MaxI := MinInteger(CurrentI + 1, Integer(FWidth - 1));
        MinJ := MaxInteger(CurrentJ - 1, 0);
        MaxJ := MinInteger(CurrentJ + 1, Integer(FHeight - 1));
        for I := MinI to MaxI do
          for J := MinJ to MaxJ do
            if (I <> CurrentI) or (J <> CurrentJ) then
              if (Abs(I - PreviousI) + Abs(J - PreviousJ) > 1) and
                GetCollisionInterface.TestPriorityWithWorld(I, J) and
                (Abs(I - CurrentI) + Abs(J - CurrentJ) > BestDistance) and
                CheckNeighbourCollision(CurrentI, CurrentJ, I, J) then
              begin
                NextI := I;
                NextJ := J;
                BestDistance := Abs(I - CurrentI) + Abs(J - CurrentJ);
                Found := True;
              end;

        if not Found or (FZonePairs[NextI, NextJ].Second > 0) or
          ((FZonePairs[NextI, NextJ].First >= 0) and (FZonePairs[NextI, NextJ].First <> Id)) then
        begin
          if (IsInRangeI(SourceI, 1, FWidth - 2) and IsInRangeI(SourceJ, 1, FHeight - 2)) or
            (IsInRangeI(NextI, 1, FWidth - 2) and IsInRangeI(NextJ, 1, FHeight - 2)) then
          begin
            Result := False;
            LinkI := CurrentI;
            LinkJ := CurrentJ;
            Distance := FZonePairs[LinkI, LinkJ].Second;
            FZonePairs[LinkI, LinkJ].First := -1;
            FZonePairs[LinkI, LinkJ].Second := -1;
            CurrentI := LinkI;
            CurrentJ := LinkJ;
            for Step := Distance - 1 downto 0 do
            begin
              MinI := MaxInteger(CurrentI - 1, 0);
              MaxI := MinInteger(CurrentI + 1, Integer(FWidth - 1));
              MinJ := MaxInteger(CurrentJ - 1, 0);
              MaxJ := MinInteger(CurrentJ + 1, Integer(FHeight - 1));
              for I := MinI to MaxI do
                for J := MinJ to MaxJ do
                  if FZonePairs[I, J].Second = Step then
                  begin
                    CurrentI := I;
                    CurrentJ := J;
                    FZonePairs[CurrentI, CurrentJ].First := -1;
                    FZonePairs[CurrentI, CurrentJ].Second := -1;
                  end;
            end;
          end;
          Exit;
        end;
        PreviousI := CurrentI;
        PreviousJ := CurrentJ;
        CurrentI := NextI;
        CurrentJ := NextJ;
      end;
    end
    else
    begin
      Result := False;
      LinkI := -1;
      LinkJ := -1;
    end;
  end;

begin
  SetLength(Points, 0);
  Result := False;
  if (FWidth <= 0) or (FHeight <= 0) or not Assigned(FWorld) or not Assigned(TXWorld(FWorld).FPriorityProbe) then
    Exit;
  StartPoint := AffineVectorMake(StartX, 0, StartY);
  EndPoint := AffineVectorMake(EndX, 0, EndY);
  World := TXWorld(FWorld);
  if IsInRange(StartX, -World.Width / 4, World.Width / 4) and
    IsInRange(StartY, -World.Height / 4, World.Height / 4) and
    IsInRange(EndX, -World.Width / 4, World.Width / 4) and
    IsInRange(EndY, -World.Height / 4, World.Height / 4) then
  begin
    StartI := ClampValue(Math.Floor(StartX * 2) + World.Width div 2, 0, FWidth - 1);
    StartJ := ClampValue(Math.Floor(StartY * 2) + World.Height div 2, 0, FHeight - 1);
    EndI := ClampValue(Math.Floor(EndX * 2) + World.Width div 2, 0, FWidth - 1);
    EndJ := ClampValue(Math.Floor(EndY * 2) + World.Height div 2, 0, FHeight - 1);
    BlockedI := -1;
    BlockedJ := -1;
    for I := -1 to 1 do
      for J := -1 to 1 do
        if ((I <> 0) or (J <> 0)) and IsInRangeI(StartI + I, 0, FWidth - 1) and
          IsInRangeI(StartJ + J, 0, FHeight - 1) and
          not World.FPriorityProbe.TestPriorityWithWorld(StartI + I, StartJ + J) then
        begin
          BlockedI := StartI + I;
          BlockedJ := StartJ + J;
        end;
    if (BlockedI < 0) or (BlockedJ < 0) then Exit;
    BoundaryId := -1;
    StartStep := GetMapValue(StartI, StartJ, BoundaryId);
    EndStep := GetMapValue(EndI, EndJ, BoundaryId);
    if (StartStep < 0) or (EndStep < 0) then
    begin
      FMaxBypassIndex := FMaxBypassIndex + 1;
      TraceId := FMaxBypassIndex;
      BypassBuilt := BuildBypassMap(StartI, StartJ, TraceId, JoinI, JoinJ);
      if not BypassBuilt then
        BypassBuilt := BuildBypassMap(JoinI, JoinJ, TraceId, CurrentI, CurrentJ);
    end;
    BoundaryId := -1;
    StartStep := GetMapValue(StartI, StartJ, BoundaryId);
    EndStep := GetMapValue(EndI, EndJ, BoundaryId);
    if (StartStep < 0) or (EndStep < 0) then
    begin
      AddPoint(StartPoint[0], StartPoint[2]);
      AddPoint(EndPoint[0], EndPoint[2]);
    end
    else if (Abs(StartI - EndI) <= 1) and (Abs(StartJ - EndJ) <= 1) then
    begin
      AddPoint(StartPoint[0], StartPoint[2]);
      Corner := World.WorldToPosition(StartJ, StartI);
      if VectorDistance(StartPoint, Corner) > 0 then AddPoint(Corner[0], Corner[2]);
      Corner := World.WorldToPosition(EndJ, EndI);
      if VectorDistance(EndPoint, Corner) > 0 then AddPoint(Corner[0], Corner[2]);
      AddPoint(EndPoint[0], EndPoint[2]);
      Result := True;
    end
    else
    begin
      if EndStep > StartStep then Direction := -1 else Direction := 1;
      Length := FillTrackPoints(Direction, BoundaryId);
      if (Length = 0) or (Length > Abs(EndStep - StartStep)) then
        Length := FillTrackPoints(-Direction, BoundaryId);
      Result := Length > 0;
    end;
  end;
end;
{ @end $7DFE14 }

{ @routine $7E028C TXTopology_GetPathToZoneCenter }
procedure TXTopology.GetPathToZoneCenter(StartI, StartJ, ZoneIndex: Integer;
  var Points: TXTopTrackPoints);
var
  Distance, CellI, CellJ, StartDistance: Integer;
  Found: Boolean;

  // @nested $7E023C CheckIndices
  function CheckIndices(I, J, NextDistance: Integer): Boolean; // @addr $7E023C
  begin
    if (GetTopZonesMap(I, J) = ZoneIndex) and (GetTopDistMap(I, J) = Distance - 1) then
    begin
      CellI := I;
      CellJ := J;
      Result := True;
    end
    else Result := False;
  end;

begin
  SetLength(Points, 0);
  if IsInRangeI(ZoneIndex, 0, High(FZones)) and Assigned(FZones[ZoneIndex]) and
     (GetTopZonesMap(StartI, StartJ) = ZoneIndex) then
  begin
    Distance := GetTopDistMap(StartI, StartJ);
    if Distance < 0 then
      Exit;
    StartDistance := Distance;
    CellI := StartI;
    CellJ := StartJ;
    SetLength(Points, Distance + 2);
    if Distance >= 0 then
      repeat
        Points[StartDistance - Distance].X := (CellI - FWidth / 2 + 0.5) / 2;
        Points[StartDistance - Distance].Y := (CellJ - FHeight / 2 + 0.5) / 2;
        Found := False;
        Found := Found or CheckIndices(CellI - 1, CellJ, Distance - 1);
        Found := Found or CheckIndices(CellI + 1, CellJ, Distance - 1);
        Found := Found or CheckIndices(CellI, CellJ - 1, Distance - 1);
        Found := Found or CheckIndices(CellI, CellJ + 1, Distance - 1);
        Found := Found or CheckIndices(CellI - 1, CellJ - 1, Distance - 1);
        Found := Found or CheckIndices(CellI - 1, CellJ + 1, Distance - 1);
        Found := Found or CheckIndices(CellI + 1, CellJ - 1, Distance - 1);
        Found := Found or CheckIndices(CellI + 1, CellJ + 1, Distance - 1);
        Distance := Distance - 1;
      until Distance < 0;
    Points[StartDistance + 1].X := FZones[ZoneIndex].FCenterX;
    Points[StartDistance + 1].Y := FZones[ZoneIndex].FCenterY;
  end;
end;
{ @end $7E028C }

{ @routine $7E04C4 TXTopology_GetDeikstraPath }
function TXTopology.GetDeikstraPath(Destination: Integer; StopAtFirst: Boolean): Integer;
var
  CurrentIndex, Source, Remaining, I, Neighbour: Integer;
  PointCount: Integer;
  Distance: Single;
begin
  Result := -1;
  if IsInRangeI(Destination, 0, High(FZones)) and Assigned(FZones[Destination]) then
  begin
    Remaining := 0;
    for I := 0 to High(FZones) do
      if Assigned(FZones[I]) then
        with FZones[I] do
        begin
          FDistance := High(Integer);
          FPrevious := -1;
          FVisited := False;
          if FNeedPath then
          begin
            SetLength(FTrackPoints, 0);
            Remaining := Remaining + 1;
          end;
        end;

    if FZones[Destination].FNeedPath then
    begin
      with FZones[Destination] do
      begin
        SetLength(FTrackPoints, 1);
        FTrackPoints[0].X := FCenterX;
        FTrackPoints[0].Y := FCenterY;
        FNeedPath := False;
      end;
      Remaining := Remaining - 1;
      Result := Destination;
      if StopAtFirst then Exit;
    end;

    FZones[Destination].FDistance := 0;
    FZones[Destination].FVisited := True;
    CurrentIndex := Destination;
    while Remaining > 0 do
    begin
      with FZones[CurrentIndex] do
        for I := 0 to High(FNeighbours) do
        begin
          Neighbour := FNeighbours[I].Zone;
          if IsInRangeI(Neighbour, 0, High(FZones)) and Assigned(FZones[Neighbour]) and
             not FZones[Neighbour].FVisited then
          begin
            Distance := Sqrt(Sqr(FCenterX - FZones[Neighbour].FCenterX)
              + Sqr(FCenterY - FZones[Neighbour].FCenterY))
              * FZones[Neighbour].FWeight + FDistance;
            if Distance < FZones[Neighbour].FDistance then
            begin
              FZones[Neighbour].FDistance := Distance;
              FZones[Neighbour].FPrevious := CurrentIndex;
            end;
          end;
        end;

      Distance := High(Integer);
      CurrentIndex := -1;
      for I := 0 to High(FZones) do
        if Assigned(FZones[I]) and not FZones[I].FVisited and (FZones[I].FDistance < Distance) then
        begin
          CurrentIndex := I;
          Distance := FZones[I].FDistance;
        end;
      if CurrentIndex < 0 then Break;
      with FZones[CurrentIndex] do
      begin
        FVisited := True;
        if FNeedPath then
        begin
          Remaining := Remaining - 1;
          if Result < 0 then Result := CurrentIndex;
          if StopAtFirst then Break;
        end;
      end;
    end;

    for Source := 0 to High(FZones) do
      if Assigned(FZones[Source]) and FZones[Source].FNeedPath and FZones[Source].FVisited then
      begin
        PointCount := 1;
        Neighbour := Source;
        repeat
          Neighbour := FZones[Neighbour].FPrevious;
          PointCount := PointCount + 1;
        until (Neighbour = Destination) or not IsInRangeI(Neighbour, 0, High(FZones)) or
              not Assigned(FZones[Neighbour]) or (PointCount > High(FZones) + 2);
        if Neighbour <> Destination then
          Continue;

        with FZones[Source] do
        begin
          SetLength(FTrackPoints, PointCount);
          FTrackPoints[PointCount - 1].X := FCenterX;
          FTrackPoints[PointCount - 1].Y := FCenterY;
          Neighbour := Source;
          for I := PointCount - 2 downto 0 do
          begin
            Neighbour := FZones[Neighbour].FPrevious;
            FTrackPoints[I].X := FZones[Neighbour].FCenterX;
            FTrackPoints[I].Y := FZones[Neighbour].FCenterY;
          end;
        end;
      end;
  end;
end;
{ @end $7E04C4 }

{ @routine $7E0810 TXTopology_CanBuildZonePath }
function TXTopology.GetDeikstraPath(Destination, Source: Integer): Boolean; // @identity CanBuildZonePath
var
  I: Integer;
begin
  if not IsInRangeI(Destination, 0, High(FZones)) or not IsInRangeI(Source, 0, High(FZones)) then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to High(FZones) do
    if Assigned(FZones[I]) then
      FZones[I].FNeedPath := I = Source;
  Result := GetDeikstraPath(Destination, True) >= 0;
end;
{ @end $7E0810 }

{ @routine $7E0854 TXTopology_GetGraphWavePath }
function TXTopology.GetGraphWavePath(Destination: Integer; IncludeConnectionPaths: Boolean): Boolean;
var
  I, ZoneIndex, HopCount, Previous, SourceZone, Target, Remaining, Added, NewCount, NeighbourZone: Integer;
  OldDistance, CurrentDistance, NewDistance: Single;
  Changed: Boolean;
begin
  Result := False;
  if not IsInRangeI(Destination, 0, High(FZones)) or not Assigned(FZones[Destination]) then
    Exit;
  for I := 0 to High(FZones) do
    if Assigned(FZones[I]) then
      with FZones[I] do
      begin
        FDistance := -1;
        FPrevious := -1;
        FChecked := False;
        SetLength(FTrackPoints, 0);
      end;

  FZones[Destination].FDistance := 0;
  Changed := True;
  CurrentDistance := 0;
  Remaining := 0;
  for I := 0 to High(FZones) do
    if Assigned(FZones[I]) and FZones[I].FNeedPath then Remaining := Remaining + 1;

  while Changed do
  begin
    Changed := False;
    for I := 0 to High(FZones) do
      if Assigned(FZones[I]) then
        with FZones[I] do
          if (FDistance = CurrentDistance) and not FChecked then
          begin
            for ZoneIndex := 0 to High(FNeighbours) do
            begin
              NeighbourZone := FNeighbours[ZoneIndex].Zone;
              if not IsInRangeI(NeighbourZone, 0, High(FZones)) or not Assigned(FZones[NeighbourZone]) then
                Continue;
              if FZones[NeighbourZone].FDistance < 0 then
              begin
                FZones[NeighbourZone].FDistance := FDistance + 1;
                FZones[NeighbourZone].FPrevious := I;
                if FZones[NeighbourZone].FNeedPath then Remaining := Remaining - 1;
              end
              else if FDistance + 1 = FZones[NeighbourZone].FDistance then
              begin
                Previous := FZones[NeighbourZone].FPrevious;
                if IsInRangeI(Previous, 0, High(FZones)) and Assigned(FZones[Previous]) then
                begin
                  NewDistance := Sqr(FCenterX - FZones[NeighbourZone].FCenterX)
                    + Sqr(FCenterY - FZones[NeighbourZone].FCenterY);
                  OldDistance := Sqr(FZones[Previous].FCenterX - FZones[NeighbourZone].FCenterX)
                    + Sqr(FZones[Previous].FCenterY - FZones[NeighbourZone].FCenterY);
                  if NewDistance < OldDistance then
                    FZones[NeighbourZone].FPrevious := I;
                end;
              end;
            end;
            FChecked := True;
            if Remaining > 0 then Changed := True;
          end;
    CurrentDistance := CurrentDistance + 1;
  end;

  for ZoneIndex := 0 to High(FZones) do
    if Assigned(FZones[ZoneIndex]) and FZones[ZoneIndex].FNeedPath and (FZones[ZoneIndex].FDistance >= 0) then
    begin
      HopCount := OSWGeometry.Round(FZones[ZoneIndex].FDistance);
      SetLength(FZones[ZoneIndex].FTrackPoints, HopCount + 1);
      Previous := ZoneIndex;
      for I := HopCount downto 0 do
        if IsInRangeI(Previous, 0, High(FZones)) and Assigned(FZones[Previous]) then
          with FZones[Previous] do
          begin
            Self.FZones[ZoneIndex].FTrackPoints[HopCount - I].X := FCenterX;
            Self.FZones[ZoneIndex].FTrackPoints[HopCount - I].Y := FCenterY;
            Self.FZones[ZoneIndex].FTrackPoints[HopCount - I].Index := Previous;
            Self.FZones[ZoneIndex].FTrackPoints[HopCount - I].Flags := 1;
            Previous := FPrevious;
            if Previous < 0 then Break;
          end;

      if IncludeConnectionPaths then
        with FZones[ZoneIndex] do
        begin
          Previous := 0;
          while High(FTrackPoints) > Previous do
          begin
            SourceZone := FTrackPoints[Previous].Index;
            Target := FTrackPoints[Previous + 1].Index;
            if (SourceZone >= 0) and (Target >= 0) and not FZones[SourceZone].CheckTrace(Target) then
            begin
              GetZoneCenterWavePath(SourceZone, Target, FExitPoints);
              NewCount := High(FTrackPoints) + 1;
              Added := High(FExitPoints) + 1;
              NewCount := NewCount + Added;
              SetLength(FTrackPoints, NewCount);
              for I := NewCount - 1 downto Previous + Added + 1 do
                FTrackPoints[I] := FTrackPoints[I - Added];
              for I := Previous + 1 to Previous + Added do
                FTrackPoints[I] := FExitPoints[I - Previous - 1];
              Previous := Previous + Added + 1;
            end
            else Previous := Previous + 1;
          end;
        end;
      Result := True;
    end
    else Result := False;
end;
{ @end $7E0854 }

{ @routine $7E0D7C TXTopology_GetPath }
procedure TXTopology.GetPath;
begin
  GetPath(FPathQTIndex, FPathPriority, ctpoGreater);
end;
{ @end $7E0D7C }

{ @routine $7E0D8C TXTopology_BuildObjectPaths }
procedure TXTopology.GetPath(Level, Priority: Integer; Comparison: TXCollisionTestPriorityOption); // @identity BuildObjectPaths
var
  ApproachIndex: Integer;
  Row: Integer;
  Column, Index, Index1, CutLast, StartRow, StartColumn: Integer;
  Destination: Integer;
  CandidateZone: Integer;
  UnreferencedZoneSlot: Integer; // Preserves an unused native frame slot.
  SourceZone, HeadHint, TailHint, SavedPriority, RouteLast, CandidateIndex,
    PointCount, BoundaryIndex, ObjectCount, CellScale: Integer;
  StartX, StartZ, EndX, EndZ: Single;
  UnreferencedPathLocal: Single; // Preserves an unused native frame slot.
  Accessible, UnreferencedBlockedTail, ScanTail, RepairHead, RepairTail: Boolean;
  I, K, PreviousSourceZone: Integer;
  LinePoint, Waypoint, NextPoint, StartPoint, Previous, Hit, DestinationPosition: TAffineVector;
  Cell: TCellPoint;
  SavedComparison: TXCollisionTestPriorityOption;
  Arrow: Byte;
begin
  if (FPathGameObjects.Count <= 0) or not Assigned(FWorld) or not Assigned(TXWorld(FWorld).FPriorityProbe) then Exit;
  SavedPriority := GetCollisionInterface.Priority;
  SavedComparison := GetCollisionInterface.PriorityComparison;
  GetCollisionInterface.Priority := Priority;
  GetCollisionInterface.PriorityComparison := Comparison;
  for I := 0 to FPathGameObjects.Count - 1 do
    TXGameObject(FPathGameObjects.Get(I)).Tag := 0;

  Accessible := False;
  for I := 0 to FPathGameObjects.Count - 1 do
  begin
    DestinationPosition := TXGameObject(FPathGameObjects.Get(I)).FStateTargetPosition;
    with TXWorld(FWorld) do
    begin
      Cell := PositionToWorld(DestinationPosition);
      if not FPriorityProbe.TestPriorityWithWorld(Cell.X, Cell.Y) then
      begin
        if FPriorityProbe.GetUncollidedPosition(
          TXGameObject(FPathGameObjects.Get(I)).FStateTargetPosition, DestinationPosition, FPosSearchRadius) then
        begin
          TXGameObject(FPathGameObjects.Get(I)).SetStateTargetPosition(DestinationPosition);
          Accessible := True;
        end
        else TXGameObject(FPathGameObjects.Get(I)).Tag := -1;
      end
      else Accessible := True;
    end;
  end;
  if not Accessible then
    if TXWorld(FWorld).FPriorityProbe.GetUncollidedPosition(
      TXGameObject(FPathGameObjects.Get(0)).FStateTargetPosition, DestinationPosition, -1) then
    begin
      CellScale := Round(Sqrt(gProject.FMap.WorldResolution));
      DestinationPosition[0] := Math.Floor(CellScale * DestinationPosition[0]) / CellScale;
      DestinationPosition[2] := Math.Floor(CellScale * DestinationPosition[2]) / CellScale;
      for I := 0 to FPathGameObjects.Count - 1 do
      begin
        with TXGameObject(FPathGameObjects.Get(I)) do
        begin
          SetStateTargetPosition(VectorAdd(DestinationPosition, AffineVectorMake(Random / CellScale, 0, Random / CellScale)));
          Tag := 0;
        end;
      end;
    end;

  Index := -1;
  ObjectCount := FPathGameObjects.Count;
  for I := 0 to ObjectCount - 1 do
  begin
    with TXGameObject(FPathGameObjects.Get(I)) do
    if Tag = -1 then
      for K := Index + 1 to Index + ObjectCount do
      begin
        Arrow := GetStateTargetAngleLB;
        if ((Arrow <= 0) or (TXGameObject(FPathGameObjects.Get(K mod ObjectCount)).GetStateTargetAngleLB = Arrow)) and
          (TXGameObject(FPathGameObjects.Get(K mod ObjectCount)).Tag = 0) then
        begin
          TXGameObject(FPathGameObjects.Get(I)).SetStateTargetPosition(
            TXGameObject(FPathGameObjects.Get(K mod ObjectCount)).FStateTargetPosition);
          Index := K mod ObjectCount;
          Break;
        end;
      end;
  end;
  FindUncollidedPositions(Level);
  with TXWorld(FWorld) do
    if FPrioritiesDirty then RecalcAllQuadTrees;

  for I := 0 to High(FZones) do
    with FZones[I] do
    begin
      FBlocked := False;
      FNeedPath := False;
      FArea := 0;
      FPathObjectCount := 0;
    end;

  Index := 0;
  repeat
    with TXGameObject(FPathGameObjects.Get(Index)) do
    begin
      StartX := FStateTargetPosition[0];
      StartZ := FStateTargetPosition[2];
    end;
    Row := OSWGeometry.FastFloor(2 * StartX) + FWidth div 2;
    Column := OSWGeometry.FastFloor(2 * StartZ) + FHeight div 2;
    Destination := GetTopZonesMap(Row, Column);
    if IsInRangeI(Destination, 0, High(FZones)) and Assigned(FZones[Destination]) then
    begin
      FZones[Destination].FPathObjectCount := 1;
      FZones[Destination].FArea := Index;
      Index1 := Index + 1;
      for I := Index + 1 to FPathGameObjects.Count - 1 do
      begin
        with TXGameObject(FPathGameObjects.Get(I)) do
        begin
          StartX := FStateTargetPosition[0];
          StartZ := FStateTargetPosition[2];
        end;
        Row := OSWGeometry.FastFloor(2 * StartX) + FWidth div 2;
        Column := OSWGeometry.FastFloor(2 * StartZ) + FHeight div 2;
        CandidateZone := GetTopZonesMap(Row, Column);
        if CandidateZone = Destination then
        begin
          if I <> Index1 then FPathGameObjects.Exchange(Index1, I);
          Index1 := Index1 + 1;
          FZones[Destination].FPathObjectCount := FZones[Destination].FPathObjectCount + 1;
        end;
      end;
    end
    else Index1 := Index + 1;
    Index := Index1;
  until FPathGameObjects.Count - 1 < Index;

  Index := 0;
  repeat
    with TXGameObject(FPathGameObjects.Get(Index)) do
    begin
      StartX := FStateTargetPosition[0];
      StartZ := FStateTargetPosition[2];
    end;
    Row := OSWGeometry.FastFloor(2 * StartX) + FWidth div 2;
    Column := OSWGeometry.FastFloor(2 * StartZ) + FHeight div 2;
    Index1 := GetTopZonesMap(Row, Column);
    if IsInRangeI(Index1, 0, High(FZones)) and Assigned(FZones[Index1]) then
    begin
      for I := 0 to FZones[Index1].FPathObjectCount - 1 do
      begin
        with TXGameObject(FPathGameObjects.Get(Index + I)) do
        begin
          StartX := FPosition.FCoords[0];
          StartZ := FPosition.FCoords[2];
        end;
        Row := OSWGeometry.FastFloor(2 * StartX) + FWidth div 2;
        Column := OSWGeometry.FastFloor(2 * StartZ) + FHeight div 2;
        Destination := GetTopZonesMap(Row, Column);
        for K := I + 1 to FZones[Index1].FPathObjectCount - 1 do
        begin
          with TXGameObject(FPathGameObjects.Get(Index + K)) do
          begin
            StartX := FPosition.FCoords[0];
            StartZ := FPosition.FCoords[2];
          end;
          Row := OSWGeometry.FastFloor(2 * StartX) + FWidth div 2;
          Column := OSWGeometry.FastFloor(2 * StartZ) + FHeight div 2;
          CandidateZone := GetTopZonesMap(Row, Column);
          if CandidateZone < Destination then
          begin
            FPathGameObjects.Exchange(Index + I, Index + K);
            Destination := CandidateZone;
          end;
        end;
      end;
      Index := Index + FZones[Index1].FPathObjectCount;
    end
    else Index := Index + 1;
  until FPathGameObjects.Count - 1 < Index;

  for I := 0 to FPathGameObjects.Count - 1 do
  begin
    with TXGameObject(FPathGameObjects.Get(I)) do
    begin
      FMoveData.ClearPoints;
      StartX := FStateTargetPosition[0];
      StartZ := FStateTargetPosition[2];
    end;
    Row := Math.Floor(2 * StartX) + FWidth div 2;
    Column := Math.Floor(2 * StartZ) + FHeight div 2;
    Destination := GetTopZonesMap(Row, Column);
    if IsInRangeI(Destination, 0, High(FZones)) and Assigned(FZones[Destination]) then
      FZones[Destination].FBlocked := True;
  end;
  GetCollisionInterface.PriorityComparison := SavedComparison;

  for Destination := 0 to High(FZones) do
    if FZones[Destination].FBlocked then
    begin
      HeadHint := -1;
      TailHint := -1;
      PreviousSourceZone := -1;
      for I := 0 to High(FZones) do
        with FZones[I] do
        begin
          FNeedPath := False;
          FRegionBorder := False;
        end;
      for I := FZones[Destination].FArea to
        FZones[Destination].FArea + FZones[Destination].FPathObjectCount - 1 do
      begin
        with TXGameObject(FPathGameObjects.Get(I)) do
        begin
          if not FMoveData.FUseOverride then
          begin
            StartX := FPosition.FCoords[0];
            StartZ := FPosition.FCoords[2];
          end
          else
          begin
            StartX := FMoveData.FOverridePosition[0];
            StartZ := FMoveData.FOverridePosition[2];
          end;
        end;
        Row := OSWGeometry.FastFloor(2 * StartX) + FWidth div 2;
        Column := OSWGeometry.FastFloor(2 * StartZ) + FHeight div 2;
        Index := GetTopZonesMap(Row, Column);
        if IsInRangeI(Index, 0, High(FZones)) and Assigned(FZones[Index]) then
          FZones[Index].FNeedPath := True;
      end;
      GetGraphWavePath(Destination, True);
      for I := 0 to High(FZones) do
        with FZones[I] do
        begin
          if FNeedPath then MinimizeTrackPoints(FTrackPoints);
        end;

      for I := FZones[Destination].FArea to
        FZones[Destination].FArea + FZones[Destination].FPathObjectCount - 1 do
      begin
        with TXGameObject(FPathGameObjects.Get(I)) do
        begin
          if not FMoveData.FUseOverride then
            StartPoint := AffineVectorMake(FPosition.FCoords[0], 0, FPosition.FCoords[2])
          else StartPoint := FMoveData.FOverridePosition;
          DestinationPosition := FStateTargetPosition;
          StartX := StartPoint[0];
          StartZ := StartPoint[2];
          Row := Math.Floor(2 * StartX) + FWidth div 2;
          Column := Math.Floor(2 * StartZ) + FHeight div 2;
          SourceZone := GetTopZonesMap(Row, Column);
          if IsInRangeI(SourceZone, 0, High(FZones)) and Assigned(FZones[SourceZone]) and
             (High(FZones[SourceZone].FTrackPoints) >= 0) then
          begin
            if (PreviousSourceZone >= 0) and (SourceZone <> PreviousSourceZone) then
            begin
              HeadHint := -1;
              TailHint := -1;
              PreviousSourceZone := SourceZone;
            end;
            if (((HeadHint = -1) and (TailHint = -1)) or (TailHint = 0)) and
              TraceLine(Level, StartPoint[0], StartPoint[2], DestinationPosition[0], DestinationPosition[2]) then
            begin
              FMoveData.AddPoint(StartPoint);
              if VectorDistance2D(StartPoint, DestinationPosition) > 0.000001 then FMoveData.AddPoint(DestinationPosition);
              if (HeadHint = -1) and (TailHint = -1) then
              begin
                HeadHint := 0;
                TailHint := 0;
              end;
            end
            else
            begin
              with FZones[SourceZone] do
                if not FRegionBorder then
                begin
                  SmoothTrackPoints(FTrackPoints, FTopologyQTIndex, False);
                  AvoidIrregularCollision(FTrackPoints, Level);
                  FRegionBorder := True;
                end;
              FMoveData.AddPoint(StartPoint);
              for K := 0 to High(FZones[SourceZone].FTrackPoints) do
                if FZones[SourceZone].FTrackPoints[K].Flags <> 0 then
                begin
                  LinePoint := AffineVectorMake(FZones[SourceZone].FTrackPoints[K].X, 0,
                    FZones[SourceZone].FTrackPoints[K].Y);
                  FMoveData.AddPoint(LinePoint);
                end;
              FMoveData.AddPoint(DestinationPosition);
              ScanTail := True;
              RepairHead := True;
              RepairTail := True;

              if ScanTail then
              begin
              if TailHint <= 0 then
              begin
                for Index := FMoveData.GetPointCount - 2 downto 0 do
                begin
                  LinePoint := FMoveData.GetPointsInfo(Index).Position;
                  if not TraceLine(Level, DestinationPosition[0], DestinationPosition[2], LinePoint[0], LinePoint[2]) then
                  begin
                    UnreferencedBlockedTail := False;
                    Break;
                  end;
                end;
                Index := Index + 1;
                if TailHint < 0 then TailHint := Index;
              end
              else
              begin
                Index := FMoveData.GetPointCount - 1;
                if FMoveData.GetPointCount > TailHint then
                begin
                  LinePoint := FMoveData.GetPointsInfo(TailHint).Position;
                  if not TraceLine(Level, DestinationPosition[0], DestinationPosition[2], LinePoint[0], LinePoint[2]) then
                  begin
                    Index := FMoveData.GetPointCount - 1;
                    for K := TailHint + 1 to FMoveData.GetPointCount - 2 do
                    begin
                      LinePoint := FMoveData.GetPointsInfo(K).Position;
                      if TraceLine(Level, LinePoint[0], LinePoint[2], DestinationPosition[0], DestinationPosition[2]) then
                      begin
                        Index := K;
                        Break;
                      end;
                    end;
                  end
                  else
                  begin
                    Index := 1;
                    for K := TailHint - 1 downto 1 do
                    begin
                      LinePoint := FMoveData.GetPointsInfo(K).Position;
                      if not TraceLine(Level, LinePoint[0], LinePoint[2], DestinationPosition[0], DestinationPosition[2]) then
                      begin
                        Index := K + 1;
                        Break;
                      end;
                    end;
                  end;
                end;
              end;
              if FMoveData.GetPointCount - 1 > Index then
                for K := FMoveData.GetPointCount - 2 downto Index + 1 do
                  FMoveData.DeletePoint(K)
              else
              begin
                if RepairTail then
                begin
                  RouteLast := High(FZones[SourceZone].FTrackPoints);
                  PointCount := FMoveData.GetPointCount;
                  Index := -1;
                  BoundaryIndex := -1;
                  if PointCount > 2 then
                  begin
                    LinePoint := FMoveData.GetPointsInfo(PointCount - 3).Position;
                    StartRow := OSWGeometry.FastFloor(2 * LinePoint[0]) + FWidth div 2;
                    StartColumn := OSWGeometry.FastFloor(2 * LinePoint[2]) + FHeight div 2;
                    if GetTopZonesMap(StartRow, StartColumn) <> Destination then
                    begin
                      BoundaryIndex := PointCount - 3;
                      for K := High(FZones[SourceZone].FTrackPoints) - 1 downto 0 do
                        if (FZones[SourceZone].FTrackPoints[K].Flags <> 0) and
                          (FZones[SourceZone].FTrackPoints[K].X = LinePoint[0]) and
                          (FZones[SourceZone].FTrackPoints[K].Y = LinePoint[2]) then
                        begin
                          Index := K;
                          Break;
                        end;
                      CandidateIndex := -1;
                      if Index >= 0 then
                        for K := RouteLast - 2 downto Index do
                        begin
                          LinePoint := AffineVectorMake(FZones[SourceZone].FTrackPoints[K].X, 0,
                            FZones[SourceZone].FTrackPoints[K].Y);
                          if TraceLine(Level, LinePoint[0], LinePoint[2],
                            FZones[SourceZone].FTrackPoints[Index].X, FZones[SourceZone].FTrackPoints[Index].Y) then
                          begin
                            CandidateIndex := K;
                            Break;
                          end;
                        end;
                    end
                    else
                    begin
                      CandidateIndex := -1;
                      BoundaryIndex := PointCount - 2;
                      for K := High(FZones[SourceZone].FTrackPoints) - 1 downto 0 do
                        if FZones[SourceZone].FTrackPoints[K].Flags <> 0 then
                        begin
                          BoundaryIndex := BoundaryIndex - 1;
                          StartRow := OSWGeometry.FastFloor(2 * FZones[SourceZone].FTrackPoints[K].X) + FWidth div 2;
                          StartColumn := OSWGeometry.FastFloor(2 * FZones[SourceZone].FTrackPoints[K].Y) + FHeight div 2;
                          if GetTopZonesMap(StartRow, StartColumn) <> Destination then
                          begin
                            Index := K;
                            CandidateIndex := K;
                            Break;
                          end;
                        end;
                    end;
                  end;
                  if (CandidateIndex >= 0) and TraceLine(Level, DestinationPosition[0], DestinationPosition[2],
                    FZones[SourceZone].FTrackPoints[CandidateIndex].X,
                    FZones[SourceZone].FTrackPoints[CandidateIndex].Y) then
                  begin
                    Index1 := CandidateIndex;
                    for K := CandidateIndex downto 0 do
                    begin
                      if (FZones[SourceZone].FTrackPoints[K].X = FMoveData.GetPointsInfo(BoundaryIndex).Position[0]) and
                        (FZones[SourceZone].FTrackPoints[K].Y = FMoveData.GetPointsInfo(BoundaryIndex).Position[2]) then
                        BoundaryIndex := BoundaryIndex - 1;
                      if not TraceLine(Level, DestinationPosition[0], DestinationPosition[2],
                        FZones[SourceZone].FTrackPoints[K].X, FZones[SourceZone].FTrackPoints[K].Y) then Break;
                      if not TraceLine(Level, FMoveData.GetPointsInfo(BoundaryIndex).Position[0],
                        FMoveData.GetPointsInfo(BoundaryIndex).Position[2],
                        FZones[SourceZone].FTrackPoints[K].X, FZones[SourceZone].FTrackPoints[K].Y) then Break;
                      Index1 := K;
                    end;
                    for K := RouteLast - 1 downto Index1 do
                      if (FZones[SourceZone].FTrackPoints[K].X = FMoveData.GetPointsInfo(PointCount - 3).Position[0]) and
                        (FZones[SourceZone].FTrackPoints[K].Y = FMoveData.GetPointsInfo(PointCount - 3).Position[2]) then
                      begin
                        FMoveData.DeletePoint(PointCount - 3);
                        PointCount := FMoveData.GetPointCount;
                      end;
                    LinePoint[0] := FZones[SourceZone].FTrackPoints[Index1].X;
                    LinePoint[2] := FZones[SourceZone].FTrackPoints[Index1].Y;
                    FMoveData.GetPointsInfo(PointCount - 2).Position := LinePoint;
                  end
                  else
                  begin
                    StartX := FStateTargetPosition[0];
                    StartZ := FStateTargetPosition[2];
                    EndX := FMoveData.GetPointsInfo(PointCount - 2).Position[0];
                    EndZ := FMoveData.GetPointsInfo(PointCount - 2).Position[2];
                    if not TraceLine(FTopologyQTIndex, StartX, StartZ, EndX, EndZ) then
                    begin
                      StartRow := OSWGeometry.FastFloor(2 * StartX) + FWidth div 2;
                      StartColumn := OSWGeometry.FastFloor(2 * StartZ) + FHeight div 2;
                      GetPathToZoneCenter(StartRow, StartColumn, Destination, FZones[Destination].FExitPoints);
                      RouteLast := FMoveData.GetPointCount;
                      Index1 := RouteLast - 2;
                      if RouteLast > 2 then
                      begin
                        LinePoint := FMoveData.GetPointsInfo(RouteLast - 3).Position;
                        for K := 0 to High(FZones[Destination].FExitPoints) do
                        begin
                          Waypoint := AffineVectorMake(FZones[Destination].FExitPoints[K].X, 0,
                            FZones[Destination].FExitPoints[K].Y);
                          FMoveData.InsertPoint(RouteLast - 1, Waypoint);
                          if TraceLine(Level, LinePoint[0], LinePoint[2], Waypoint[0], Waypoint[2]) then
                          begin
                            FMoveData.DeletePoint(RouteLast - 2);
                            Break;
                          end;
                        end;
                      end;
                      CutLast := FMoveData.GetPointCount - 1;
                    end
                    else
                    begin
                      Index1 := FMoveData.GetPointCount - 2;
                      CutLast := FMoveData.GetPointCount - 1;
                    end;
                    Cell := TXWorld(FWorld).PositionToWorld(FMoveData.GetPointsInfo(Index1).Position);
                    while (Index1 > 0) and
                      not TXWorld(FWorld).FPriorityProbe.TestPriorityWithWorld(Cell.X, Cell.Y) do
                    begin
                      Index1 := Index1 - 1;
                      Cell := TXWorld(FWorld).PositionToWorld(FMoveData.GetPointsInfo(Index1).Position);
                    end;
                    SetLength(FZones[Destination].FExitPoints, CutLast - Index1 + 1);
                    for K := Index1 to CutLast do
                    begin
                      FZones[Destination].FExitPoints[K - Index1].X := FMoveData.GetPointsInfo(Index1).Position[0];
                      FZones[Destination].FExitPoints[K - Index1].Y := FMoveData.GetPointsInfo(Index1).Position[2];
                      FZones[Destination].FExitPoints[K - Index1].Flags := 1;
                      FMoveData.DeletePoint(Index1);
                    end;
                    AvoidIrregularCollision(FZones[Destination].FExitPoints, Level);
                    for K := 0 to High(FZones[Destination].FExitPoints) do
                    begin
                      LinePoint := AffineVectorMake(FZones[Destination].FExitPoints[K].X, 0,
                        FZones[Destination].FExitPoints[K].Y);
                      FMoveData.InsertPoint(Index1 + K, LinePoint);
                    end;
                  end;
                end;
              end;

              if HeadHint < 0 then
              begin
                for Index := 1 to FMoveData.GetPointCount - 1 do
                begin
                  LinePoint := FMoveData.GetPointsInfo(Index).Position;
                  if not TraceLine(Level, StartPoint[0], StartPoint[2], LinePoint[0], LinePoint[2]) then Break;
                end;
                Index := Index - 1;
                HeadHint := Index;
              end
              else
              begin
                Index := 0;
                if FMoveData.GetPointCount > HeadHint then
                  LinePoint := FMoveData.GetPointsInfo(HeadHint).Position
                else LinePoint := FMoveData.GetPointsInfo(FMoveData.GetPointCount - 1).Position;
                if not TraceLine(Level, StartPoint[0], StartPoint[2], LinePoint[0], LinePoint[2]) then
                begin
                  for K := HeadHint - 1 downto 1 do
                    if K < FMoveData.GetPointCount then
                    begin
                      LinePoint := FMoveData.GetPointsInfo(K).Position;
                      if TraceLine(Level, StartPoint[0], StartPoint[2], LinePoint[0], LinePoint[2]) then
                      begin
                        Index := K;
                        Break;
                      end;
                    end;
                end
                else
                begin
                  if FMoveData.GetPointCount > HeadHint then Index := HeadHint
                  else Index := FMoveData.GetPointCount - 1;
                  for K := HeadHint + 1 to FMoveData.GetPointCount - 1 do
                  begin
                    LinePoint := FMoveData.GetPointsInfo(K).Position;
                    if not TraceLine(Level, LinePoint[0], LinePoint[2], StartPoint[0], StartPoint[2]) then
                    begin
                      Index := K - 1;
                      Break;
                    end;
                  end;
                end;
              end;
              if Index > 0 then
                for K := Index - 1 downto 1 do FMoveData.DeletePoint(K)
              else
              begin
                if RepairHead then
                begin
                  Index := -1;
                  BoundaryIndex := -1;
                  CandidateIndex := -1;
                  if FMoveData.GetPointCount > 2 then
                  begin
                    LinePoint := FMoveData.GetPointsInfo(2).Position;
                    StartRow := OSWGeometry.FastFloor(2 * LinePoint[0]) + FWidth div 2;
                    StartColumn := OSWGeometry.FastFloor(2 * LinePoint[2]) + FHeight div 2;
                    if GetTopZonesMap(StartRow, StartColumn) <> SourceZone then
                    begin
                      BoundaryIndex := 2;
                      for K := 1 to High(FZones[SourceZone].FTrackPoints) do
                        if (FZones[SourceZone].FTrackPoints[K].Flags <> 0) and
                          (FZones[SourceZone].FTrackPoints[K].X = LinePoint[0]) and
                          (FZones[SourceZone].FTrackPoints[K].Y = LinePoint[2]) then
                        begin
                          Index := K;
                          Break;
                        end;
                      if Index >= 0 then
                        for K := 1 to Index do
                        begin
                          LinePoint := AffineVectorMake(FZones[SourceZone].FTrackPoints[K].X, 0,
                            FZones[SourceZone].FTrackPoints[K].Y);
                          if TraceLine(Level, LinePoint[0], LinePoint[2],
                            FZones[SourceZone].FTrackPoints[Index].X, FZones[SourceZone].FTrackPoints[Index].Y) then
                          begin
                            CandidateIndex := K;
                            Break;
                          end;
                        end;
                    end
                    else
                    begin
                      BoundaryIndex := 1;
                      for K := 1 to High(FZones[SourceZone].FTrackPoints) do
                        if FZones[SourceZone].FTrackPoints[K].Flags <> 0 then
                        begin
                          BoundaryIndex := BoundaryIndex + 1;
                          StartRow := OSWGeometry.FastFloor(2 * FZones[SourceZone].FTrackPoints[K].X) + FWidth div 2;
                          StartColumn := OSWGeometry.FastFloor(2 * FZones[SourceZone].FTrackPoints[K].Y) + FHeight div 2;
                          if GetTopZonesMap(StartRow, StartColumn) <> SourceZone then
                          begin
                            Index := K;
                            CandidateIndex := K;
                            Break;
                          end;
                        end;
                    end;
                  end;

                  if (CandidateIndex >= 0) and TraceLine(Level, StartPoint[0], StartPoint[2],
                    FZones[SourceZone].FTrackPoints[CandidateIndex].X,
                    FZones[SourceZone].FTrackPoints[CandidateIndex].Y) then
                  begin
                    Index1 := CandidateIndex;
                    for K := CandidateIndex to High(FZones[SourceZone].FTrackPoints) do
                    begin
                      if (FZones[SourceZone].FTrackPoints[K].X = FMoveData.GetPointsInfo(BoundaryIndex).Position[0]) and
                        (FZones[SourceZone].FTrackPoints[K].Y = FMoveData.GetPointsInfo(BoundaryIndex).Position[2]) then
                        BoundaryIndex := BoundaryIndex + 1;
                      if not TraceLine(Level, StartPoint[0], StartPoint[2],
                        FZones[SourceZone].FTrackPoints[K].X, FZones[SourceZone].FTrackPoints[K].Y) then Break;
                      if not TraceLine(Level, FMoveData.GetPointsInfo(BoundaryIndex).Position[0],
                        FMoveData.GetPointsInfo(BoundaryIndex).Position[2],
                        FZones[SourceZone].FTrackPoints[K].X, FZones[SourceZone].FTrackPoints[K].Y) then Break;
                      Index1 := K;
                    end;
                    for K := 1 to Index1 do
                      if (FZones[SourceZone].FTrackPoints[K].X = FMoveData.GetPointsInfo(2).Position[0]) and
                        (FZones[SourceZone].FTrackPoints[K].Y = FMoveData.GetPointsInfo(2).Position[2]) then
                        FMoveData.DeletePoint(2);
                    LinePoint[0] := FZones[SourceZone].FTrackPoints[Index1].X;
                    LinePoint[2] := FZones[SourceZone].FTrackPoints[Index1].Y;
                    FMoveData.GetPointsInfo(1).Position := LinePoint;
                  end
                  else
                  begin
                    StartX := StartPoint[0];
                    StartZ := StartPoint[2];
                    EndX := FMoveData.GetPointsInfo(1).Position[0];
                    EndZ := FMoveData.GetPointsInfo(1).Position[2];
                    if not TraceLine(FTopologyQTIndex, StartX, StartZ, EndX, EndZ) then
                    begin
                      StartRow := OSWGeometry.FastFloor(2 * StartX) + FWidth div 2;
                      StartColumn := OSWGeometry.FastFloor(2 * StartZ) + FHeight div 2;
                      GetPathToZoneCenter(StartRow, StartColumn, SourceZone, FZones[SourceZone].FExitPoints);
                      RouteLast := FMoveData.GetPointCount;
                      Index1 := 0;
                      if RouteLast > 2 then
                      begin
                        LinePoint := FMoveData.GetPointsInfo(2).Position;
                        for K := 0 to High(FZones[SourceZone].FExitPoints) do
                        begin
                          Waypoint := AffineVectorMake(FZones[SourceZone].FExitPoints[K].X, 0,
                            FZones[SourceZone].FExitPoints[K].Y);
                          FMoveData.InsertPoint(K + 1, Waypoint);
                          if TraceLine(Level, LinePoint[0], LinePoint[2], Waypoint[0], Waypoint[2]) then
                          begin
                            FMoveData.DeletePoint(K + 2);
                            Break;
                          end;
                        end;
                      end;
                      CutLast := FMoveData.GetPointCount + 1 - RouteLast;
                    end
                    else
                    begin
                      Index1 := 0;
                      CutLast := 1;
                    end;

                    Cell := TXWorld(FWorld).PositionToWorld(FMoveData.GetPointsInfo(CutLast).Position);
                    while (FMoveData.GetPointCount - 1 > CutLast) and
                      not TXWorld(FWorld).FPriorityProbe.TestPriorityWithWorld(Cell.X, Cell.Y) do
                    begin
                      CutLast := CutLast + 1;
                      Cell := TXWorld(FWorld).PositionToWorld(FMoveData.GetPointsInfo(CutLast).Position);
                    end;
                    SetLength(FZones[Destination].FExitPoints, CutLast - Index1 + 1);
                    for K := Index1 to CutLast do
                    begin
                      FZones[Destination].FExitPoints[K - Index1].X := FMoveData.GetPointsInfo(Index1).Position[0];
                      FZones[Destination].FExitPoints[K - Index1].Y := FMoveData.GetPointsInfo(Index1).Position[2];
                      FZones[Destination].FExitPoints[K - Index1].Flags := 1;
                      FMoveData.DeletePoint(Index1);
                    end;
                    AvoidIrregularCollision(FZones[Destination].FExitPoints, Level);
                    for K := 0 to High(FZones[Destination].FExitPoints) do
                    begin
                      StartPoint := AffineVectorMake(FZones[Destination].FExitPoints[K].X, 0,
                        FZones[Destination].FExitPoints[K].Y);
                      FMoveData.InsertPoint(Index1 + K, StartPoint);
                    end;

                    Cell := TXWorld(FWorld).PositionToWorld(FMoveData.GetPointsInfo(0).Position);
                    Accessible := GetCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y);
                    ApproachIndex := 0;
                    while not Accessible and (FMoveData.GetPointCount - 1 > Index1) do
                    begin
                      Waypoint := FMoveData.GetPointsInfo(ApproachIndex).Position;
                      NextPoint := FMoveData.GetPointsInfo(ApproachIndex + 1).Position;
                      Accessible := TraceLine(Level, Waypoint[0], Waypoint[2], NextPoint[0], NextPoint[2],
                        Previous[0], Previous[2], Hit[0], Hit[2]);
                      if VectorDistance(Hit, Waypoint) > 0 then Break;
                      ApproachIndex := ApproachIndex + 1;
                    end;
                    if ApproachIndex > 0 then
                    begin
                      for K := ApproachIndex downto 1 do FMoveData.DeletePoint(K);
                      FMoveData.InsertPoint(1, Hit);
                    end;
                  end;
                  if HeadHint = 0 then HeadHint := -1;
                end;
              end;
              end;
            end;
            PreviousSourceZone := GetTopZonesMap(Row, Column);
          end;
        end;
        TXGameObject(FPathGameObjects.Get(I)).FMoveData.SetCurrentPointIndex(-1);
      end;
    end;

  GetCollisionInterface.Priority := SavedPriority;
  FreePathData;
end;
{ @end $7E0D8C }

{ @routine $7E34DC TXTopology_GetGraphDistance }
function TXTopology.GetGraphDistance(stind, endind, maxdist: Integer): Integer;
var
  Distance, Changed, Index, Neighbour: Integer;
begin
  if stind = endind then
  begin
    Result := 0;
    Exit;
  end;

  if IsInRangeI(stind, 0, High(FZones)) and IsInRangeI(endind, 0, High(FZones)) and
     Assigned(FZones[stind]) and Assigned(FZones[endind]) then
  begin
    for Index := Low(FZones) to High(FZones) do
      if Assigned(FZones[Index]) then
        with FZones[Index] do
        begin
          FDistance := -1;
          FPrevious := -1;
          FChecked := False;
        end;

    FZones[stind].FDistance := 0;
    Distance := 0;
    Changed := 1;
    while (Changed > 0) and (FZones[endind].FDistance < 0) and
          ((maxdist < 0) or (Distance < maxdist)) do
    begin
      Changed := 0;
      for Index := Low(FZones) to High(FZones) do
        if Assigned(FZones[Index]) then
          with FZones[Index] do
            if (Distance = FDistance) and not FChecked then
            begin
              for Neighbour := Low(FNeighbours) to High(FNeighbours) do
                if IsInRangeI(FNeighbours[Neighbour].Zone, 0, High(FZones)) and
                   Assigned(FZones[FNeighbours[Neighbour].Zone]) and
                   (FZones[FNeighbours[Neighbour].Zone].FDistance < 0) then
                  FZones[FNeighbours[Neighbour].Zone].FDistance := Distance + 1;
              FChecked := True;
              Changed := Changed + 1;
            end;
      Distance := Distance + 1;
    end;
    Result := OSWGeometry.Round(FZones[endind].FDistance);
  end
  else
    Result := -1;
end;
{ @end $7E34DC }

{ @routine $7E3680 TXTopology_GetPathDistance }
function TXTopology.GetPathDistance(stx, sty, endx, endy: Single; birregular: Boolean): Single;
var
  StartZone, FinishZone, Level: Integer;
  Start, Finish: TAffineVector;
  StartCell, FinishCell: TCellPoint;
  Index, Last, SavedPriority: Integer;
begin
  if not Assigned(FWorld) or not Assigned(TXWorld(FWorld).FPriorityProbe) then
  begin
    Result := -1;
    Exit;
  end;
  Start := AffineVectorMake(stx, 0, sty);
  Finish := AffineVectorMake(endx, 0, endy);
  StartCell := TXWorld(FWorld).PositionToWorld(Start);
  FinishCell := TXWorld(FWorld).PositionToWorld(Finish);
  StartZone := GetTopZonesMap(StartCell.X, StartCell.Y);
  FinishZone := GetTopZonesMap(FinishCell.X, FinishCell.Y);
  if IsInRangeI(StartZone, 0, High(FZones)) and IsInRangeI(FinishZone, 0, High(FZones)) and
     Assigned(FZones[StartZone]) and Assigned(FZones[FinishZone]) then
  begin
    if birregular then
      Level := FPathQTIndex
    else
      Level := FTopologyQTIndex;
    if TraceLine(Level, Start[0], Start[2], Finish[0], Finish[2]) then
      Result := VectorDistance2D(Start, Finish)
    else
    begin
      for Index := Low(FZones) to High(FZones) do
        if Assigned(FZones[Index]) then
          FZones[Index].FNeedPath := False;
      FZones[StartZone].FNeedPath := True;
      GetGraphWavePath(FinishZone, True);
      with FZones[StartZone] do
      begin
        SmoothTrackPoints(FTrackPoints, FTopologyQTIndex, False);
        if birregular then
        begin
          SavedPriority := GetCollisionInterface.Priority;
          GetCollisionInterface.Priority := FPathPriority;
          AvoidIrregularCollision(FTrackPoints, Level);
          GetCollisionInterface.Priority := SavedPriority;
        end;
        if High(FTrackPoints) >= 0 then
        begin
          Result := Sqrt(Sqr(stx - FTrackPoints[0].X) + Sqr(sty - FTrackPoints[0].Y));
          for Index := 0 to High(FTrackPoints) - 1 do
            Result := Sqrt(Sqr(FTrackPoints[Index + 1].X - FTrackPoints[Index].X) +
                           Sqr(FTrackPoints[Index + 1].Y - FTrackPoints[Index].Y)) + Result;
          Last := High(FTrackPoints);
          Result := Sqrt(Sqr(endx - FTrackPoints[Last].X) + Sqr(endy - FTrackPoints[Last].Y)) + Result;
        end
        else
          Result := -1;
      end;
    end;
  end
  else
    Result := -1;
end;
{ @end $7E3680 }

{ @routine $7E38C4 TXTopology_FreePathData }
procedure TXTopology.FreePathData;
var
  Index: Integer;
begin
  for Index := 0 to High(FZones) do
    if Assigned(FZones[Index]) then
    begin
      SetLength(FZones[Index].FTrackPoints, 0);
      SetLength(FZones[Index].FExitPoints, 0);
    end;
end;
{ @end $7E38C4 }

{ @routine $7E3920 TXTopology_SaveToBinFile }
procedure TXTopology.SaveToBinFile(const filename: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(filename, fmCreate, False);
  try
    if Assigned(Stream) then
      SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $7E3920 }

{ @routine $7E3970 TXTopology_SaveToBinStream }
procedure TXTopology.SaveToBinStream(Stream: TStream);
var
  Row, Column: Integer;
  Count, PlayerIndex, ObjectID, Version: Integer;
  Group: TXGroup;
begin
  if Assigned(Stream) then
  begin
    Stream.Write(FWidth, SizeOf(FWidth));
    Stream.Write(FHeight, SizeOf(FHeight));
    Stream.Write(FZoneSize, SizeOf(FZoneSize));
    Stream.Write(FMaxZoneSize, SizeOf(FMaxZoneSize));
    Stream.Write(FTopologyPriority, SizeOf(FTopologyPriority));
    Stream.Write(FPathPriority, SizeOf(FPathPriority));
    Stream.Write(FTopologyQTIndex, SizeOf(FTopologyQTIndex));
    Stream.Write(FPathQTIndex, SizeOf(FPathQTIndex));
    Stream.Write(FPosSearchRadius, SizeOf(FPosSearchRadius));
    Stream.Write(FBufferSize, SizeOf(FBufferSize));
    Stream.Write(FConnectionRadius, SizeOf(FConnectionRadius));
    Count := FPathGameObjects.Count;
    Stream.Write(Count, SizeOf(Count));
    for Row := 0 to Count - 1 do
    begin
      ObjectID := TXGameObject(FPathGameObjects[Row]).FUniqueID;
      Stream.Write(ObjectID, SizeOf(ObjectID));
    end;
    Count := FPathGroups.Count;
    Stream.Write(Count, SizeOf(Count));
    for Row := 0 to Count - 1 do
    begin
      Group := TXGroup(FPathGroups[Row]);
      PlayerIndex := TXPlayer(Group.GetPlayer).GetPlayerIndex;
      Stream.Write(PlayerIndex, SizeOf(PlayerIndex));
      SaveStrStream(Stream, Group.StoredGroupName);
    end;
    for Row := 0 to FWidth - 1 do
      for Column := 0 to FHeight - 1 do
      begin
        Count := FZoneIndex[Row, Column];
        Stream.Write(Count, SizeOf(Count));
      end;
    for Row := 0 to FWidth - 1 do
      for Column := 0 to FHeight - 1 do
      begin
        Count := FRoutingIndex[Row, Column];
        Stream.Write(Count, SizeOf(Count));
      end;
    for Row := 0 to FWidth - 1 do
      for Column := 0 to FHeight - 1 do
      begin
        Count := FZonePairs[Row, Column].First;
        Stream.Write(Count, SizeOf(Count));
        Count := FZonePairs[Row, Column].Second;
        Stream.Write(Count, SizeOf(Count));
      end;
    Count := High(FZones) + 1;
    Stream.Write(Count, SizeOf(Count));
    for Row := 0 to Count - 1 do
      if Assigned(FZones[Row]) then
        FZones[Row].SaveToBinStream(Stream);
    Version := 0;
    Stream.Write(Version, SizeOf(Version));
  end;
end;
{ @end $7E3970 }

{ @routine $7E3C94 TXTopology_LoadFromBinFile }
procedure TXTopology.LoadFromBinFile(const filename: AnsiString);
var
  Stream: TStream;
begin
  Stream := nil;
  if FileStreamExists(filename) then
    try
      Stream := CreateFileStream(filename, $20, False);
      if Assigned(Stream) then
        LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
end;
{ @end $7E3C94 }

{ @routine $7E3CF4 TXTopology_LoadFromBinStream }
procedure TXTopology.LoadFromBinStream(Stream: TStream);
var
  I, J: Integer;
  Count, PlayerIndex, ObjectID, Version: Integer;
  GameObject: TXGameObject;
  Group: TXGroup;
  GroupName: AnsiString;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(FWidth, SizeOf(FWidth));
    Stream.Read(FHeight, SizeOf(FHeight));
    if FWidth < 0 then FWidth := 0;
    if FHeight < 0 then FHeight := 0;
    Stream.Read(FZoneSize, SizeOf(FZoneSize));
    Stream.Read(FMaxZoneSize, SizeOf(FMaxZoneSize));
    Stream.Read(FTopologyPriority, SizeOf(FTopologyPriority));
    Stream.Read(FPathPriority, SizeOf(FPathPriority));
    Stream.Read(FTopologyQTIndex, SizeOf(FTopologyQTIndex));
    Stream.Read(FPathQTIndex, SizeOf(FPathQTIndex));
    Stream.Read(FPosSearchRadius, SizeOf(FPosSearchRadius));
    Stream.Read(FBufferSize, SizeOf(FBufferSize));
    if FBufferSize < 0 then FBufferSize := 0;
    Stream.Read(FConnectionRadius, SizeOf(FConnectionRadius));
    Stream.Read(Count, SizeOf(Count));
    if Count < 0 then Count := 0;
    FPathGameObjects.Clear;
    for I := 0 to Count - 1 do
    begin
      Stream.Read(ObjectID, SizeOf(ObjectID));
      if Assigned(gProject) and Assigned(gProject.FPlayers) then
      begin
        GameObject := gProject.FPlayers.GetGameObjectByUniqID(ObjectID);
        if Assigned(GameObject) then
          FPathGameObjects.Add(GameObject);
      end;
    end;
    Stream.Read(Count, SizeOf(Count));
    if Count < 0 then Count := 0;
    FPathGroups.Clear;
    for I := 0 to Count - 1 do
    begin
      Stream.Read(PlayerIndex, SizeOf(PlayerIndex));
      GroupName := LoadStrStream(Stream);
      if Assigned(gProject) and Assigned(gProject.FPlayers) and
         (PlayerIndex >= 0) and (PlayerIndex < gProject.FPlayers.Count) then
      begin
        Group := TXGroups(gProject.FPlayers.GetPlayer(PlayerIndex).FGroups).GetGroupByName(GroupName);
        if Assigned(Group) then
          FPathGroups.Add(Group);
      end;
    end;
    SetLength(FZoneIndex, FWidth, FHeight);
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        Stream.Read(Count, SizeOf(Count));
        FZoneIndex[I, J] := Count;
      end;
    SetLength(FRoutingIndex, FWidth, FHeight);
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        Stream.Read(Count, SizeOf(Count));
        FRoutingIndex[I, J] := Count;
      end;
    SetLength(FZonePairs, FWidth, FHeight);
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        Stream.Read(Count, SizeOf(Count));
        FZonePairs[I, J].First := Count;
        Stream.Read(Count, SizeOf(Count));
        FZonePairs[I, J].Second := Count;
      end;
    for I := High(FZones) downto 0 do
      FZones[I].Free;
    Stream.Read(Count, SizeOf(Count));
    if Count < 0 then Count := 0;
    SetLength(FZones, Count);
    for I := 0 to Count - 1 do
    begin
      FZones[I] := TXTopZone.Create(Self);
      FZones[I].LoadFromBinStream(Stream);
    end;
    Stream.Read(Version, SizeOf(Version));
  end;
end;
{ @end $7E3CF4 }

// @unit-initialization $7E4130
// @unit-finalization $7E4100
initialization
finalization
end.
