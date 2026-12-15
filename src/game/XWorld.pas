unit XWorld;
interface
uses Types, OSWScene, OSWGeometry, OSWPersistentClasses, OSWVectorLists, XTopology, XTrackNode, XPathTypes, XCollisionMask;
type
  TCellPoint = TPoint;
  TXCell = class(TPersistentObjectList) // @size $20
  public
    Priority: Integer; // @offset $1C
    constructor Create; override; // @addr $7D715C
  end;
  TXWorldCells = array of array of TXCell;
  TPathGrid = TXAStarCellArray;
  TDirtyPathGrid = TXPathCellChangedArray;
  TX3DArray = array of array of array of Integer;
  TXQuadTree = record // @size $0C
    Priority: Integer; // @offset $00
    Comparison: TXCollisionTestPriorityOption; // @offset $04
    Blocks: TX3DArray; // @offset $08
  end;
  TXQuadTrees = array of TXQuadTree;
  TXWorld = class(TObject) // @size $6C
  public
    Width: Integer; // @offset $04
    Height: Integer; // @offset $08
    Cells: TXWorldCells; // @offset $0C
    FPathGrid: TPathGrid; // @offset $10
    CellSize: Word; // @offset $14
    MaxPathCost: Integer; // @offset $18
    BlockSize: Integer; // @offset $1C
    FDirtyGrid: TDirtyPathGrid; // @offset $20
    FFormationWaypoints: TAffineVectorList; // @offset $24
    FWaypointLists: array[0..5] of TAffineVectorList; // @offset $28
    FPathValues: TSingleList; // @offset $40
    FPathIndices: TIntegerList; // @offset $44
    FRouteLists: array[0..1] of TAffineVectorList; // @offset $48
    PathGridDirty: Boolean; // @offset $50
    FPathPending: Boolean; // @offset $51
    FPriorityProbe: TXCollisionInterface; // @offset $54
    FPathThread: TPathDataThread; // @offset $58
    FTrackNodes: TXTrackNodeSet; // @offset $5C
    FTopology: TXTopology; // @offset $60
    FPrioritiesDirty: Boolean; // @offset $64
    FTrackPriorityChanges: Boolean; // @offset $65
    FPriorityLevels: TXQuadTrees; // @offset $68
    constructor Create(NewHeight, NewWidth: Integer); // @addr $7D719C
    destructor Destroy; override; // @addr $7D73C0
    procedure PathDataThreadCreate; // @unbound
    procedure PathDataThreadFree; // @addr $7D74D4
    procedure PathDataThreadCalc(Collision: TXCollisionInterface; const Start, Finish: TAffineVector;
      UseClear: Boolean; CurrentIndex, SkipCount, MaxWaveDepth: Integer; OnThreadState: AnsiString; CalculateAsap: Boolean); // @addr $7D7524
    function GetCollisionInPathCellChanged(Y, X: Integer): Boolean; // @addr $7D7CA8
    function WorldToPosition(const Cell: TCellPoint): TAffineVector; overload; // @addr $7D9440 @identity CellToWorld @ida "void __usercall $name(TXWorld *Self@<eax>, const TCellPoint *Cell@<edx>, TAffineVector *Result@<ecx>);"
    function PathCellChangedToPosition(const Cell: TPoint): TAffineVector; // @unbound
    function PositionToPathCellChanged(const Position: TAffineVector): TPoint; // @unbound
    procedure UpdateObject(Obj: TOSWBaseSceneObject); // @unbound
    function PositionToWorld(const Position: TAffineVector): TCellPoint; // @addr $7D9374
    function GetPathCellsAsAddress: PXAStarCellArray; // @addr $7D94A0
    function GetPathCellChangedAsAddress: PXPathCellChangedArray; // @addr $7D94A4
    procedure ResetPathCells; // @addr $7D94A8
    function GetPathCellsWidth: Integer; // @addr $7D958C
    function GetPathCellsHeight: Integer; // @addr $7D95A0
    function WorldToPosition(Y, X: Integer): TAffineVector; overload; // @addr $7D93CC @ida "void __userpurge $name(TXWorld *Self@<eax>, int Y@<edx>, int X@<ecx>, TAffineVector *Result@<^0>);"
    function CheckCollisionInPathCellChanged(const BlockY, BlockX: Integer): Boolean; // @addr $7D7710
    procedure UpdatePathCellChanged; // @addr $7D7774
    procedure PrepareCells; // @addr $7D7640
    procedure SetSize(NewHeight, NewWidth: Integer); // @addr $7D7CCC
    procedure ClearTags; // @addr $7D76CC
    procedure UpdateRectPathCellChanged(MinY, MaxY, MinX, MaxX: Integer); // @addr $7D7C30
    procedure UpdatePathCells(MinX, MaxX, MinY, MaxY: Integer); // @addr $7D95B4
    procedure GetNeighboursCollision(Y, X: Integer; var Orthogonal, Total, FreeY, FreeX: Integer); // @addr $7D806C
    procedure UpdateCellCollisionCounters(Level, X, Y, Delta: Integer); // @addr $7D98E4
    procedure RecalcCellQuadTreesByTag(Y, X, NewPriority: Integer); // @addr $7D9694
    procedure RecalcCellQuadTreesByColInterface(Y, X: Integer; Occupant: TXCollisionInterface; Adding: Boolean); // @addr $7D97C8
    procedure RecalcQuadTree(Level: Integer); // @addr $7D9960
    procedure SetCellTag(Y, X, NewPriority: Integer); // @addr $7D77BC
    procedure DrawMask(Mask: TXCollisionMask; X, Y: Integer; Angle: Single; NewPriority: Integer); // @addr $7D788C
    procedure PathDataThreadSuspend; // @addr $7D74F4
    procedure PathDataThreadResume; // @addr $7D750C
    procedure PathDataThreadTerminate; // @addr $7D7598
    function PathDataThreadSuspended: Boolean; // @addr $7D75A8
    procedure PathDataThreadClean; // @addr $7D75B8
    procedure SetPathDataThreadDeltaPriority(const val: Integer); // @addr $7D75C8
    procedure SetPathDataThreadDynamicPriority(const val: Boolean); // @addr $7D75D4
    procedure SetPathDataThreadStaticPriority(const val: Integer); // @addr $7D75E0
    procedure SetPathDataThreadMinPriority(const val: Integer); // @addr $7D75EC
    procedure SetPathDataThreadMaxPriority(const val: Integer); // @addr $7D75F8
    procedure SetPathDataThreadSleepLength(const val: Integer); // @addr $7D7604
    procedure SetPathDataThreadSleepStep(const val: Integer); // @addr $7D7610
    procedure PathDataThreadRemove(Collision: TXCollisionInterface); // @addr $7D7630
    function PathDataThreadCount: Integer; // @addr $7D761C
    procedure RecalcAllQuadTrees; // @addr $7D9BF4
    procedure SetQuadTreeSize(Level, Rows, Columns: Integer); // @addr $7D9A98
    function AddQuadTree(Priority: Integer; Comparison: TXCollisionTestPriorityOption): TXQuadTree; // @addr $7D9C20
    procedure SmoothCollisionData(Map: TObject); // @addr $7D816C
    procedure UpdateMapData(Map: TObject); // @addr $7D8A14
  end;
