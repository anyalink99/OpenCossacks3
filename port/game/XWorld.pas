unit XWorld;
{$I oc3.inc}
{ Native unit XWorld (code 0x7D715C..0x7D9D00): the collision/path cell world. Classes and field layout from
  port/decl/XWorld.pas; method roles from the Linux build's symbol names (TXWorld.SetSize, PositionToWorld,
  WorldToPosition, AddQuadTree, RecalcQuadTree, ...). Methods keep their native Sub_<VA8> names (other units call
  them so). Runtime data only (nothing of TXWorld is streamed by this unit). }

interface

uses
  Classes, Types, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, XPathTypes, XPath, XCollisionMask, XTrackNode,
  XTopology, XCollisionTags;

type
  TXCell = class(TPersistentObjectList)
  public
    FTag: Integer;                               { 1C }
    constructor Create; override;                { 0x7D715C }
  end;

  TXWorldCells = array of array of TXCell;
  TX3DArray = array of array of array of Integer;

  TXQuadTree = record
    Priority: Integer;                           { 00 }
    Comparison: Byte;                            { 04 }
    Blocks: TX3DArray;                           { 08 }
  end;
  TXQuadTrees = array of TXQuadTree;

  PXAStarCellArray = ^TXAStarCellArray;
  PXPathCellChangedArray = ^TXPathCellChangedArray;

  TXWorld = class(TObject)
  public
    FWidth: Integer;                             { 04 }
    FHeight: Integer;                            { 08 }
    FCells: TXWorldCells;                        { 0C }
    FField0582: TXAStarCellArray;                { 10 path cells }
    FCellSize: Word;                             { 14 }
    FMaxPathCost: Integer;                       { 18 }
    FBlockSize: Integer;                         { 1C }
    FField0229: TXPathCellChangedArray;          { 20 path cell changed blocks }
    FField0309: TAffineVectorList;               { 24 }
    FField1017: array[0..5] of TAffineVectorList; { 28 }
    FField0587: TSingleList;                     { 40 }
    FField0583: TIntegerList;                    { 44 }
    FField0713: array[0..1] of TAffineVectorList; { 48 }
    FPathGridDirty: Boolean;                     { 50 }
    FField0585: Boolean;                         { 51 }
    FField0642: TXCollisionInterface;            { 54 }
    FField0586: TPathDataThread;                 { 58 }
    FTrackNodes: TXTrackNodeSet;                 { 5C }
    FTopology: TXTopology;                       { 60 }
    FField0640: Boolean;                         { 64 quad trees changed }
    FField0954: Boolean;                         { 65 track cell changes in the quad trees }
    FField0641: TXQuadTrees;                     { 68 }
    constructor Create(AHeight, AWidth: Integer);                     { 0x7D719C }
    destructor Destroy; override;                                     { 0x7D73C0 }
    procedure Sub_007D74D4;                                           { PathDataThreadFree }
    procedure Sub_007D74F4;                                           { PathDataThreadSuspend }
    procedure Sub_007D750C;                                           { PathDataThreadResume }
    procedure Sub_007D7524(ACollision: TXCollisionInterface; const ATarget, AOrigin: TAffineVector;
      AFlag: Boolean; A, B, C: Integer; const AName: AnsiString; AUrgent: Boolean);  { PathDataThreadCalc }
    procedure Sub_007D7598;                                           { PathDataThreadTerminate }
    function Sub_007D75A8: Boolean;                                   { PathDataThreadSuspended }
    procedure Sub_007D75B8;                                           { PathDataThreadClean }
    procedure Sub_007D75C8(Value: Integer);                           { SetPathDataThreadDeltaPriority }
    procedure Sub_007D75D4(Value: Boolean);                           { SetPathDataThreadDynamicPriority }
    procedure Sub_007D75E0(Value: TThreadPriority);                   { SetPathDataThreadStaticPriority }
    procedure Sub_007D75EC(Value: TThreadPriority);                   { SetPathDataThreadMinPriority }
    procedure Sub_007D75F8(Value: TThreadPriority);                   { SetPathDataThreadMaxPriority }
    procedure Sub_007D7604(Value: Integer);                           { SetPathDataThreadSleepLength }
    procedure Sub_007D7610(Value: Integer);                           { SetPathDataThreadSleepStep }
    function Sub_007D761C: Integer;                                   { PathDataThreadCount }
    procedure Sub_007D7630(ACollision: TXCollisionInterface);         { PathDataThreadRemove }
    procedure Sub_007D7640;                                           { PrepareCells }
    procedure Sub_007D76CC;                                           { ClearTags }
    function Sub_007D7710(Y, X: Integer): Boolean;                    { CheckCollisionInPathCellChanged }
    function PortBlockExists(BY, BX: Integer): Boolean;
    procedure Sub_007D7774;                                           { UpdatePathCellChanged }
    procedure Sub_007D77BC(Y, X, Value: Integer);                     { SetCellTag }
    procedure Sub_007D788C(AMask: TXCollisionMask; CX, CY: Integer; Angle: Single; Value: Integer);  { DrawMask }
    procedure Sub_007D7C30(Y0, Y1, X0, X1: Integer);                  { UpdateRectPathCellChanged }
    function Sub_007D7CA8(Y, X: Integer): Boolean;                    { GetCollisionInPathCellChanged }
    procedure Sub_007D7CCC(AHeight, AWidth: Integer);                 { SetSize }
    procedure Sub_007D806C(X, Y: Integer; var ACardinal, AAll, AOutX, AOutY: Integer);  { GetNeighboursCollision }
    procedure Sub_007D816C(Map: TObject);                             { SmoothCollisionData }
    procedure Sub_007D8A14(Map: TObject);                             { UpdateMapData }
    function Sub_007D9374(const V: TAffineVector): TPoint; overload;  { PositionToWorld }
    procedure Sub_007D9374(const V: TAffineVector; var Cell: TPoint); overload;
    procedure Sub_007D9374(const V: TAffineVector; out X, Y: Integer); overload;
    procedure Sub_007D9374(const V: TAffineVector; var Cell: TXPathCell); overload;
    function Sub_007D93CC(Y, X: Integer): TAffineVector;              { WorldToPosition(Row, Col) }
    function Sub_007D9440(const P: TPoint): TAffineVector;            { WorldToPosition(TPoint) }
    function Sub_007D94A0: PXAStarCellArray;                          { GetPathCellsAsAddress }
    function Sub_007D94A4: PXPathCellChangedArray;                    { GetPathCellChangedAsAddress }
    procedure Sub_007D94A8;                                           { ResetPathCells }
    function Sub_007D958C: Integer;                                   { GetPathCellsWidth }
    function Sub_007D95A0: Integer;                                   { GetPathCellsHeight }
    procedure Sub_007D95B4(X0, X1, Y0, Y1: Integer);                  { UpdatePathCells }
    procedure Sub_007D9694(Y, X, Value: Integer);                     { RecalcCellQuadTreesByTag }
    procedure Sub_007D97C8(Y, X: Integer; AObject: TObject; AAdding: Boolean);  { RecalcCellQuadTreesByColInterface }
    procedure Sub_007D98E4(AIndex, X, Y, ADelta: Integer);            { UpdateCellCollisionCounters }
    procedure Sub_007D9960(AIndex: Integer);                          { RecalcQuadTree }
    procedure Sub_007D9A98(AIndex, AWidth, AHeight: Integer);         { SetQuadTreeSize }
    procedure Sub_007D9BF4;                                           { RecalcAllQuadTrees }
    function Sub_007D9C20(APriority: Integer; AOption: TXCollisionTestPriorityOption): TXQuadTree;  { AddQuadTree }
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
    property CollisionInterface: TXCollisionInterface read FField0642;
    property QuadTrees: TXQuadTrees read FField0641 write FField0641;
    property QuadTreesChanged: Boolean read FField0640;
  end;