implementation

uses OSWVectorTypes, XCollisionTags, XTile, OSWGraph, XMap, Classes, Math;

const
  HalfCellSize = 1 / 4;

{ @routine $7D715C TXCell_Create }
constructor TXCell.Create;
begin
  inherited Create;
  ReleaseStorageOnClear := False;
  Priority := 0;
end;
{ @end $7D715C }

{ @routine $7D719C TXWorld_Create }
constructor TXWorld.Create(NewHeight, NewWidth: Integer);
begin
  Cells := nil;
  FPathGrid := nil;
  CellSize := 1;
  MaxPathCost := MaxInt;
  BlockSize := 16;
  FFormationWaypoints := TAffineVectorList.Create;
  FFormationWaypoints.ReleaseOnClear := False;
  FWaypointLists[0] := TAffineVectorList.Create;
  FWaypointLists[0].ReleaseOnClear := False;
  FWaypointLists[1] := TAffineVectorList.Create;
  FWaypointLists[1].ReleaseOnClear := False;
  FWaypointLists[2] := TAffineVectorList.Create;
  FWaypointLists[2].ReleaseOnClear := False;
  FWaypointLists[3] := TAffineVectorList.Create;
  FWaypointLists[3].ReleaseOnClear := False;
  FWaypointLists[4] := TAffineVectorList.Create;
  FWaypointLists[4].ReleaseOnClear := False;
  FWaypointLists[5] := TAffineVectorList.Create;
  FWaypointLists[5].ReleaseOnClear := False;
  FPathValues := TSingleList.Create;
  FPathValues.ReleaseOnClear := False;
  FRouteLists[0] := TAffineVectorList.Create;
  FRouteLists[0].ReleaseOnClear := False;
  FRouteLists[1] := TAffineVectorList.Create;
  FRouteLists[1].ReleaseOnClear := False;
  FPathIndices := TIntegerList.Create;
  FPathIndices.ReleaseOnClear := False;
  FPriorityProbe := TXCollisionInterface.Create;
  FPriorityProbe.SetMask(TXCollisionMask.Create(1, 1));
  FPriorityProbe.Mask.SetSize(1, 1);
  FPriorityProbe.Mask.SetItem(0, 0, True);
  FPriorityProbe.FFlags := [coTest];
  FPriorityProbe.Priority := 90;
  FPriorityProbe.FMode := cttoPriority;
  FPriorityProbe.PriorityComparison := ctpoGreater;
  FPriorityProbe.SetWorld(Self);
  FPathThread := nil;
  FTrackNodes := TXTrackNodeSet.Create;
  FTrackNodes.AddTrackNodeList;
  SetLength(FPriorityLevels, 0);
  FTrackPriorityChanges := True;
  SetSize(NewHeight, NewWidth);
  PrepareCells;
  PathGridDirty := True;
  FPathPending := False;
end;
{ @end $7D719C }

{ @routine $7D73C0 TXWorld_Destroy }
destructor TXWorld.Destroy;
var
  Y, X: Integer;
  Mask: TXCollisionMask;
begin
  PathDataThreadFree;
  for Y := 0 to Height - 1 do
    for X := 0 to Width - 1 do Cells[Y, X].Destroy;
  Cells := nil;
  FPathGrid := nil;
  FDirtyGrid := nil;
  FFormationWaypoints.Free;
  FWaypointLists[0].Free;
  FWaypointLists[1].Free;
  FWaypointLists[2].Free;
  FWaypointLists[3].Free;
  FWaypointLists[4].Free;
  FWaypointLists[5].Free;
  FPathValues.Free;
  FRouteLists[0].Free;
  FRouteLists[1].Free;
  FPathIndices.Free;
  Mask := FPriorityProbe.Mask;
  FPriorityProbe.Free;
  Mask.Free;
  FTrackNodes.CleanFree;
  FTopology.Free;
  inherited Destroy;
end;
{ @end $7D73C0 }

procedure TXWorld.PathDataThreadCreate;
begin
  if FPathThread = nil then
    FPathThread := TPathDataThread.Create;
end;

{ @routine $7D74D4 TXWorld_PathDataThreadFree }
procedure TXWorld.PathDataThreadFree;
begin
  if FPathThread <> nil then
  begin
    FPathThread.PathDataThreadTerminate;
    FPathThread.Free;
    FPathThread := nil;
  end;
end;
{ @end $7D74D4 }

{ @routine $7D74F4 TXWorld_PathDataThreadSuspend }
procedure TXWorld.PathDataThreadSuspend;
begin
  if (FPathThread <> nil) and not FPathThread.Suspended then
    FPathThread.Suspend;
end;
{ @end $7D74F4 }

{ @routine $7D750C TXWorld_PathDataThreadResume }
procedure TXWorld.PathDataThreadResume;
begin
  if (FPathThread <> nil) and FPathThread.Suspended then
    FPathThread.Resume;
end;
{ @end $7D750C }

{ @routine $7D7524 TXWorld_PathDataThreadCalc }
procedure TXWorld.PathDataThreadCalc(Collision: TXCollisionInterface; const Start, Finish: TAffineVector;
      UseClear: Boolean; CurrentIndex, SkipCount, MaxWaveDepth: Integer; OnThreadState: AnsiString; CalculateAsap: Boolean);
begin
  if FPathThread <> nil then
    FPathThread.Calc(Collision, Start, Finish,
      UseClear, CurrentIndex, SkipCount, MaxWaveDepth, OnThreadState, CalculateAsap);
end;
{ @end $7D7524 }

{ @routine $7D7598 TXWorld_PathDataThreadTerminate }
procedure TXWorld.PathDataThreadTerminate;
begin
  if FPathThread <> nil then FPathThread.PathDataThreadTerminate;
end;
{ @end $7D7598 }

{ @routine $7D75A8 TXWorld_PathDataThreadSuspended }
function TXWorld.PathDataThreadSuspended: Boolean;
begin
  if FPathThread <> nil then Result := FPathThread.Suspended
  else Result := True;
end;
{ @end $7D75A8 }

{ @routine $7D75B8 TXWorld_PathDataThreadClean }
procedure TXWorld.PathDataThreadClean;
begin
  if FPathThread <> nil then FPathThread.Clean;
end;
{ @end $7D75B8 }

{ @routine $7D75C8 TXWorld_SetPathDataThreadDeltaPriority }
procedure TXWorld.SetPathDataThreadDeltaPriority(const val: Integer);
begin
  if FPathThread <> nil then FPathThread.FDeltaPriority := val;
end;
{ @end $7D75C8 }

{ @routine $7D75D4 TXWorld_SetPathDataThreadDynamicPriority }
procedure TXWorld.SetPathDataThreadDynamicPriority(const val: Boolean);
begin
  if FPathThread <> nil then FPathThread.FDynamicPriority := val;
end;
{ @end $7D75D4 }

{ @routine $7D75E0 TXWorld_SetPathDataThreadStaticPriority }
procedure TXWorld.SetPathDataThreadStaticPriority(const val: Integer);
begin
  if FPathThread <> nil then FPathThread.FStaticPriority := TThreadPriority(val);
end;
{ @end $7D75E0 }

{ @routine $7D75EC TXWorld_SetPathDataThreadMinPriority }
procedure TXWorld.SetPathDataThreadMinPriority(const val: Integer);
begin
  if FPathThread <> nil then FPathThread.FMinPriority := TThreadPriority(val);
end;
{ @end $7D75EC }

{ @routine $7D75F8 TXWorld_SetPathDataThreadMaxPriority }
procedure TXWorld.SetPathDataThreadMaxPriority(const val: Integer);
begin
  if FPathThread <> nil then FPathThread.FMaxPriority := TThreadPriority(val);
end;
{ @end $7D75F8 }

{ @routine $7D7604 TXWorld_SetPathDataThreadSleepLength }
procedure TXWorld.SetPathDataThreadSleepLength(const val: Integer);
begin
  if FPathThread <> nil then FPathThread.FSleepLength := val;
end;
{ @end $7D7604 }

{ @routine $7D7610 TXWorld_SetPathDataThreadSleepStep }
procedure TXWorld.SetPathDataThreadSleepStep(const val: Integer);
begin
  if FPathThread <> nil then FPathThread.FSleepStep := val;
end;
{ @end $7D7610 }

{ @routine $7D761C TXWorld_PathDataThreadCount }
function TXWorld.PathDataThreadCount: Integer;
begin
  if FPathThread <> nil then Result := FPathThread.Count
  else Result := 0;
end;
{ @end $7D761C }

{ @routine $7D7630 TXWorld_PathDataThreadRemove }
procedure TXWorld.PathDataThreadRemove(Collision: TXCollisionInterface);
begin
  if FPathThread <> nil then FPathThread.Remove(Collision);
end;
{ @end $7D7630 }

{ @routine $7D7640 TXWorld_PrepareCells }
procedure TXWorld.PrepareCells;
var
  Row, Col: Integer;
begin
  for Row := 0 to Height - 1 do
    for Col := 0 to Width - 1 do
    begin
      Cells[Row, Col].Clear;
      Cells[Row, Col].Priority := 0;
    end;
  for Row := Height div BlockSize - 1 downto 0 do
    for Col := Width div BlockSize - 1 downto 0 do
      FDirtyGrid[Row, Col] := cNullPathCell;
end;
{ @end $7D7640 }

{ @routine $7D76CC TXWorld_ClearTags }
procedure TXWorld.ClearTags;
var Y, X: Integer;
begin
  for Y := 0 to Height - 1 do
    for X := 0 to Width - 1 do
      Cells[Y, X].Priority := 0;
  UpdatePathCellChanged;
  FPrioritiesDirty := True;
end;
{ @end $7D76CC }

{ @routine $7D7710 TXWorld_CheckCollisionInPathCellChanged }
function TXWorld.CheckCollisionInPathCellChanged(const BlockY, BlockX: Integer): Boolean;
var
  Y, X, StartY, StartX: Integer;
begin
  StartY := BlockY * BlockSize;
  StartX := BlockX * BlockSize;
  for Y := StartY + BlockSize - 1 downto StartY do
    for X := StartX + BlockSize - 1 downto StartX do
    begin
      if ((Cells[Y, X].Count > 0) and (Cells[Y, X].Priority <> 1)) or (Cells[Y, X].Priority > 1) then
      begin
        Result := True;
        Exit;
      end;
    end;
  Result := False;
end;
{ @end $7D7710 }

{ @routine $7D7774 TXWorld_UpdatePathCellChanged }
procedure TXWorld.UpdatePathCellChanged;
var Y, X: Integer;
begin
  for Y := Height div BlockSize - 1 downto 0 do
    for X := Width div BlockSize - 1 downto 0 do
      FDirtyGrid[Y, X].HasDetail := CheckCollisionInPathCellChanged(Y, X);
end;
{ @end $7D7774 }

{ @routine $7D77BC TXWorld_SetCellTag }
procedure TXWorld.SetCellTag(Y, X, NewPriority: Integer);
var BlockY, BlockX: Integer;
begin
  BlockY := Y div BlockSize;
  BlockX := X div BlockSize;
  if FTrackPriorityChanges then RecalcCellQuadTreesByTag(Y, X, NewPriority);
  Cells[Y, X].Priority := NewPriority;
  if NewPriority = 1 then
  begin
    FPathGrid[Y, X].Cost := 32767;
    FDirtyGrid[BlockY, BlockX].HasDetail := CheckCollisionInPathCellChanged(BlockY, BlockX);
  end
  else if NewPriority > 1 then FDirtyGrid[BlockY, BlockX].HasDetail := True
  else if FDirtyGrid[BlockY, BlockX].HasDetail then
    FDirtyGrid[BlockY, BlockX].HasDetail := CheckCollisionInPathCellChanged(BlockY, BlockX);
end;
{ @end $7D77BC }

{ @routine $7D788C TXWorld_DrawMask }
procedure TXWorld.DrawMask(Mask: TXCollisionMask; X, Y: Integer; Angle: Single; NewPriority: Integer);
var
  V: TAffineVector;
  A, B, C, D: TPoint;
  MinY, MaxY, MinX, MaxX: Integer;
  Row, Col: Integer;
  HalfWidth, HalfHeight: Integer;
  ExtentX, ExtentY: Single;