const
  { Typed constants 0x8F6140 / 0x8F6144 (empty changed-cell block used by SetSize / PrepareCells). }
  G008F6140: TXPathCellChanged = (Changed: True; Blocked: False);   { set by the unit initialization 0x541840 }
  G008F6144: TXPathCellChanged = (Changed: False; Blocked: False);

var
  { Set by XMap's initialization (XMap uses this unit in its interface): the class TXMap (0x738A20) for the
    "Map is TXMap" tests of 0x7D816C/0x7D8A14, and TXMap.GetTerrain (0x739BF8). }
  GXMapClass: TClass = nil;
  GXMapGetTerrain: function(Map: TObject): TObject = nil;
  GXMapGetResource: function(Map: TObject): TObject = nil;   { TXMap.GetResource (0x739C20) }

{ Parts of UpdateMapData (0x7D8A14), factored out for the tests. WorldSlopeAngle: slope in degrees of a cell
  triangle with the edge vectors (0, H1 - H2, Dir) and (Dir, H3 - H4, 0). WorldSlopeTag: new tag of a cell with
  the tag OldTag for the slope Angle. }
function WorldSlopeAngle(H1, H2, H3, H4, Dir: Single): Single;
function WorldSlopeTag(Tags: TXAngleCollisionTagCollection; OldTag: Integer; Angle: Single): Integer;

implementation

uses
  Math, OSWGeometry, XTerrain, XTerrainData, XHeightField, XResource, XTile;

{ ----------------------------------------------------------------------------------------------------- TXCell }

constructor TXCell.Create;
begin
  inherited Create;
  OwnsItems := False;
  FTag := 0;
end;

{ ---------------------------------------------------------------------------------------------------- TXWorld }

constructor TXWorld.Create(AHeight, AWidth: Integer);
var
  M: TXCollisionMask;
begin
  inherited Create;
  FCells := nil;
  FField0582 := nil;
  FCellSize := 1;
  FMaxPathCost := $7FFFFFFF;
  FBlockSize := 16;
  FField0309 := TAffineVectorList.Create; FField0309.FClearReleasesMemory := False;
  FField1017[0] := TAffineVectorList.Create; FField1017[0].FClearReleasesMemory := False;
  FField1017[1] := TAffineVectorList.Create; FField1017[1].FClearReleasesMemory := False;
  FField1017[2] := TAffineVectorList.Create; FField1017[2].FClearReleasesMemory := False;
  FField1017[3] := TAffineVectorList.Create; FField1017[3].FClearReleasesMemory := False;
  FField1017[4] := TAffineVectorList.Create; FField1017[4].FClearReleasesMemory := False;
  FField1017[5] := TAffineVectorList.Create; FField1017[5].FClearReleasesMemory := False;
  FField0587 := TSingleList.Create; FField0587.FClearReleasesMemory := False;
  FField0713[0] := TAffineVectorList.Create; FField0713[0].FClearReleasesMemory := False;
  FField0713[1] := TAffineVectorList.Create; FField0713[1].FClearReleasesMemory := False;
  FField0583 := TIntegerList.Create; FField0583.FClearReleasesMemory := False;
  FField0642 := TXCollisionInterface.Create;
  M := TXCollisionMask.Create(1, 1);
  FField0642.SetMask(M);
  FField0642.FMask.Sub_0084A1C8(1, 1);
  FField0642.FMask.Sub_0084A150(0, 0, True);
  with FField0642 do
  begin
    FOptions := [coTest];
    FPriority := $5A;
    FTestTypeOption := cttoPriority;
    FTestPriorityOption := ctpoGreater;
    SetWorld(Self);
  end;
  FField0586 := nil;
  FTrackNodes := TXTrackNodeSet.Create;
  FTrackNodes.Sub_007E5F80;
  SetLength(FField0641, 0);
  FField0954 := True;
  Sub_007D7CCC(AHeight, AWidth);
  Sub_007D7640;
  FPathGridDirty := True;
  FField0585 := False;
end;

destructor TXWorld.Destroy;
var
  I, J: Integer;
  Mask: TXCollisionMask;