begin
  HalfWidth := Mask.Width div 2;
  HalfHeight := Mask.Height div 2;
  ExtentX := Round(HalfWidth);
  ExtentY := Round(HalfHeight);
  SetVector(V, -ExtentX, 0, -ExtentY);
  V := VectorRotateAroundY(V, Angle);
  A := Types.Point(X + Round(V[0]), Y + Round(V[2]));
  SetVector(V, ExtentX, 0, -ExtentY);
  V := VectorRotateAroundY(V, Angle);
  B := Types.Point(X + Round(V[0]), Y + Round(V[2]));
  SetVector(V, ExtentX, 0, ExtentY);
  V := VectorRotateAroundY(V, Angle);
  C := Types.Point(X + Round(V[0]), Y + Round(V[2]));
  SetVector(V, -ExtentX, 0, ExtentY);
  V := VectorRotateAroundY(V, Angle);
  D := Types.Point(X + Round(V[0]), Y + Round(V[2]));
  MinY := A.Y;
  MaxY := A.Y;
  if MinY > B.Y then MinY := B.Y;
  if MinY > C.Y then MinY := C.Y;
  if MinY > D.Y then MinY := D.Y;
  if MaxY < B.Y then MaxY := B.Y;
  if MaxY < C.Y then MaxY := C.Y;
  if MaxY < D.Y then MaxY := D.Y;
  MinX := A.X;
  MaxX := A.X;
  if MinX > B.X then MinX := B.X;
  if MinX > C.X then MinX := C.X;
  if MinX > D.X then MinX := D.X;
  if MaxX < B.X then MaxX := B.X;
  if MaxX < C.X then MaxX := C.X;
  if MaxX < D.X then MaxX := D.X;
  Dec(MinY, Round(Sqrt(Mask.Width)));
  Inc(MaxY, Round(Sqrt(Mask.Height)));
  Dec(MinX, Round(Sqrt(Mask.Width)));
  Inc(MaxX, Round(Sqrt(Mask.Height)));
  if MinY < 0 then MinY := 0;
  if MaxY > Height - 1 then MaxY := Height - 1;
  if MinX < 0 then MinX := 0;
  if MaxX > Width - 1 then MaxX := Width - 1;
  for Row := MinY to MaxY do
    for Col := MinX to MaxX do
    begin
      SetVector(V, Row - Y, 0, Col - X);
      V := VectorRotateAroundY(V, -Angle);
      if Mask.GetItem(Round(V[2] + HalfHeight), Round(V[0] + HalfWidth)) then
        SetCellTag(Row, Col, NewPriority);
    end;
end;
{ @end $7D788C }

{ @routine $7D7C30 TXWorld_UpdateRectPathCellChanged }
procedure TXWorld.UpdateRectPathCellChanged(MinY, MaxY, MinX, MaxX: Integer);
var Y, X, FirstY, LastY, FirstX, LastX: Integer;
begin
  FirstY := MinY div BlockSize;
  LastY := MaxY div BlockSize;
  FirstX := MinX div BlockSize;
  LastX := MaxX div BlockSize;
  for Y := FirstY to LastY do
    for X := FirstX to LastX do
      FDirtyGrid[Y, X].HasDetail := CheckCollisionInPathCellChanged(Y, X);
end;
{ @end $7D7C30 }

{ @routine $7D7CA8 TXWorld_GetCollisionInPathCellChanged }
function TXWorld.GetCollisionInPathCellChanged(Y, X: Integer): Boolean;
begin
  Result := FDirtyGrid[Y div BlockSize, X div BlockSize].HasDetail;
end;
{ @end $7D7CA8 }

function TXWorld.PathCellChangedToPosition(const Cell: TPoint): TAffineVector;
begin
  Result[0] := BlockSize * Cell.X * 0.5 - Width div 4 + BlockSize / 4;
  Result[1] := 0;
  Result[2] := BlockSize * Cell.Y * 0.5 - Height div 4 + BlockSize / 4;
end;

function TXWorld.PositionToPathCellChanged(const Position: TAffineVector): TPoint;
begin
  { The shipped implementation at $08AB5970 returns immediately. }
end;

{ @routine $7D7CCC TXWorld_SetSize }
procedure TXWorld.SetSize(NewHeight, NewWidth: Integer);
var
  Row, Col, Level, DepthCount, BlockWidth, BlockCount: Integer;
begin
  with FTrackNodes do
    for Row := 0 to Count - 1 do GetTrackNodeList(Row).Clear;
  for Row := 0 to Height - 1 do
    for Col := 0 to Width - 1 do Cells[Row, Col].Destroy;
  Width := NewWidth;
  Height := NewHeight;
  SetLength(Cells, Height, Width);
  SetLength(FPathGrid, GetPathCellsHeight + 1, GetPathCellsWidth + 1);
  SetLength(FDirtyGrid, GetPathCellsHeight div BlockSize, GetPathCellsWidth div BlockSize);
  for Row := 0 to GetPathCellsHeight div BlockSize - 1 do
    for Col := 0 to GetPathCellsWidth div BlockSize - 1 do FDirtyGrid[Row, Col] := cBlankPathCell;
  for Row := 0 to GetPathCellsHeight do
    for Col := 0 to GetPathCellsWidth do
      with FPathGrid[Row, Col] do
      begin
        X := Row;
        Y := Col;
      end;
  ResetPathCells;
  for Row := 0 to Height - 1 do
    for Col := 0 to Width - 1 do Cells[Row, Col] := TXCell.Create;
  PrepareCells;
  if FTopology <> nil then FTopology.SetSize(NewWidth, NewHeight);
  if (NewWidth = 0) or (NewHeight = 0) then
    for Row := 0 to High(FPriorityLevels) do SetLength(FPriorityLevels[Row].Blocks, 0)
  else
  begin
    DepthCount := Math.Ceil(OSWGeometry.Log2(MaxInteger(NewWidth, NewHeight)));
    for Level := 0 to High(FPriorityLevels) do
    begin
      SetLength(FPriorityLevels[Level].Blocks, DepthCount);
      for Row := 0 to DepthCount - 1 do
      begin
        BlockWidth := OSWGeometry.Round(OSWGeometry.Power(2.0, Integer(Row + 1)));
        BlockCount := MaxInteger(Math.Ceil(NewHeight / BlockWidth), 1);
        SetLength(FPriorityLevels[Level].Blocks[Row], BlockCount);
        for Col := 0 to High(FPriorityLevels[Level].Blocks[Row]) do
        begin
          BlockCount := MaxInteger(Math.Ceil(NewWidth / BlockWidth), 1);
          SetLength(FPriorityLevels[Level].Blocks[Row, Col], BlockCount);
        end;
      end;
    end;
  end;
  FPrioritiesDirty := True;
end;
{ @end $7D7CCC }

{ @routine $7D806C TXWorld_GetNeighboursCollision }
procedure TXWorld.GetNeighboursCollision(Y, X: Integer; var Orthogonal, Total, FreeY, FreeX: Integer);
begin
  Orthogonal := 0;
  Total := 0;
  if Cells[Y + 1, X].Priority > 1 then Orthogonal := Orthogonal + 1
  else
  begin
    FreeY := Y + 1;
    FreeX := X;
  end;
  if Cells[Y - 1, X].Priority > 1 then Orthogonal := Orthogonal + 1
  else
  begin
    FreeY := Y - 1;
    FreeX := X;
  end;
  if Cells[Y, X + 1].Priority > 1 then Orthogonal := Orthogonal + 1
  else
  begin
    FreeY := Y;
    FreeX := X + 1;
  end;
  if Cells[Y, X - 1].Priority > 1 then Orthogonal := Orthogonal + 1
  else
  begin
    FreeY := Y;
    FreeX := X - 1;
  end;
  Total := Orthogonal;
  if Cells[Y + 1, X + 1].Priority > 1 then Total := Total + 1;
  if Cells[Y - 1, X + 1].Priority > 1 then Total := Total + 1;
  if Cells[Y + 1, X - 1].Priority > 1 then Total := Total + 1;
  if Cells[Y - 1, X - 1].Priority > 1 then Total := Total + 1;
end;
{ @end $7D806C }

{ @routine $7D816C TXWorld_SmoothCollisionData }
procedure TXWorld.SmoothCollisionData(Map: TObject);
var
  GameMap: TXMap;
  FreeY, FreeX, ScanY, ScanX, FillPriority, Orthogonal, Total: Integer;
  TerrainWidth, TerrainHeight, Unused, I, StepY, StepX, SideY, SideX, Y, X: Integer;
  Found: Boolean;
begin
  if not (Map is TXMap) then Exit;
  GameMap := TXMap(Map);
  TerrainHeight := GameMap.GetTerrain.TerrainData.Height;
  TerrainWidth := GameMap.GetTerrain.TerrainData.Width;
  for Y := 1 to 2 * TerrainHeight - 2 do
    for X := 1 to 2 * TerrainWidth - 2 do
    begin
      if Cells[Y, X].Priority > 1 then
        if (Cells[Y - 1, X - 1].Priority < 1) and
         (Cells[Y - 1, X].Priority < 1) and
         (Cells[Y - 1, X + 1].Priority < 1) and
         (Cells[Y, X - 1].Priority < 1) and
         (Cells[Y, X + 1].Priority < 1) and
         (Cells[Y + 1, X - 1].Priority < 1) and
         (Cells[Y + 1, X].Priority < 1) and
         (Cells[Y + 1, X + 1].Priority < 1) then
        Cells[Y, X].Priority := 0;
      if (Cells[Y, X].Priority > 1) and (Cells[Y + 1, X + 1].Priority > 1) and
         (Cells[Y + 1, X].Priority < 1) and (Cells[Y, X + 1].Priority < 1) then
      begin
        Cells[Y + 1, X].Priority := Cells[Y, X].Priority;
        Cells[Y, X + 1].Priority := Cells[Y, X].Priority;
      end;
      if (Cells[Y, X + 1].Priority > 1) and (Cells[Y + 1, X].Priority > 1) and
         (Cells[Y, X].Priority < 1) and (Cells[Y + 1, X + 1].Priority < 1) then
      begin
        Cells[Y, X].Priority := Cells[Y, X + 1].Priority;
        Cells[Y + 1, X + 1].Priority := Cells[Y, X + 1].Priority;
      end;
      if Cells[Y, X].Priority < 1 then
      begin
        Orthogonal := 0;
        Total := 0;
        if Cells[Y + 1, X].Priority > 1 then
        begin
          Orthogonal := Orthogonal + 1;
          FillPriority := Cells[Y + 1, X].Priority;
        end
        else
        begin
          FreeY := Y + 1;
          FreeX := X;
        end;
        if Cells[Y - 1, X].Priority > 1 then
        begin
          Orthogonal := Orthogonal + 1;
          FillPriority := Cells[Y - 1, X].Priority;
        end
        else
        begin
          FreeY := Y - 1;
          FreeX := X;
        end;
        if Cells[Y, X + 1].Priority > 1 then
        begin
          Orthogonal := Orthogonal + 1;
          FillPriority := Cells[Y, X + 1].Priority;
        end
        else
        begin
          FreeY := Y;
          FreeX := X + 1;
        end;
        if Cells[Y, X - 1].Priority > 1 then
        begin
          Orthogonal := Orthogonal + 1;
          FillPriority := Cells[Y, X - 1].Priority;
        end
        else
        begin
          FreeY := Y;
          FreeX := X - 1;
        end;
        Total := Orthogonal;
        if Cells[Y + 1, X + 1].Priority > 1 then Total := Total + 1;
        if Cells[Y - 1, X + 1].Priority > 1 then Total := Total + 1;
        if Cells[Y + 1, X - 1].Priority > 1 then Total := Total + 1;
        if Cells[Y - 1, X - 1].Priority > 1 then Total := Total + 1;
        if Orthogonal = 3 then
        begin
          Cells[Y, X].Priority := FillPriority;
          ScanY := Y;
          ScanX := X;
          while (Orthogonal = 3) and IsInRange(FreeY, 1, 2 * TerrainHeight - 2) and
            IsInRange(FreeX, 1, 2 * TerrainWidth - 2) and (Cells[ScanY, ScanX].Priority < 1) do
          begin
            ScanY := FreeY;
            ScanX := FreeX;
            GetNeighboursCollision(ScanY, ScanX, Orthogonal, Total, FreeY, FreeX);
            if Orthogonal = 3 then
              if Cells[ScanY, ScanX].Priority < 1 then
                Cells[ScanY, ScanX].Priority := FillPriority;
          end;
        end;
      end;
      if IsInRange(Y, 2, 2 * TerrainHeight - 3) and IsInRange(X, 2, 2 * TerrainWidth - 3) then
      begin
        GetNeighboursCollision(Y, X, Orthogonal, Total, FreeY, FreeX);
        if (Orthogonal = 1) and (Total = 1) then
        begin
          if Cells[Y + 1, X].Priority > 1 then
          begin
            StepY := 1;
            StepX := 0;
            FillPriority := Cells[Y + 1, X].Priority;
          end;
          if Cells[Y - 1, X].Priority > 1 then
          begin
            StepY := -1;
            StepX := 0;
            FillPriority := Cells[Y - 1, X].Priority;
          end;
          if Cells[Y, X + 1].Priority > 1 then
          begin
            StepY := 0;
            StepX := 1;
            FillPriority := Cells[Y, X + 1].Priority;
          end;
          if Cells[Y, X - 1].Priority > 1 then
          begin
            StepY := 0;
            StepX := -1;
            FillPriority := Cells[Y, X - 1].Priority;
          end;
          Found := False;
          if Abs(StepY) = 0 then
          begin
            if (Cells[Y - 1, X].Priority < 1) and (Cells[Y - 2, X].Priority > 1) then
            begin
              SideY := -1;
              SideX := 0;
              Found := True;
            end
            else if (Cells[Y + 1, X].Priority < 1) and (Cells[Y + 2, X].Priority > 1) then
            begin
              SideY := 1;
              SideX := 0;
              Found := True;
            end;
          end
          else
          begin
            if (Cells[Y, X - 1].Priority < 1) and (Cells[Y, X - 2].Priority > 1) then
            begin
              SideY := 0;
              SideX := -1;
              Found := True;
            end
            else if (Cells[Y, X + 1].Priority < 1) and (Cells[Y, X + 2].Priority > 1) then
            begin
              SideY := 0;
              SideX := 1;
              Found := True;
            end;
          end;
          if Found then
          begin
            ScanY := Y + StepY;
            ScanX := X + StepX;
            while IsInRange(ScanY, 2, 2 * TerrainHeight - 3) and IsInRange(ScanX, 2, 2 * TerrainWidth - 3) do
            begin
              GetNeighboursCollision(ScanY, ScanX, Orthogonal, Total, FreeY, FreeX);
              if (Orthogonal <> 2) or (Total <> 2) or (Cells[ScanY + SideY, ScanX + SideX].Priority >= 1) or
                (Cells[ScanY + 2 * SideY, ScanX + 2 * SideX].Priority <= 1) then Break
              else
              begin
                ScanY := ScanY + StepY;
                ScanX := ScanX + StepX;
              end;
            end;
            for I := 0 to Abs(Y - ScanY) + Abs(X - ScanX) do
              if Cells[I * StepY + Y + SideY, I * StepX + X + SideX].Priority <> 1 then
                Cells[I * StepY + Y + SideY, I * StepX + X + SideX].Priority := FillPriority;
          end;
        end;
        if (Orthogonal = 1) and (Cells[Y, X].Priority > 1) then
        begin
          if Cells[Y, X + 1].Priority > 1 then
          begin
            GetNeighboursCollision(Y, X + 1, Orthogonal, Total, FreeY, FreeX);
            if Orthogonal = 1 then
            begin
              Cells[Y, X].Priority := 0;
              Cells[Y, X + 1].Priority := 0;
            end;
          end;
          if Cells[Y + 1, X].Priority > 1 then
          begin
            GetNeighboursCollision(Y + 1, X, Orthogonal, Total, FreeY, FreeX);
            if Orthogonal = 1 then
            begin
              Cells[Y, X].Priority := 0;
              Cells[Y + 1, X].Priority := 0;
            end;
          end;
        end;
      end;
    end;
  FPrioritiesDirty := True;