begin
  Sub_007D74D4;
  for I := 0 to FHeight - 1 do
    for J := 0 to FWidth - 1 do
      FCells[I][J].Destroy;
  FCells := nil;
  FField0582 := nil;
  FField0229 := nil;
  FField0309.Free;
  FField1017[0].Free;
  FField1017[1].Free;
  FField1017[2].Free;
  FField1017[3].Free;
  FField1017[4].Free;
  FField1017[5].Free;
  FField0587.Free;
  FField0713[0].Free;
  FField0713[1].Free;
  FField0583.Free;
  Mask := FField0642.FMask;
  FField0642.Free;
  Mask.Free;
  FTrackNodes.Sub_0089E1B4;
  FTopology.Free;
  inherited Destroy;
end;

procedure TXWorld.Sub_007D74D4;
begin
  if FField0586 <> nil then
  begin
    FField0586.Sub_0084E1D0;
    FField0586.Free;
    FField0586 := nil;
  end;
end;

procedure TXWorld.Sub_007D74F4;
begin
  if (FField0586 <> nil) and not FField0586.Suspended then
    FField0586.Suspend;
end;

procedure TXWorld.Sub_007D750C;
begin
  if (FField0586 <> nil) and FField0586.Suspended then
    FField0586.Resume;
end;

procedure TXWorld.Sub_007D7524(ACollision: TXCollisionInterface; const ATarget, AOrigin: TAffineVector;
  AFlag: Boolean; A, B, C: Integer; const AName: AnsiString; AUrgent: Boolean);
begin
  if FField0586 <> nil then
    FField0586.Sub_0084E0A0(ACollision, ATarget, AOrigin, AFlag, A, B, C, AName, AUrgent);
end;

procedure TXWorld.Sub_007D7598;
begin
  if FField0586 <> nil then
    FField0586.Sub_0084E1D0;
end;

function TXWorld.Sub_007D75A8: Boolean;
begin
  if FField0586 <> nil then
    Result := FField0586.Suspended
  else
    Result := True;
end;

procedure TXWorld.Sub_007D75B8;
begin
  if FField0586 <> nil then
    FField0586.Sub_0084E1F8;
end;

procedure TXWorld.Sub_007D75C8(Value: Integer);
begin
  if FField0586 <> nil then FField0586.FDeltaPriority := Value;
end;

procedure TXWorld.Sub_007D75D4(Value: Boolean);
begin
  if FField0586 <> nil then FField0586.FAdaptivePriority := Value;
end;

procedure TXWorld.Sub_007D75E0(Value: TThreadPriority);
begin
  if FField0586 <> nil then FField0586.FFixedPriorityValue := Value;
end;

procedure TXWorld.Sub_007D75EC(Value: TThreadPriority);
begin
  if FField0586 <> nil then FField0586.FPriorityFloor := Value;
end;

procedure TXWorld.Sub_007D75F8(Value: TThreadPriority);
begin
  if FField0586 <> nil then FField0586.FPriorityCeiling := Value;
end;

procedure TXWorld.Sub_007D7604(Value: Integer);
begin
  if FField0586 <> nil then FField0586.FSleepLength := Value;
end;

procedure TXWorld.Sub_007D7610(Value: Integer);
begin
  if FField0586 <> nil then FField0586.FSleepAmount := Value;
end;

function TXWorld.Sub_007D761C: Integer;
begin
  if FField0586 <> nil then
    Result := FField0586.Sub_0084E098
  else
    Result := 0;
end;

procedure TXWorld.Sub_007D7630(ACollision: TXCollisionInterface);
begin
  if FField0586 <> nil then
    FField0586.Sub_0084E074(ACollision);
end;

procedure TXWorld.Sub_007D7640;
var
  I, J: Integer;
begin
  for I := 0 to FHeight - 1 do
    for J := 0 to FWidth - 1 do
    begin
      FCells[I][J].Clear;
      FCells[I][J].FTag := 0;
    end;
  for I := FHeight div FBlockSize - 1 downto 0 do
    for J := FWidth div FBlockSize - 1 downto 0 do
      FField0229[I][J] := G008F6144;
end;

procedure TXWorld.Sub_007D76CC;
var
  I, J: Integer;
begin
  for I := 0 to FHeight - 1 do
    for J := 0 to FWidth - 1 do
      FCells[I][J].FTag := 0;
  Sub_007D7774;
  FField0640 := True;
end;

{ PORT: the blocks of 16x16 cells (FField0229) cover only whole blocks: when the height or the width of the world is
  not a multiple of 16, the last cells belong to a block that does not exist. The original (0x7D7710, 0x7D77BC,
  0x7D7C30, 0x7D7CA8) reads and writes such a block and the cells behind the edge anyway, past the end of its arrays:
  in the original's heap that went unnoticed, in the port it overwrote other memory (found by the build with range
  checks when the editor opens its map). The port reads only cells that exist, writes no block
  that does not exist and answers "collision in the block" for one, so that the cells there are checked one by one. }
function TXWorld.PortBlockExists(BY, BX: Integer): Boolean;
begin
  Result := (BY >= 0) and (BX >= 0) and (BY < Length(FField0229)) and (BX < Length(FField0229[BY]));
end;

function TXWorld.Sub_007D7710(Y, X: Integer): Boolean;
var
  BS, BY, BX, I, J: Integer;
  C: TXCell;
begin
  BS := FBlockSize;
  BY := Y * BS;
  BX := X * BS;
  for I := BY + BS - 1 downto BY do
    for J := BX + BS - 1 downto BX do
    begin
      if (I >= FHeight) or (J >= FWidth) or (I < 0) or (J < 0) then
        Continue;                              { PORT: behind the edge of the world, see PortBlockExists }
      C := FCells[I][J];
      if ((C.Count > 0) and (C.FTag <> 1)) or (C.FTag > 1) then
      begin
        Result := True;
        Exit;
      end;
    end;
  Result := False;
end;

procedure TXWorld.Sub_007D7774;
var
  I, J: Integer;
begin
  for I := FHeight div FBlockSize - 1 downto 0 do
    for J := FWidth div FBlockSize - 1 downto 0 do
      FField0229[I][J].Blocked := Sub_007D7710(I, J);
end;

procedure TXWorld.Sub_007D77BC(Y, X, Value: Integer);
var
  BY, BX: Integer;