end;
{ @end $7D816C }

{ @routine $7D8A14 TXWorld_UpdateMapData }
procedure TXWorld.UpdateMapData(Map: TObject);
var
  Y, X: Integer;
  GameMap: TXMap;
  TileName: AnsiString;
  AlongZ, AlongX, Normal: TAffineVector;
  FirstAngle, SecondAngle, HeightA, HeightB, HeightC, HeightD: Single;
  FirstTag, SecondTag, Unused: Integer;
  TexCoord: THeightFieldTexCoord;
  GridHeight, GridWidth: Integer;
  Color: TVector4f;
begin
  if Map is TXMap then
  begin
    GameMap := TXMap(Map);
    GridHeight := GameMap.GetTerrain.FHeightField.TerrainData.Height;
    GridWidth := GameMap.GetTerrain.FHeightField.TerrainData.Width;
    for Y := 0 to GameMap.GetTerrain.TerrainData.Height - 1 do
      for X := 0 to GameMap.GetTerrain.TerrainData.Width - 1 do
      begin
        GameMap.GetTerrain.FHeightField.OnGetHeight(X - GridWidth div 2, GridHeight div 2 - Y - 1, HeightA, Color, TexCoord);
        GameMap.GetTerrain.FHeightField.OnGetHeight(X - GridWidth div 2, GridHeight div 2 - Y, HeightB, Color, TexCoord);
        AlongZ[0] := 0;
        AlongZ[1] := HeightA - HeightB;
        AlongZ[2] := 1;
        NormalizeVector(AlongZ);
        GameMap.GetTerrain.FHeightField.OnGetHeight(X - GridWidth div 2, GridHeight div 2 - Y - 1, HeightC, Color, TexCoord);
        GameMap.GetTerrain.FHeightField.OnGetHeight(X + 1 - GridWidth div 2, GridHeight div 2 - Y - 1, HeightD, Color, TexCoord);
        AlongX[0] := 1;
        AlongX[1] := HeightC - HeightD;
        AlongX[2] := 0;
        NormalizeVector(AlongX);
        Normal := VectorCrossProduct(AlongZ, AlongX);
        NormalizeVector(Normal);
        FirstAngle := OSWGeometry.RadToDeg(OSWGeometry.ArcCos(Normal[1]));
        FirstTag := GameMap.GetResource.FAngleCollisionTagCollection.GetTagByAngle(FirstAngle);
        if GameMap.GetResource.FAngleCollisionTagCollection.TagExists(Cells[2 * Y + 1, 2 * X].Priority) or
           GameMap.GetResource.FAngleCollisionTagCollection.TagExists(Cells[2 * Y + 1, 2 * X].Priority) or
           (Cells[2 * Y + 1, 2 * X].Priority = 0) then
          Cells[2 * Y + 1, 2 * X].Priority := FirstTag;
        GameMap.GetTerrain.FHeightField.OnGetHeight(X + 1 - GridWidth div 2, GridHeight div 2 - Y, HeightA, Color, TexCoord);
        GameMap.GetTerrain.FHeightField.OnGetHeight(X + 1 - GridWidth div 2, GridHeight div 2 - Y - 1, HeightB, Color, TexCoord);
        AlongZ[0] := 0;
        AlongZ[1] := HeightA - HeightB;
        AlongZ[2] := -1;
        NormalizeVector(AlongZ);
        GameMap.GetTerrain.FHeightField.OnGetHeight(X + 1 - GridWidth div 2, GridHeight div 2 - Y, HeightC, Color, TexCoord);
        GameMap.GetTerrain.FHeightField.OnGetHeight(X - GridWidth div 2, GridHeight div 2 - Y, HeightD, Color, TexCoord);
        AlongX[0] := -1;
        AlongX[1] := HeightC - HeightD;
        AlongX[2] := 0;
        NormalizeVector(AlongX);
        Normal := VectorCrossProduct(AlongZ, AlongX);
        NormalizeVector(Normal);
        SecondAngle := OSWGeometry.RadToDeg(OSWGeometry.ArcCos(Normal[1]));
        SecondTag := GameMap.GetResource.FAngleCollisionTagCollection.GetTagByAngle(SecondAngle);
        if GameMap.GetResource.FAngleCollisionTagCollection.TagExists(Cells[2 * Y, 2 * X + 1].Priority) or
           (Cells[2 * Y, 2 * X + 1].Priority = 0) then
          Cells[2 * Y, 2 * X + 1].Priority := SecondTag;
        FirstAngle := OSWGeometry.MaxFloat(FirstAngle, SecondAngle);
        FirstTag := GameMap.GetResource.FAngleCollisionTagCollection.GetTagByAngle(FirstAngle);
        if GameMap.GetResource.FAngleCollisionTagCollection.TagExists(Cells[2 * Y, 2 * X].Priority) or
           (Cells[2 * Y, 2 * X].Priority = 0) then
          Cells[2 * Y, 2 * X].Priority := FirstTag;
        FirstTag := GameMap.GetResource.FAngleCollisionTagCollection.GetTagByAngle(FirstAngle);
        if GameMap.GetResource.FAngleCollisionTagCollection.TagExists(Cells[2 * Y + 1, 2 * X + 1].Priority) or
           (Cells[2 * Y + 1, 2 * X + 1].Priority = 0) then
          Cells[2 * Y + 1, 2 * X + 1].Priority := FirstTag;
      end;
    for Y := 0 to GameMap.GetTerrain.TerrainData.Height - 1 do
      for X := 0 to GameMap.GetTerrain.TerrainData.Width - 1 do
      begin
        TileName := GameMap.GetResource.FTileBlockLibrary.GetTileBlock(
          GameMap.GetTerrain.TerrainData.GetTileInf(X, Y).Corners[0, 0]).FTileBlockName;
        if Cells[2 * Y, 2 * X].Priority = 0 then
          Cells[2 * Y, 2 * X].Priority := GameMap.GetResource.FTileCollisionTagCollection.GetTagByTileBlock(TileName);
        TileName := GameMap.GetResource.FTileBlockLibrary.GetTileBlock(
          GameMap.GetTerrain.TerrainData.GetTileInf(X, Y).Corners[0, 1]).FTileBlockName;
        if Cells[2 * Y + 1, 2 * X].Priority = 0 then
          Cells[2 * Y + 1, 2 * X].Priority := GameMap.GetResource.FTileCollisionTagCollection.GetTagByTileBlock(TileName);
        TileName := GameMap.GetResource.FTileBlockLibrary.GetTileBlock(
          GameMap.GetTerrain.TerrainData.GetTileInf(X, Y).Corners[1, 0]).FTileBlockName;
        if Cells[2 * Y, 2 * X + 1].Priority = 0 then
          Cells[2 * Y, 2 * X + 1].Priority := GameMap.GetResource.FTileCollisionTagCollection.GetTagByTileBlock(TileName);
        TileName := GameMap.GetResource.FTileBlockLibrary.GetTileBlock(
          GameMap.GetTerrain.TerrainData.GetTileInf(X, Y).Corners[1, 1]).FTileBlockName;
        if Cells[2 * Y + 1, 2 * X + 1].Priority = 0 then
          Cells[2 * Y + 1, 2 * X + 1].Priority := GameMap.GetResource.FTileCollisionTagCollection.GetTagByTileBlock(TileName);
      end;
    SmoothCollisionData(Map);
    UpdatePathCellChanged;
    FPrioritiesDirty := True;
  end;