begin
  BY := Y div FBlockSize;
  BX := X div FBlockSize;
  if FField0954 then
    Sub_007D9694(Y, X, Value);
  FCells[Y][X].FTag := Value;
  if not PortBlockExists(BY, BX) then          { PORT: a cell of the last, partial block: see PortBlockExists }
  begin
    if Value = 1 then
      FField0582[Y][X].Cost := $7FFF;
    Exit;
  end;
  if Value = 1 then
  begin
    FField0582[Y][X].Cost := $7FFF;
    FField0229[BY][BX].Blocked := Sub_007D7710(BY, BX);
  end
  else if Value > 1 then
    FField0229[BY][BX].Blocked := True
  else if FField0229[BY][BX].Blocked then
    FField0229[BY][BX].Blocked := Sub_007D7710(BY, BX);
end;

procedure TXWorld.Sub_007D788C(AMask: TXCollisionMask; CX, CY: Integer; Angle: Single; Value: Integer);
var
  A, B, C, D: TPoint;
  MinX, MaxX, MinY, MaxY, HalfW, HalfH, Y, X, T: Integer;
  W, H: Single;
  V: TAffineVector;
begin
  HalfW := AMask.FWidth div 2;
  HalfH := AMask.FHeight div 2;
  W := Sub_004A6A5C(HalfW);
  H := Sub_004A6A5C(HalfH);
  V := Sub_004A2188(-W, 0, -H);
  V := Sub_004A3C30(V, Angle);
  A := Point(Sub_004A6A5C(V[0]) + CX, Sub_004A6A5C(V[2]) + CY);
  V := Sub_004A2188(W, 0, -H);
  V := Sub_004A3C30(V, Angle);
  B := Point(Sub_004A6A5C(V[0]) + CX, Sub_004A6A5C(V[2]) + CY);
  V := Sub_004A2188(W, 0, H);
  V := Sub_004A3C30(V, Angle);
  C := Point(Sub_004A6A5C(V[0]) + CX, Sub_004A6A5C(V[2]) + CY);
  V := Sub_004A2188(-W, 0, H);
  V := Sub_004A3C30(V, Angle);
  D := Point(Sub_004A6A5C(V[0]) + CX, Sub_004A6A5C(V[2]) + CY);
  MinY := A.Y; MaxY := A.Y;
  if MinY > B.Y then MinY := B.Y;
  if MinY > C.Y then MinY := C.Y;
  if MinY > D.Y then MinY := D.Y;
  if MaxY < B.Y then MaxY := B.Y;
  if MaxY < C.Y then MaxY := C.Y;
  if MaxY < D.Y then MaxY := D.Y;
  MinX := A.X; MaxX := A.X;
  if MinX > B.X then MinX := B.X;
  if MinX > C.X then MinX := C.X;
  T := D.X;
  if T < MinX then MinX := T;
  if MaxX < B.X then MaxX := B.X;
  if MaxX < C.X then MaxX := C.X;
  if T > MaxX then MaxX := T;
  Dec(MinY, Sub_004A6A5C(Sqrt(AMask.FWidth)));
  Inc(MaxY, Sub_004A6A5C(Sqrt(AMask.FHeight)));
  Dec(MinX, Sub_004A6A5C(Sqrt(AMask.FWidth)));
  Inc(MaxX, Sub_004A6A5C(Sqrt(AMask.FHeight)));
  if MinY < 0 then MinY := 0;
  if MaxY > FHeight - 1 then MaxY := FHeight - 1;
  if MinX < 0 then MinX := 0;
  if MaxX > FWidth - 1 then MaxX := FWidth - 1;
  for Y := MinY to MaxY do
    for X := MinX to MaxX do
    begin
      V := Sub_004A2188(Y - CY, 0, X - CX);
      V := Sub_004A3C30(V, -Angle);
      if AMask.Sub_0084A130(Sub_004A6A5C(HalfH + V[2]), Sub_004A6A5C(HalfW + V[0])) then
        Sub_007D77BC(Y, X, Value);
    end;
end;

procedure TXWorld.Sub_007D7C30(Y0, Y1, X0, X1: Integer);
var
  I, J, A, B, C, D: Integer;
begin
  A := Y0 div FBlockSize;
  B := Y1 div FBlockSize;
  C := X0 div FBlockSize;
  D := X1 div FBlockSize;
  for I := A to B do
    for J := C to D do
      if PortBlockExists(I, J) then            { PORT: see PortBlockExists }
        FField0229[I][J].Blocked := Sub_007D7710(I, J);
end;

function TXWorld.Sub_007D7CA8(Y, X: Integer): Boolean;
begin
  if not PortBlockExists(Y div FBlockSize, X div FBlockSize) then
    Result := True                             { PORT: see PortBlockExists: check the cells one by one }
  else
    Result := FField0229[Y div FBlockSize][X div FBlockSize].Blocked;
end;

procedure TXWorld.Sub_007D7CCC(AHeight, AWidth: Integer);
var
  I, J, K, N, D, Size: Integer;
begin
  for J := 0 to FTrackNodes.Count - 1 do
    FTrackNodes.Sub_007E5F5C(J).Clear;
  for J := 0 to FHeight - 1 do
    for K := 0 to FWidth - 1 do
      FCells[J][K].Destroy;
  FWidth := AWidth;
  FHeight := AHeight;
  SetLength(FCells, FHeight, FWidth);
  SetLength(FField0582, Sub_007D95A0 + 1, Sub_007D958C + 1);
  SetLength(FField0229, Sub_007D95A0 div FBlockSize, Sub_007D958C div FBlockSize);
  for J := 0 to Sub_007D95A0 div FBlockSize - 1 do
    for K := 0 to Sub_007D958C div FBlockSize - 1 do
      FField0229[J][K] := G008F6140;
  for J := 0 to Sub_007D95A0 do
    for K := 0 to Sub_007D958C do
      with FField0582[J][K] do
      begin
        Y := J;
        X := K;
      end;
  Sub_007D94A8;
  for J := 0 to FHeight - 1 do
    for K := 0 to FWidth - 1 do
      FCells[J][K] := TXCell.Create;
  Sub_007D7640;
  if FTopology <> nil then
    FTopology.Sub_007DB364(AWidth, AHeight);
  if (AWidth = 0) or (AHeight = 0) then
  begin
    for J := 0 to High(FField0641) do
      SetLength(FField0641[J].Blocks, 0);
  end
  else
  begin
    N := Ceil(Sub_004A63D4(Sub_004A6D18(AWidth, AHeight)));
    for I := 0 to High(FField0641) do
    begin
      SetLength(FField0641[I].Blocks, N);
      for J := 0 to N - 1 do
      begin
        D := Sub_004A6A5C(Sub_004A648C(2, J + 1));
        Size := Sub_004A6D18(Ceil(AHeight / D), 1);
        SetLength(FField0641[I].Blocks[J], Size);
        for K := 0 to High(FField0641[I].Blocks[J]) do
        begin
          Size := Sub_004A6D18(Ceil(AWidth / D), 1);
          SetLength(FField0641[I].Blocks[J][K], Size);
        end;
      end;
    end;
  end;
  FField0640 := True;
end;

procedure TXWorld.Sub_007D806C(X, Y: Integer; var ACardinal, AAll, AOutX, AOutY: Integer);
begin
  ACardinal := 0;
  AAll := 0;
  if FCells[X + 1][Y].FTag > 1 then Inc(ACardinal) else begin AOutX := X + 1; AOutY := Y; end;
  if FCells[X - 1][Y].FTag > 1 then Inc(ACardinal) else begin AOutX := X - 1; AOutY := Y; end;
  if FCells[X][Y + 1].FTag > 1 then Inc(ACardinal) else begin AOutX := X; AOutY := Y + 1; end;
  if FCells[X][Y - 1].FTag > 1 then Inc(ACardinal) else begin AOutX := X; AOutY := Y - 1; end;
  AAll := ACardinal;
  if FCells[X + 1][Y + 1].FTag > 1 then Inc(AAll);
  if FCells[X - 1][Y + 1].FTag > 1 then Inc(AAll);
  if FCells[X + 1][Y - 1].FTag > 1 then Inc(AAll);
  if FCells[X - 1][Y - 1].FTag > 1 then Inc(AAll);
end;

{ Terrain size of a map: TXMap.GetTerrain (0x739BF8) +$C8 -> object with Width (+4) and Height (+8). }
procedure MapTerrainSize(Map: TObject; out W, H: Integer);
var
  T: TXTerrainData;
begin
  T := TXTerrain(GXMapGetTerrain(Map)).FC8;          { terrain +C8 (named: FPC layouts differ from Delphi 7) }
  W := T.FWidth;                                     { +4 }
  H := T.FHeight;                                    { +8 }
end;

function InR(V, A, B: Integer): Boolean; inline;
begin
  Result := Sub_004A6B30(V, A, B);
end;

procedure TXWorld.Sub_007D816C(Map: TObject);
var
  I, J, WalkX, OpenX, OpenY, WalkY, LabelValue, Cardinal, Total, W, H: Integer;
  Found: Boolean;
  DX, DY, EX, EY, K: Integer;
  C: TXWorldCells;