end;
{ @end $7D8A14 }

{ @routine $7D9374 TXWorld_PositionToWorld }
function TXWorld.PositionToWorld(const Position: TAffineVector): TCellPoint;
begin
  Result.X := OSWGeometry.Floor(2 * Position[0]) + Width div 2;
  Result.Y := OSWGeometry.Floor(2 * Position[2]) + Height div 2;
end;
{ @end $7D9374 }

{ @routine $7D93CC TXWorld_WorldToPosition }
function TXWorld.WorldToPosition(Y, X: Integer): TAffineVector;
begin
  Result[0] := X * 0.5 - Width div 4 + HalfCellSize;
  Result[1] := 0;
  Result[2] := Y * 0.5 - Height div 4 + HalfCellSize;
end;
{ @end $7D93CC }

{ @routine $7D9440 TXWorld_CellToWorld }
function TXWorld.WorldToPosition(const Cell: TCellPoint): TAffineVector; // @identity CellToWorld
begin
  Result[0] := Cell.X * 0.5 - Width div 4 + HalfCellSize;
  Result[1] := 0;
  Result[2] := Cell.Y * 0.5 - Height div 4 + HalfCellSize;
end;
{ @end $7D9440 }

procedure TXWorld.UpdateObject(Obj: TOSWBaseSceneObject);
begin
  { The shipped implementation at $08AB7A50 returns immediately. }
end;

{ @routine $7D94A0 TXWorld_GetPathCellsAsAddress }
function TXWorld.GetPathCellsAsAddress: PXAStarCellArray;
begin
  Result := @FPathGrid;
end;
{ @end $7D94A0 }

{ @routine $7D94A4 TXWorld_GetPathCellChangedAsAddress }
function TXWorld.GetPathCellChangedAsAddress: PXPathCellChangedArray;
begin
  Result := @FDirtyGrid;
end;
{ @end $7D94A4 }

{ @routine $7D94A8 TXWorld_ResetPathCells }
procedure TXWorld.ResetPathCells;
var
  Y, X, I, J, OriginY, OriginX, Columns: Integer;
begin
  Columns := GetPathCellsWidth div BlockSize;
  for Y := GetPathCellsHeight div BlockSize - 1 downto 0 do
    for X := Columns - 1 downto 0 do
      if FDirtyGrid[Y, X].Dirty then
      begin
        OriginY := BlockSize * Y;
        OriginX := BlockSize * X;
        for I := BlockSize - 1 downto 0 do
          for J := BlockSize - 1 downto 0 do
            with FPathGrid[OriginY + I, OriginX + J] do
              if Cost <> -2 then
              begin
                Cost := 32767;
                Flags := 0;
                Direction := rdNoDirection;
              end;
        FDirtyGrid[Y, X].Dirty := False;
      end;
end;
{ @end $7D94A8 }

{ @routine $7D958C TXWorld_GetPathCellsWidth }
function TXWorld.GetPathCellsWidth: Integer;
begin
  Result := Width div CellSize;
end;
{ @end $7D958C }

{ @routine $7D95A0 TXWorld_GetPathCellsHeight }
function TXWorld.GetPathCellsHeight: Integer;
begin
  Result := Height div CellSize;
end;
{ @end $7D95A0 }

{ @routine $7D95B4 TXWorld_UpdatePathCells }
procedure TXWorld.UpdatePathCells(MinX, MaxX, MinY, MaxY: Integer);
var X, Y: Integer;
begin
  for Y := MinY to MaxY do
    for X := MinX to MaxX do
      if IsInRange(Y, 0, Width - 1) and IsInRange(X, 0, Height - 1) then
        if Cells[Y, X].Priority > 1 then FPathGrid[Y, X].Cost := -2
        else FPathGrid[Y, X].Cost := 32767;
end;
{ @end $7D95B4 }

{ @routine $7D9694 TXWorld_RecalcCellQuadTreesByTag }
procedure TXWorld.RecalcCellQuadTreesByTag(Y, X, NewPriority: Integer);
var I, SavedPriority, Delta, OldPriority: Integer;
  SavedComparison: TXCollisionTestPriorityOption;