begin
  if (GXMapClass <> nil) and (Map is GXMapClass) then
  begin
    MapTerrainSize(Map, W, H);
    C := FCells;
    for I := 1 to 2 * H - 2 do
      for J := 1 to 2 * W - 2 do
      begin
        if C[I][J].FTag > 1 then
          if (C[I - 1][J - 1].FTag < 1) and (C[I - 1][J].FTag < 1) and (C[I - 1][J + 1].FTag < 1) and
            (C[I][J - 1].FTag < 1) and (C[I][J + 1].FTag < 1) and
            (C[I + 1][J - 1].FTag < 1) and (C[I + 1][J].FTag < 1) and (C[I + 1][J + 1].FTag < 1) then
            C[I][J].FTag := 0;
        if (C[I][J].FTag > 1) and (C[I + 1][J + 1].FTag > 1) and (C[I + 1][J].FTag < 1) and
          (C[I][J + 1].FTag < 1) then
        begin
          C[I + 1][J].FTag := C[I][J].FTag;
          C[I][J + 1].FTag := C[I][J].FTag;
        end;
        if (C[I][J + 1].FTag > 1) and (C[I + 1][J].FTag > 1) and (C[I][J].FTag < 1) and
          (C[I + 1][J + 1].FTag < 1) then
        begin
          C[I][J].FTag := C[I][J + 1].FTag;
          C[I + 1][J + 1].FTag := C[I][J + 1].FTag;
        end;
        if C[I][J].FTag < 1 then
        begin
          Cardinal := 0;
          if C[I + 1][J].FTag > 1 then begin Inc(Cardinal); LabelValue := C[I + 1][J].FTag; end
          else begin OpenX := I + 1; OpenY := J; end;
          if C[I - 1][J].FTag > 1 then begin Inc(Cardinal); LabelValue := C[I - 1][J].FTag; end
          else begin OpenX := I - 1; OpenY := J; end;
          if C[I][J + 1].FTag > 1 then begin Inc(Cardinal); LabelValue := C[I][J + 1].FTag; end
          else begin OpenX := I; OpenY := J + 1; end;
          if C[I][J - 1].FTag > 1 then begin Inc(Cardinal); LabelValue := C[I][J - 1].FTag; end
          else begin OpenX := I; OpenY := J - 1; end;
          Total := Cardinal;
          if C[I + 1][J + 1].FTag > 1 then Inc(Total);
          if C[I - 1][J + 1].FTag > 1 then Inc(Total);
          if C[I + 1][J - 1].FTag > 1 then Inc(Total);
          if C[I - 1][J - 1].FTag > 1 then Inc(Total);
          if Cardinal = 3 then
          begin
            C[I][J].FTag := LabelValue;
            WalkX := I;
            WalkY := J;
            while (Cardinal = 3) and InR(OpenX, 1, 2 * H - 2) and InR(OpenY, 1, 2 * W - 2) and
              (C[WalkX][WalkY].FTag < 1) do
            begin
              WalkX := OpenX;
              WalkY := OpenY;
              Sub_007D806C(WalkX, WalkY, Cardinal, Total, OpenX, OpenY);
              if Cardinal = 3 then
                if C[WalkX][WalkY].FTag < 1 then
                  C[WalkX][WalkY].FTag := LabelValue;
            end;
          end;
        end;
        if InR(I, 2, 2 * H - 3) and InR(J, 2, 2 * W - 3) then
        begin
          Sub_007D806C(I, J, Cardinal, Total, OpenX, OpenY);
          if (Cardinal = 1) and (Total = 1) then
          begin
            if C[I + 1][J].FTag > 1 then begin DX := 1; DY := 0; LabelValue := C[I + 1][J].FTag; end;
            if C[I - 1][J].FTag > 1 then begin DX := -1; DY := 0; LabelValue := C[I - 1][J].FTag; end;
            if C[I][J + 1].FTag > 1 then begin DX := 0; DY := 1; LabelValue := C[I][J + 1].FTag; end;
            if C[I][J - 1].FTag > 1 then begin DX := 0; DY := -1; LabelValue := C[I][J - 1].FTag; end;
            Found := False;
            if Abs(DX) = 0 then
            begin
              if (C[I - 1][J].FTag < 1) and (C[I - 2][J].FTag > 1) then begin EX := -1; EY := 0; Found := True; end
              else if (C[I + 1][J].FTag < 1) and (C[I + 2][J].FTag > 1) then begin EX := 1; EY := 0; Found := True; end;
            end
            else
            begin
              if (C[I][J - 1].FTag < 1) and (C[I][J - 2].FTag > 1) then begin EX := 0; EY := -1; Found := True; end
              else if (C[I][J + 1].FTag < 1) and (C[I][J + 2].FTag > 1) then begin EX := 0; EY := 1; Found := True; end;
            end;
            if Found then
            begin
              WalkX := I + DX;
              WalkY := J + DY;
              while InR(WalkX, 2, 2 * H - 3) and InR(WalkY, 2, 2 * W - 3) do
              begin
                Sub_007D806C(WalkX, WalkY, Cardinal, Total, OpenX, OpenY);
                if (Cardinal <> 2) or (Total <> 2) or (C[WalkX + EX][WalkY + EY].FTag >= 1) or
                  (C[WalkX + 2 * EX][WalkY + 2 * EY].FTag <= 1) then
                  Break;
                Inc(WalkX, DX);
                Inc(WalkY, DY);
              end;
              for K := 0 to Abs(I - WalkX) + Abs(J - WalkY) do
                if C[I + K * DX + EX][J + K * DY + EY].FTag <> 1 then
                  C[I + K * DX + EX][J + K * DY + EY].FTag := LabelValue;
            end;
          end;
          if (Cardinal = 1) and (C[I][J].FTag > 1) then
          begin
            if C[I][J + 1].FTag > 1 then
            begin
              Sub_007D806C(I, J + 1, Cardinal, Total, OpenX, OpenY);
              if Cardinal = 1 then
              begin
                C[I][J].FTag := 0;
                C[I][J + 1].FTag := 0;
              end;
            end;
            if C[I + 1][J].FTag > 1 then
            begin
              Sub_007D806C(I + 1, J, Cardinal, Total, OpenX, OpenY);
              if Cardinal = 1 then
              begin
                C[I][J].FTag := 0;
                C[I + 1][J].FTag := 0;
              end;
            end;
          end;
        end;
      end;
    FField0640 := True;
  end;
end;

function WorldSlopeAngle(H1, H2, H3, H4, Dir: Single): Single;
var
  V1, V2, N: TAffineVector;
  C: Single;
begin
  { 0x7D8B86..0x7D8CAB: two edge vectors of a cell triangle, normalized, normal = V1 x V2 (normalized),
    angle = RadToDeg(ArcCos(normal.Y)) }
  V1[0] := 0;
  V1[1] := H1 - H2;
  V1[2] := Dir;
  Sub_004A328C(V1);
  V2[0] := Dir;
  V2[1] := H3 - H4;
  V2[2] := 0;
  Sub_004A328C(V2);
  Sub_004A2A60(V1, V2, N);
  Sub_004A328C(N);
  C := Sub_004A67B8(N[1]);                           { ArcCos, stored as Single }
  Result := Sub_004A6520(C);                        { RadToDeg }
end;

function WorldSlopeTag(Tags: TXAngleCollisionTagCollection; OldTag: Integer; Angle: Single): Integer;
begin
  { an angle tag replaces a free cell (0) or an earlier angle tag; other tags stay }
  if Tags.Sub_005DD554(OldTag) or (OldTag = 0) then
    Result := Tags.Sub_005DD594(Angle)
  else
    Result := OldTag;
end;

procedure TXWorld.Sub_007D8A14(Map: TObject);
var
  I, J, HW, HH, QW, QH: Integer;
  Terrain: TXTerrain;
  HF: TXHeightField;
  Res: TXResource;
  Angles: TXAngleCollisionTagCollection;
  Z1, Z2, Z3, Z4, A1, A2, A: Single;
  Color: TVector;
  Tex: TTexPoint;
  Tile: TTile;
  Name: AnsiString;
  C: TXWorldCells;

  function Height(X, Y: Integer): Single;
  var
    Z: Single;
  begin
    Z := 0;
    HF.FOnGetHeight(X, Y, Z, Color, Tex);
    Result := Z;
  end;

  procedure SetMaterial(Cell: TXCell; TileType: Byte);
  begin
    Name := Res.FTileBlockLibrary.Sub_005444E0(TileType).FTileBlockName;
    if Cell.FTag = 0 then
      Cell.FTag := TXTileCollisionTagCollection(Res.FTileCollisionTagCollection).Sub_005DD2F0(Name);
  end;

begin
  if (GXMapClass <> nil) and (Map is GXMapClass) then
  begin
    Terrain := TXTerrain(GXMapGetTerrain(Map));
    HF := Terrain.FCC;
    HH := HF.FData.FHeight;                          { -3C }
    HW := HF.FData.FWidth;                           { -40 }
    Res := TXResource(GXMapGetResource(Map));
    Angles := TXAngleCollisionTagCollection(Res.FAngleCollisionTagCollection);
    C := FCells;
    FillChar(Color, SizeOf(Color), 0);
    FillChar(Tex, SizeOf(Tex), 0);
    { slope labels: two triangles per terrain quad, 2x2 world cells per quad }
    for I := 0 to Terrain.FC8.FHeight - 1 do
      for J := 0 to Terrain.FC8.FWidth - 1 do
      begin
        Z1 := Height(J - HW div 2, HH div 2 - I - 1);
        Z2 := Height(J - HW div 2, HH div 2 - I);
        Z3 := Height(J - HW div 2, HH div 2 - I - 1);
        Z4 := Height(J + 1 - HW div 2, HH div 2 - I - 1);
        A1 := WorldSlopeAngle(Z1, Z2, Z3, Z4, 1);
        { the native code tests Sub_005DD554 twice here (same cell, same tag) }
        C[2 * I + 1][2 * J].FTag := WorldSlopeTag(Angles, C[2 * I + 1][2 * J].FTag, A1);
        Z1 := Height(J + 1 - HW div 2, HH div 2 - I);
        Z2 := Height(J + 1 - HW div 2, HH div 2 - I - 1);
        Z3 := Height(J + 1 - HW div 2, HH div 2 - I);
        Z4 := Height(J - HW div 2, HH div 2 - I);
        A2 := WorldSlopeAngle(Z1, Z2, Z3, Z4, -1);
        C[2 * I][2 * J + 1].FTag := WorldSlopeTag(Angles, C[2 * I][2 * J + 1].FTag, A2);
        A := Sub_004A6BEC(A1, A2);
        C[2 * I][2 * J].FTag := WorldSlopeTag(Angles, C[2 * I][2 * J].FTag, A);
        C[2 * I + 1][2 * J + 1].FTag := WorldSlopeTag(Angles, C[2 * I + 1][2 * J + 1].FTag, A);
      end;
    { material labels of the still free cells from the quad corner tile types }
    QH := Terrain.FC8.FHeight;
    QW := Terrain.FC8.FWidth;
    for I := 0 to QH - 1 do
      for J := 0 to QW - 1 do
      begin
        Terrain.FC8.Sub_0082EC5C(J, I, Tile);
        SetMaterial(C[2 * I][2 * J], Tile.Types[0, 0]);
        Terrain.FC8.Sub_0082EC5C(J, I, Tile);
        SetMaterial(C[2 * I + 1][2 * J], Tile.Types[0, 1]);
        Terrain.FC8.Sub_0082EC5C(J, I, Tile);
        SetMaterial(C[2 * I][2 * J + 1], Tile.Types[1, 0]);
        Terrain.FC8.Sub_0082EC5C(J, I, Tile);
        SetMaterial(C[2 * I + 1][2 * J + 1], Tile.Types[1, 1]);
      end;
    Sub_007D816C(Map);
    Sub_007D7774;
    FField0640 := True;
  end;
end;

function TXWorld.Sub_007D9374(const V: TAffineVector): TPoint;
begin
  Result.X := Sub_004A6AA0(2.0 * V[0]) + FWidth div 2;
  Result.Y := Sub_004A6AA0(2.0 * V[2]) + FHeight div 2;
end;

procedure TXWorld.Sub_007D9374(const V: TAffineVector; var Cell: TPoint);
begin
  Cell := Sub_007D9374(V);
end;

procedure TXWorld.Sub_007D9374(const V: TAffineVector; out X, Y: Integer);
var
  P: TPoint;
begin
  P := Sub_007D9374(V);
  X := P.X;
  Y := P.Y;
end;

procedure TXWorld.Sub_007D9374(const V: TAffineVector; var Cell: TXPathCell);
var
  P: TPoint;
begin
  P := Sub_007D9374(V);
  Cell.X := P.X;
  Cell.Y := P.Y;
end;

function TXWorld.Sub_007D93CC(Y, X: Integer): TAffineVector;
begin
  Result[0] := X * 0.5 - FWidth div 4 + 0.25;
  Result[1] := 0;
  Result[2] := Y * 0.5 - FHeight div 4 + 0.25;
end;

function TXWorld.Sub_007D9440(const P: TPoint): TAffineVector;
begin
  Result[0] := P.X * 0.5 - FWidth div 4 + 0.25;
  Result[1] := 0;
  Result[2] := P.Y * 0.5 - FHeight div 4 + 0.25;
end;

function TXWorld.Sub_007D94A0: PXAStarCellArray;
begin
  Result := @FField0582;
end;

function TXWorld.Sub_007D94A4: PXPathCellChangedArray;
begin
  Result := @FField0229;
end;

procedure TXWorld.Sub_007D94A8;
var
  I, J, X, Y, BaseY, BaseX, N, BS: Integer;
begin
  N := Sub_007D958C div FBlockSize;
  for I := Sub_007D95A0 div FBlockSize - 1 downto 0 do
    for J := N - 1 downto 0 do
      if FField0229[I][J].Changed then
      begin
        BS := FBlockSize;
        BaseY := BS * I;
        BaseX := BS * J;
        for Y := BS - 1 downto 0 do
          for X := FBlockSize - 1 downto 0 do
            with FField0582[Y + BaseY][BaseX + X] do
              if Cost <> -2 then
              begin
                Cost := $7FFF;
                Closed := False;
                Direction := 8;
              end;
        FField0229[I][J].Changed := False;
      end;
end;

function TXWorld.Sub_007D958C: Integer;
begin
  Result := FWidth div FCellSize;
end;

function TXWorld.Sub_007D95A0: Integer;
begin
  Result := FHeight div FCellSize;
end;

procedure TXWorld.Sub_007D95B4(X0, X1, Y0, Y1: Integer);
var
  I, J: Integer;