begin
  if High(FPriorityLevels) > 0 then
  begin
    OldPriority := Cells[Y, X].Priority;
    SavedPriority := FPriorityProbe.Priority;
    SavedComparison := FPriorityProbe.PriorityComparison;
    for I := 0 to High(FPriorityLevels) do
      if (NewPriority - FPriorityLevels[I].Priority) * (OldPriority - FPriorityLevels[I].Priority) <= 0 then
        with FPriorityProbe do
        begin
          Priority := FPriorityLevels[I].Priority;
          PriorityComparison := FPriorityLevels[I].Comparison;
          if not TestPriorityWithWorld(X, Y) then Delta := -1 else Delta := 0;
          Cells[Y, X].Priority := NewPriority;
          if not TestPriorityWithWorld(X, Y) then Delta := Delta + 1;
          if Delta <> 0 then UpdateCellCollisionCounters(I, X, Y, Delta);
          Cells[Y, X].Priority := OldPriority;
        end;
    FPriorityProbe.Priority := SavedPriority;
    FPriorityProbe.PriorityComparison := SavedComparison;
  end;
end;
{ @end $7D9694 }

{ @routine $7D97C8 TXWorld_RecalcCellQuadTreesByColInterface }
procedure TXWorld.RecalcCellQuadTreesByColInterface(Y, X: Integer; Occupant: TXCollisionInterface; Adding: Boolean);
var I, SavedPriority, Delta: Integer;
  SavedComparison: TXCollisionTestPriorityOption;
begin
  if High(FPriorityLevels) > 0 then
  begin
    SavedPriority := FPriorityProbe.Priority;
    SavedComparison := FPriorityProbe.PriorityComparison;
    for I := 0 to High(FPriorityLevels) do
      with FPriorityProbe do
      begin
        Priority := FPriorityLevels[I].Priority;
        PriorityComparison := FPriorityLevels[I].Comparison;
        if not TestPriorityWithWorld(X, Y) then
        begin
          if Adding then Delta := -1 else Delta := 1;
        end else Delta := 0;
        Cells[Y, X].Add(Occupant);
        if not TestPriorityWithWorld(X, Y) then
          if Adding then Delta := Delta + 1 else Delta := Delta - 1;
        Cells[Y, X].Delete(Cells[Y, X].Count - 1);
        if Delta <> 0 then UpdateCellCollisionCounters(I, X, Y, Delta);
      end;
    FPriorityProbe.Priority := SavedPriority;
    FPriorityProbe.PriorityComparison := SavedComparison;
  end;
end;
{ @end $7D97C8 }

{ @routine $7D98E4 TXWorld_UpdateCellCollisionCounters }
procedure TXWorld.UpdateCellCollisionCounters(Level, X, Y, Delta: Integer);
var I, Scale, BlockX, BlockY: Integer;
begin
  Scale := 1;
  for I := 0 to High(FPriorityLevels[Level].Blocks) do
  begin
    Scale := Scale * 2;
    BlockX := X div Scale;
    BlockY := Y div Scale;
    FPriorityLevels[Level].Blocks[I, BlockY, BlockX] := FPriorityLevels[Level].Blocks[I, BlockY, BlockX] + Delta;
  end;
end;
{ @end $7D98E4 }

{ @routine $7D9960 TXWorld_RecalcQuadTree }
procedure TXWorld.RecalcQuadTree(Level: Integer);
var I, X, Y, SavedPriority: Integer;
  SavedComparison: TXCollisionTestPriorityOption;
begin
  if (Level >= 0) and (Level <= High(FPriorityLevels)) then
    with FPriorityLevels[Level] do
    begin
      for X := 0 to High(Blocks) do
        for Y := 0 to High(Blocks[X]) do
          for I := 0 to High(Blocks[X, Y]) do Blocks[X,Y,I] := 0;
      SavedPriority := FPriorityProbe.Priority;
      SavedComparison := FPriorityProbe.PriorityComparison;
      FPriorityProbe.Priority := Priority;
      FPriorityProbe.PriorityComparison := Comparison;
      for X := 0 to Width - 1 do
        for Y := 0 to Height - 1 do
          if not FPriorityProbe.TestPriorityWithWorld(X, Y) then UpdateCellCollisionCounters(Level, X, Y, 1);
      FPriorityProbe.Priority := SavedPriority;
      FPriorityProbe.PriorityComparison := SavedComparison;
    end;
  FPrioritiesDirty := False;
end;
{ @end $7D9960 }

{ @routine $7D9A98 TXWorld_SetQuadTreeSize }
procedure TXWorld.SetQuadTreeSize(Level, Rows, Columns: Integer);
var
  Depth, Row, DepthCount, BlockWidth, BlockCount: Integer;
begin
  DepthCount := Math.Ceil(OSWGeometry.Log2(MaxInteger(Rows, Columns)));
  SetLength(FPriorityLevels[Level].Blocks, DepthCount);
  for Depth := 0 to DepthCount - 1 do
  begin
    BlockWidth := OSWGeometry.Round(OSWGeometry.Power(2.0, Integer(Depth + 1)));
    BlockCount := MaxInteger(Math.Ceil(Columns / BlockWidth), 1);
    SetLength(FPriorityLevels[Level].Blocks[Depth], BlockCount);
    for Row := 0 to High(FPriorityLevels[Level].Blocks[Depth]) do
    begin
      BlockCount := MaxInteger(Math.Ceil(Rows / BlockWidth), 1);
      SetLength(FPriorityLevels[Level].Blocks[Depth, Row], BlockCount);
    end;
  end;
end;
{ @end $7D9A98 }

{ @routine $7D9BF4 TXWorld_RecalcAllQuadTrees }
procedure TXWorld.RecalcAllQuadTrees;
var
  Index: Integer;
begin
  for Index := Low(FPriorityLevels) to High(FPriorityLevels) do
    RecalcQuadTree(Index);
  FPrioritiesDirty := False;
end;
{ @end $7D9BF4 }

{ @routine $7D9C20 TXWorld_AddQuadTree }
function TXWorld.AddQuadTree(Priority: Integer; Comparison: TXCollisionTestPriorityOption): TXQuadTree;
var
  Index: Integer;
  Tree: TXQuadTree; // Delphi emits a cleanup frame for this unused managed local.
begin
  Index := High(FPriorityLevels) + 1;
  SetLength(FPriorityLevels, Index + 1);
  FPriorityLevels[Index].Priority := Priority;
  FPriorityLevels[Index].Comparison := Comparison;
  SetQuadTreeSize(Index, Width, Height);
  RecalcQuadTree(Index);
  Result := FPriorityLevels[Index];
end;
{ @end $7D9C20 }

// @unit-initialization $7D9CF8
// @unit-finalization $7D9CC8
initialization
end.