begin
  for I := Y0 to Y1 do
    for J := X0 to X1 do
      if Sub_004A6B30(I, 0, FWidth - 1) and Sub_004A6B30(J, 0, FHeight - 1) then
        { PORT: the original (0x7D95B4) tests the row I against the width and the column J against the height: on a
          world that is not square it reads and writes past the end of its cells; the port skips those cells. }
        if (I < FHeight) and (J < FWidth) then
          if FCells[I][J].FTag > 1 then
            FField0582[I][J].Cost := -2
          else
            FField0582[I][J].Cost := $7FFF;
end;

procedure TXWorld.Sub_007D9694(Y, X, Value: Integer);
var
  I, OldTag, SavePrio, D: Integer;
  SaveOpt: TXCollisionTestPriorityOption;
  CI: TXCollisionInterface;
begin
  if High(FField0641) > 0 then
  begin
    OldTag := FCells[Y][X].FTag;
    SavePrio := FField0642.FPriority;
    SaveOpt := FField0642.FTestPriorityOption;
    for I := 0 to High(FField0641) do
      if (Value - FField0641[I].Priority) * (OldTag - FField0641[I].Priority) <= 0 then
      begin
        CI := FField0642;
        CI.FPriority := FField0641[I].Priority;
        CI.FTestPriorityOption := TXCollisionTestPriorityOption(FField0641[I].Comparison);
        if not CI.Sub_0084A7D8(X, Y) then
          D := -1
        else
          D := 0;
        FCells[Y][X].FTag := Value;
        if not CI.Sub_0084A7D8(X, Y) then
          Inc(D);
        if D <> 0 then
          Sub_007D98E4(I, X, Y, D);
        FCells[Y][X].FTag := OldTag;
      end;
    FField0642.FPriority := SavePrio;
    FField0642.FTestPriorityOption := SaveOpt;
  end;
end;

procedure TXWorld.Sub_007D97C8(Y, X: Integer; AObject: TObject; AAdding: Boolean);
var
  I, SavePrio, D: Integer;
  SaveOpt: TXCollisionTestPriorityOption;
  CI: TXCollisionInterface;
  Cell: TXCell;
begin
  if High(FField0641) > 0 then
  begin
    SavePrio := FField0642.FPriority;
    SaveOpt := FField0642.FTestPriorityOption;
    for I := 0 to High(FField0641) do
    begin
      CI := FField0642;
      CI.FPriority := FField0641[I].Priority;
      CI.FTestPriorityOption := TXCollisionTestPriorityOption(FField0641[I].Comparison);
      if not CI.Sub_0084A7D8(X, Y) then
      begin
        if AAdding then D := -1 else D := 1;
      end
      else
        D := 0;
      FCells[Y][X].Sub_0089DD90(AObject);
      if not CI.Sub_0084A7D8(X, Y) then
      begin
        if AAdding then Inc(D) else Dec(D);
      end;
      Cell := FCells[Y][X];
      Cell.Sub_0089DE54(Cell.Count - 1);
      if D <> 0 then
        Sub_007D98E4(I, X, Y, D);
    end;
    FField0642.FPriority := SavePrio;
    FField0642.FTestPriorityOption := SaveOpt;
  end;
end;

procedure TXWorld.Sub_007D98E4(AIndex, X, Y, ADelta: Integer);
var
  I, F, GX, GY: Integer;
begin
  F := 1;
  for I := 0 to High(FField0641[AIndex].Blocks) do
  begin
    F := F * 2;
    GX := X div F;
    GY := Y div F;
    Inc(FField0641[AIndex].Blocks[I][GY][GX], ADelta);
  end;
end;

procedure TXWorld.Sub_007D9960(AIndex: Integer);
var
  I, J, K, SavePrio: Integer;
  SaveOpt: TXCollisionTestPriorityOption;
  Q: ^TXQuadTree;
begin
  if (AIndex >= 0) and (High(FField0641) >= AIndex) then
  begin
    Q := @FField0641[AIndex];
    for I := 0 to High(Q^.Blocks) do
      for J := 0 to High(Q^.Blocks[I]) do
        for K := 0 to High(Q^.Blocks[I][J]) do
          Q^.Blocks[I][J][K] := 0;
    SavePrio := FField0642.FPriority;
    SaveOpt := FField0642.FTestPriorityOption;
    FField0642.FPriority := Q^.Priority;
    FField0642.FTestPriorityOption := TXCollisionTestPriorityOption(Q^.Comparison);
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
        if not FField0642.Sub_0084A7D8(I, J) then
          Sub_007D98E4(AIndex, I, J, 1);
    FField0642.FPriority := SavePrio;
    FField0642.FTestPriorityOption := SaveOpt;
  end;
  FField0640 := False;
end;

procedure TXWorld.Sub_007D9A98(AIndex, AWidth, AHeight: Integer);
var
  N, I, J, D: Integer;
begin
  N := Ceil(Sub_004A63D4(Sub_004A6D18(AWidth, AHeight)));
  SetLength(FField0641[AIndex].Blocks, N);
  for I := 0 to N - 1 do
  begin
    D := Sub_004A6A5C(Sub_004A648C(2, I + 1));
    N := Sub_004A6D18(Ceil(AHeight / D), 1);
    SetLength(FField0641[AIndex].Blocks[I], N);
    for J := 0 to High(FField0641[AIndex].Blocks[I]) do
    begin
      N := Sub_004A6D18(Ceil(AWidth / D), 1);
      SetLength(FField0641[AIndex].Blocks[I][J], N);
    end;
  end;
end;

procedure TXWorld.Sub_007D9BF4;
var
  I: Integer;
begin
  for I := 0 to High(FField0641) do
    Sub_007D9960(I);
  FField0640 := False;
end;

function TXWorld.Sub_007D9C20(APriority: Integer; AOption: TXCollisionTestPriorityOption): TXQuadTree;
var
  I: Integer;
begin
  I := High(FField0641) + 1;
  SetLength(FField0641, I + 1);
  FField0641[I].Priority := APriority;
  FField0641[I].Comparison := Ord(AOption);
  Sub_007D9A98(I, FWidth, FHeight);
  Sub_007D9960(I);
  Result := FField0641[I];
end;

end.
