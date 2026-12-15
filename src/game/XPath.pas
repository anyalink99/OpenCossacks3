unit XPath;

interface

uses Types, XPathTypes, OSWPersistentClasses, OSWGeometry, XMath, OSWVectorLists
  {$IFDEF FPC}, XPathfindMT{$ENDIF};

type
  TXAStarList = class(TPersistentObjectList) // @size $1C
  public
    // Order by cost + Chebyshev distance, then Chebyshev and Manhattan distance.
    // Both native builds pass read-only record addresses.
    function IsFunctionFLess(const First, Second: TXAStarCell;
      TargetX, TargetY: Integer): Boolean; // @addr $85BC44
    procedure SortedInsert(Item: Pointer;
      TargetX, TargetY: Word); // @addr $85BD04
    function IsFunctionHLess(First, Second: TXAStarCell; TargetX, TargetY: Integer): Boolean; // @unbound
    function IsFunctionGLess(const First, Second: TXAStarCell; TargetX, TargetY: Integer): Boolean; // @unbound
  end;

  TPathPoint = TPoint;
  TAStarLists = array[1..2] of TXAStarList;

  TXPath = class(TObject) // @size $38
  protected
    FWorld: TObject; // @offset $04
    FCollision: TObject; // @offset $08
  public
    FCount: Integer; // @offset $0C
    FStartPoint: TPathPoint; // @offset $10
    FEndPoint: TPathPoint; // @offset $18
  protected
    FPoints: array of TPathPoint; // @offset $20
    FPointBuffers: array[1..2] of array of TPathPoint; // @offset $24
    FOpenLists: TAStarLists; // @offset $2C
  public
    FWorldPoints: array of TPathPoint; // @offset $34
    constructor Create; // @addr $85BE1C
    destructor Destroy; override; // @addr $85BE98
    property World: TObject read FWorld write FWorld;
    property Collision: TObject read FCollision write FCollision;
    function FirstPass(var PointCount: Integer): Boolean; // @addr $85BF50
    function SecondPass(var PointCount: Integer): Boolean; // @addr $85C398
    function CheckGroupsIntersection(Collection, Group: TObject; Row, Column, GroupIndex: Integer): Boolean; // @addr $85C8D4
    procedure GetNearestCell(Row, Column: Integer; var Layer: Integer; MaxLayer, MaxIdle: Integer;
      var FoundRow, FoundColumn: Integer; Collection, Group: TObject; GroupIndex: Integer;
      var MinRow, MinColumn, MaxRow, MaxColumn: Integer); overload; // @addr $85D598 @identity GetNearestCellForGroup
    function GetPath: Boolean; // @addr $85DDF0
    procedure BuildPathTrack(Points: TAffineVectorList); overload; // @addr $85F800 @identity BuildPathTrackToList
    procedure PutQuad(const Quad: TQuad; var MinRow, MinColumn, MaxRow, MaxColumn: Integer); // @addr $85DB28
    procedure ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn: Integer); // @addr $85C838
    procedure GetNearestCell(Row, Column, Radius: Integer; var FoundRow, FoundColumn: Integer); overload; // @addr $85D154
    procedure SmoothPath(var PointCount: Integer); // @addr $85C814
    procedure DeleteLocalTrackPoints(FirstIndex, LastIndex, PointCount: Integer); // @addr $85BF0C @note "Compacts the inclusive range without resizing the array or changing the caller count."
    procedure EnlargeBounds(X, Y: Integer;
      var MinX, MinY, MaxX, MaxY: Integer); // @addr $85D120
    procedure BuildPathTrack; overload; // @addr $85F618
    function CheckTrackPoints(var InvalidIndex: Integer): Boolean; // @unbound
    function CheckLocalTrackPoints(var InvalidIndex: Integer): Boolean; // @unbound
    procedure GetNearestCellByPriority(Row, Column, Radius, Priority: Integer; var FoundRow, FoundColumn: Integer); // @unbound
{$IFDEF FPC}
    procedure ApplyMTPathResult(const Res: TPathResult);
{$ENDIF}
  end;

{$IFDEF FPC}
function GetMTPathConfig: TPathConfig;
function GetMTPathWorkerPool(InitialGridCells: Integer = 0): TPathWorkerPool;
procedure ShutdownMTPathWorkerPool;
function BuildMTPathSnapshotFromWorld(WorldObj: TObject; Version: LongWord = 1): TPathGridSnapshot;
procedure SolveMTPathBatch(Snapshot: TPathGridSnapshot; const Requests: TPathRequestArray;
  out Results: TPathResultArray);
procedure SolveMTPathBatchForWorld(WorldObj: TObject; const Requests: TPathRequestArray;
  out Results: TPathResultArray; SnapshotVersion: LongWord = 1);
{$ENDIF}

implementation

uses XCollisionMask, XWorld, XGroup, XStretchBrush, XGameObject, XTrackPoint
  {$IFDEF FPC}, SysUtils, SyncObjs{$ENDIF};

function TXAStarList.IsFunctionGLess(const First, Second: TXAStarCell; TargetX, TargetY: Integer): Boolean;
var
  FirstX, FirstY, FirstDistance, FirstScore: Integer;
  SecondX, SecondY, SecondDistance, SecondScore: Integer;
begin
  FirstX := First.X;
  SecondX := Second.X;
  FirstY := First.Y;
  SecondY := Second.Y;
  FirstDistance := MaxInteger(Integer(Abs(FirstX - TargetX)), Integer(Abs(FirstY - TargetY)));
  SecondDistance := MaxInteger(Integer(Abs(SecondX - TargetX)), Integer(Abs(SecondY - TargetY)));
  FirstScore := First.Cost + FirstDistance;
  SecondScore := Second.Cost + SecondDistance;
  if First.Cost < Second.Cost then
  begin
    Result := True;
    Exit;
  end
  else if First.Cost = Second.Cost then
  begin
    if FirstScore < SecondScore then
    begin
      Result := True;
      Exit;
    end;
    if FirstScore = SecondScore then
    begin
      if FirstDistance < SecondDistance then
      begin
        Result := True;
        Exit;
      end;
      if (FirstDistance = SecondDistance) and
        (Abs(FirstX - TargetX) + Abs(FirstY - TargetY) <
         Abs(SecondX - TargetX) + Abs(SecondY - TargetY)) then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;
  Result := False;
end;

{ @routine $85BC44 TXAStarList_IsFunctionFLess }
function TXAStarList.IsFunctionFLess(const First, Second: TXAStarCell;
  TargetX, TargetY: Integer): Boolean;
var
  FirstDistance, SecondDistance: Integer;
  FirstX, SecondX, FirstY, SecondY: Integer;
  FirstDX, SecondDX: Integer;
  FirstScore, SecondScore, FirstDY, SecondDY: Integer;
begin
  FirstX := First.X;
  SecondX := Second.X;
  FirstY := First.Y;
  SecondY := Second.Y;
  FirstDX := Abs(FirstX - TargetX);
  FirstDY := Abs(FirstY - TargetY);
  if FirstDX > FirstDY then FirstDistance := FirstDX
  else FirstDistance := FirstDY;
  SecondDX := Abs(SecondX - TargetX);
  SecondDY := Abs(SecondY - TargetY);
  if SecondDX > SecondDY then SecondDistance := SecondDX
  else SecondDistance := SecondDY;
  FirstScore := First.Cost + FirstDistance;
  SecondScore := Second.Cost + SecondDistance;
  if FirstScore < SecondScore then
  begin
    Result := True;
    Exit;
  end
  else if FirstScore = SecondScore then
  begin
    if FirstDistance < SecondDistance then
    begin
      Result := True;
      Exit;
    end;
    if (FirstDistance = SecondDistance) and
      (FirstDX + FirstDY < SecondDX + SecondDY) then
    begin
      Result := True;
      Exit;
    end;
  end;
  Result := False;
end;
{ @end $85BC44 }

function TXAStarList.IsFunctionHLess(First, Second: TXAStarCell; TargetX, TargetY: Integer): Boolean;
var
  FirstDistance, SecondDistance: Integer;
  FirstX, SecondX, FirstY, SecondY: Integer;
  FirstDX, SecondDX: Integer;
  FirstScore, SecondScore, FirstDY, SecondDY: Integer;
begin
  FirstX := First.X;
  SecondX := Second.X;
  FirstY := First.Y;
  SecondY := Second.Y;
  FirstDX := Abs(FirstX - TargetX);
  FirstDY := Abs(FirstY - TargetY);
  if FirstDX > FirstDY then FirstDistance := FirstDX
  else FirstDistance := FirstDY;
  SecondDX := Abs(SecondX - TargetX);
  SecondDY := Abs(SecondY - TargetY);
  if SecondDX > SecondDY then SecondDistance := SecondDX
  else SecondDistance := SecondDY;
  FirstScore := First.Cost + FirstDistance;
  SecondScore := Second.Cost + SecondDistance;
  if FirstDistance < SecondDistance then
  begin
    Result := True;
    Exit;
  end
  else if FirstDistance = SecondDistance then
  begin
    if FirstScore < SecondScore then
    begin
      Result := True;
      Exit;
    end;
    if (FirstScore = SecondScore) and
      (FirstDX + FirstDY < SecondDX + SecondDY) then
    begin
      Result := True;
      Exit;
    end;
  end;
  Result := False;
end;

{ @routine $85BD04 TXAStarList_SortedInsert }
procedure TXAStarList.SortedInsert(Item: Pointer;
  TargetX, TargetY: Word);
var
  Index, Step, SearchX: Integer;
begin
  Step := FCount div 2;
  Index := FCount div 2 + FCount mod 2;
  while Step > 0 do
  begin
    if IsFunctionFLess(PXAStarCell(Item)^, PXAStarCell(FList^[Index])^, TargetX, TargetY) then
      Dec(Index, Step)
    else
      Inc(Index, Step);
    if Index < 0 then Index := 0;
    if Index > FCount - 1 then Index := FCount - 1;
    if Step > 1 then Step := Step div 2 + Step mod 2
    else Step := 0;
  end;
  if Index < 0 then Index := 0;
  if Index > FCount - 1 then Index := FCount - 1;
  if Index < FCount then
  begin
    SearchX := TargetX;
    if not IsFunctionFLess(PXAStarCell(Item)^, PXAStarCell(FList^[Index])^, SearchX, TargetY) then
      Inc(Index)
    else if (Index > 0) and
      IsFunctionFLess(PXAStarCell(Item)^, PXAStarCell(FList^[Index - 1])^, SearchX, TargetY) then
      Dec(Index);
  end;
  if Index < 0 then Index := 0;
  if Index > FCount then Index := FCount;
  Insert(Index, TObject(Item));
end;
{ @end $85BD04 }

{ @routine $85BE1C TXPath_Create }
constructor TXPath.Create;
begin
  FOpenLists[1] := TXAStarList.Create;
  FOpenLists[1].FReleaseStorageOnClear := False;
  FOpenLists[2] := TXAStarList.Create;
  FOpenLists[2].FReleaseStorageOnClear := False;
  FWorld := nil;
  FCollision := nil;
  FStartPoint.X := 0;
  FStartPoint.Y := 0;
  FEndPoint.X := 0;
  FEndPoint.Y := 0;
  FCount := 0;
end;
{ @end $85BE1C }

{ @routine $85BE98 TXPath_Destroy }
destructor TXPath.Destroy;
begin
  FOpenLists[1].Destroy;
  FOpenLists[2].Destroy;
  FPoints := nil;
  FPointBuffers[1] := nil;
  FPointBuffers[2] := nil;
  FWorldPoints := nil;
  inherited Destroy;
end;
{ @end $85BE98 }

{ @routine $85BF0C TXPath_DeleteLocalTrackPoints }
procedure TXPath.DeleteLocalTrackPoints(FirstIndex, LastIndex, PointCount: Integer);
var
  Index, Delta: Integer;
begin
  Delta := LastIndex - FirstIndex;
  for Index := FirstIndex to PointCount - Delta - 2 do
  begin
    FPoints[Index].X := FPoints[Index + Delta + 1].X;
    FPoints[Index].Y := FPoints[Index + Delta + 1].Y;
  end;
end;
{ @end $85BF0C }

{ @routine $85BF50 TXPath_FirstPass }
function TXPath.FirstPass(var PointCount: Integer): Boolean;
var
  I, J, K, L, Step: Integer;
  // Two untouched four-byte native frame slots; original names and types are lost.
  UnreferencedLocal10, UnreferencedLocal14: Integer;
  DX3, DY3, BaseX, BaseY, DX1, DY1, DX2, DY2: Integer;
  Clear: Boolean;
  StartPoint, AdjacentPoint, P, Q: TPathPoint;
  TestX, TestY: Integer;
begin
  Result := False;
  for I := 0 to PointCount - 2 do
  begin
    StartPoint := FPoints[I];
    AdjacentPoint := FPoints[I + 1];
    DX1 := AdjacentPoint.X - StartPoint.X;
    DY1 := AdjacentPoint.Y - StartPoint.Y;
    DX2 := 2;
    DY2 := 2;
    if I > 0 then
    begin
      AdjacentPoint := FPoints[I - 1];
      DX2 := StartPoint.X - AdjacentPoint.X;
      DY2 := StartPoint.Y - AdjacentPoint.Y;
    end;
    if (DX1 <> DX2) or (DY1 <> DY2) then
    begin
      J := I;
      for J := I to PointCount - 2 do
      begin
        P := FPoints[J];
        Q := FPoints[J + 1];
        if (Q.X - P.X <> DX1) or (Q.Y - P.Y <> DY1) then Break;
      end;
      if J >= PointCount - 2 then Exit;
      P := FPoints[J];
      Q := FPoints[J + 1];
      DX2 := Q.X - P.X;
      DY2 := Q.Y - P.Y;
      K := J;
      for K := J to PointCount - 2 do
      begin
        P := FPoints[K];
        Q := FPoints[K + 1];
        if (Q.X - P.X <> DX2) or (Q.Y - P.Y <> DY2) then Break;
      end;
      if K >= PointCount - 2 then Exit;
      P := FPoints[K];
      Q := FPoints[K + 1];
      DX3 := Q.X - P.X;
      DY3 := Q.Y - P.Y;
      Clear := False;
      if (DX3 = DX1) and (DY3 = DY1) then
      begin
        L := K + 1;
        for L := K + 1 to PointCount - 2 do
        begin
          P := FPoints[L];
          Q := FPoints[L + 1];
          if (Q.X - P.X <> DX1) or (Q.Y - P.Y <> DY1) then Break;
        end;
        if L >= PointCount - 2 then Exit;
        Clear := True;
        BaseX := StartPoint.X;
        BaseY := StartPoint.Y;
        for Step := 1 to K - J do
        begin
          TestX := BaseX + Step * DX2;
          TestY := BaseY + Step * DY2;
          if (TestX < 0) or (TestY < 0) or not TXCollisionInterface(FCollision).TestMaskWithWorld(TestX, TestY) then
          begin
            Clear := False;
            Break;
          end;
        end;
        BaseX := DX2 * (K - J) + BaseX;
        BaseY := DY2 * (K - J) + BaseY;
        for Step := 1 to J - I do
        begin
          TestX := BaseX + Step * DX1;
          TestY := BaseY + Step * DY1;
          if (TestX < 0) or (TestY < 0) or not TXCollisionInterface(FCollision).TestMaskWithWorld(TestX, TestY) then
          begin
            Clear := False;
            Break;
          end;
        end;
      end;
      if Clear then
      begin
        Result := True;
        BaseX := StartPoint.X;
        BaseY := StartPoint.Y;
        for Step := 1 to K - J do
        begin
          with FPoints[I + Step] do
          begin
            X := BaseX + Step * DX2;
            Y := BaseY + Step * DY2;
          end;
        end;
        BaseX := DX2 * (K - J) + BaseX;
        BaseY := DY2 * (K - J) + BaseY;
        for Step := 1 to J - I do
        begin
          with FPoints[K - J + I + Step] do
          begin
            X := BaseX + Step * DX1;
            Y := BaseY + Step * DY1;
          end;
        end;
      end;
    end;
  end;
end;
{ @end $85BF50 }

{ @routine $85C398 TXPath_SecondPass }
function TXPath.SecondPass(var PointCount: Integer): Boolean;
var
  DX3, DY3, StepX, StepY, DX1, DY1, DX2, DY2: Integer;
  I, J, K, Step, Radius: Integer;
  // Two untouched four-byte native frame slots; original names and types are lost.
  UnreferencedLocal30, UnreferencedLocal34: Integer;
  BaseX, BaseY, Distance: Integer;
  Clear: Boolean;
  StartPoint, AdjacentPoint, P, Q: TPathPoint;
  TestX, TestY: Integer;
begin
  Result := False;
  for I := 0 to PointCount - 2 do
  begin
    StartPoint := FPoints[I];
    AdjacentPoint := FPoints[I + 1];
    DX1 := AdjacentPoint.X - StartPoint.X;
    DY1 := AdjacentPoint.Y - StartPoint.Y;
    DX2 := 2;
    DY2 := 2;
    if I > 0 then
    begin
      AdjacentPoint := FPoints[I - 1];
      DX2 := StartPoint.X - AdjacentPoint.X;
      DY2 := StartPoint.Y - AdjacentPoint.Y;
    end;
    if (DX1 <> DX2) or (DY1 <> DY2) then
    begin
      J := I;
      for J := I to PointCount - 2 do
      begin
        P := FPoints[J];
        Q := FPoints[J + 1];
        if (Q.X - P.X <> DX1) or (Q.Y - P.Y <> DY1) then Break;
      end;
      if J >= PointCount - 2 then Exit;
      P := FPoints[J];
      Q := FPoints[J + 1];
      DX2 := Q.X - P.X;
      DY2 := Q.Y - P.Y;
      K := J;
      for K := J to PointCount - 2 do
      begin
        P := FPoints[K];
        Q := FPoints[K + 1];
        if (Q.X - P.X <> DX2) or (Q.Y - P.Y <> DY2) then Break;
      end;
      if K >= PointCount - 2 then Exit;
      P := FPoints[K];
      Q := FPoints[K + 1];
      DX3 := Q.X - P.X;
      DY3 := Q.Y - P.Y;
      Clear := False;
      if Abs(DX2 - DX1) + Abs(DY2 - DY1) = 2 then
      begin
        Radius := MinInteger(Integer(K - J), Integer(J - I));
        Clear := False;
        while not Clear and (Radius > 0) do
        begin
          BaseX := FPoints[J - Radius].X;
          BaseY := FPoints[J - Radius].Y;
          StepX := (Abs(DX2 + DX1) + 1) div 2;
          StepX := StepX * Sign(DX2 + DX1);
          StepY := (Abs(DY2 + DY1) + 1) div 2;
          StepY := StepY * Sign(DY2 + DY1);
          Clear := True;
          Distance := MaxInteger(Integer(Abs(BaseX - FPoints[J + Radius].X)),
            Integer(Abs(BaseY - FPoints[J + Radius].Y)));
          for Step := 0 to Distance do
          begin
            TestX := BaseX + Step * StepX;
            TestY := BaseY + Step * StepY;
            if (TestX < 0) or (TestY < 0) or not TXCollisionInterface(FCollision).TestMaskWithWorld(TestX, TestY) then
            begin
              Clear := False;
              Break;
            end;
          end;
          Dec(Radius);
        end;
        if Clear then
        begin
          Result := True;
          Inc(Radius);
          BaseX := FPoints[J - Radius].X;
          BaseY := FPoints[J - Radius].Y;
          Distance := MaxInteger(Integer(Abs(BaseX - FPoints[J + Radius].X)),
            Integer(Abs(BaseY - FPoints[J + Radius].Y)));
          for Step := 0 to Distance do
          begin
            with FPoints[J - Radius + Step] do
            begin
              X := BaseX + Step * StepX;
              Y := BaseY + Step * StepY;
            end;
          end;
          if 2 * Radius > Distance then
          begin
            DeleteLocalTrackPoints(J - Radius + Distance + 1, J + Radius, PointCount);
            PointCount := PointCount - (2 * Radius - Distance);
          end;
        end;
      end;
    end;
  end;
end;
{ @end $85C398 }

{ @routine $85C814 TXPath_SmoothPath }
procedure TXPath.SmoothPath(var PointCount: Integer);
begin
  repeat
    while FirstPass(PointCount) do ;
  until not SecondPass(PointCount);
end;
{ @end $85C814 }

{ @routine $85C838 TXPath_ClearMapCells }
procedure TXPath.ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn: Integer);
var
  CellSize: Word;
  Rows, Columns: Integer;
  Grid: PXAStarCellArray;
  Row, Column: Integer;
begin
  CellSize := TXWorld(FWorld).CellSize;
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  Rows := TXWorld(FWorld).GetPathCellsHeight + 1;
  Columns := TXWorld(FWorld).GetPathCellsWidth + 1;
  for Row := MinRow to MaxRow do
    for Column := MinColumn to MaxColumn do
      if not TXCollisionInterface(FCollision).TestMaskWithWorld(Column, Row) then Grid^[Row][Column].Cost := -2
      else Grid^[Row][Column].Cost := $7FFF;
end;
{ @end $85C838 }

{ @routine $85C8D4 TXPath_CheckGroupsIntersection }
function TXPath.CheckGroupsIntersection(Collection, Group: TObject; Row, Column, GroupIndex: Integer): Boolean;
var
  Height, Width: Single;
  I, J: Integer;
  Footprint, Other: TQuad;
  Center, UnreferencedVector, Axis: TAffineVector;
  OtherX1, OtherX2, OwnX1, OwnX2, OtherZ1, OtherZ2, OwnZ1, OwnZ2: Single;
begin
  Result := False;
  if not ((Collection is TXStretchGroupCollection) and (Group is TXGroup)) then Exit;
  SetVector(Center, (Column - TXWorld(FWorld).Width div 2) * 0.5 + 0.25, 0,
    (Row - TXWorld(FWorld).Height div 2) * 0.5 + 0.25);
  Width := TXGroup(Group).FStretchBrushGroupCols * TXGroup(Group).MinX;
  Height := TXGroup(Group).GetStretchBrushRows * TXGroup(Group).MinY;
  Footprint[0] := VectorAdd(Center, VectorScale(TXGroup(Group).FStretchBrushGroupTargetDirection, Width * 0.5));
  Footprint[1] := VectorAdd(Center, VectorScale(TXGroup(Group).FStretchBrushGroupTargetDirection, -Width * 0.5));
  Footprint[2] := VectorAdd(Footprint[1], VectorScale(TXGroup(Group).GetStretchBrushVDir, Height));
  Footprint[3] := VectorAdd(Footprint[2], VectorScale(TXGroup(Group).FStretchBrushGroupTargetDirection, Width));
  Center := VectorCombine(Footprint[0], Footprint[2], 0.5, 0.5);
  for I := 0 to 3 do
    Footprint[I] := VectorAdd(Center, VectorScale(VectorSubtract(Footprint[I], Center), TXGroup(Group).IntersectionKoef));
  for I := 0 to TXStretchGroupCollection(Collection).GetGroupsCount - 1 do
    if (I < GroupIndex) or (TXGroup(TXStretchGroupCollection(Collection).GetGroupByIndex(I)).FTagFloat = 0) then
    begin
      Center := TXGroup(TXStretchGroupCollection(Collection).GetGroupByIndex(I)).FStretchBrushGroupTargetPosition;
      Width := TXGroup(TXStretchGroupCollection(Collection).GetGroupByIndex(I)).FStretchBrushGroupCols * TXGroup(TXStretchGroupCollection(Collection).GetGroupByIndex(I)).MinX;
      Height := TXGroup(TXStretchGroupCollection(Collection).GetGroupByIndex(I)).GetStretchBrushRows * TXGroup(TXStretchGroupCollection(Collection).GetGroupByIndex(I)).MinY;
      Other[0] := VectorAdd(Center, VectorScale(TXGroup(Group).FStretchBrushGroupTargetDirection, Width / 2));
      Other[1] := VectorAdd(Center, VectorScale(TXGroup(Group).FStretchBrushGroupTargetDirection, -Width / 2));
      Other[2] := VectorAdd(Other[1], VectorScale(TXGroup(Group).GetStretchBrushVDir, Height));
      Other[3] := VectorAdd(Other[2], VectorScale(TXGroup(Group).FStretchBrushGroupTargetDirection, Width));
      Center := VectorCombine(Other[0], Other[2], 0.5, 0.5);
      for J := 0 to 3 do
        Other[J] := VectorAdd(Center, VectorScale(VectorSubtract(Other[J], Center), TXGroup(TXStretchGroupCollection(Collection).GetGroupByIndex(I)).IntersectionKoef));
      Axis := VectorNormalize(VectorSubtract(Other[0], Other[1]));
      SetVector(Center, 0, 0, 0);
      OtherX1 := VectorDotProduct(Axis, ProjectPointOnLine(Other[0], Center, Axis));
      OtherX2 := VectorDotProduct(Axis, ProjectPointOnLine(Other[1], Center, Axis));
      OwnX1 := VectorDotProduct(Axis, ProjectPointOnLine(Footprint[0], Center, Axis));
      OwnX2 := VectorDotProduct(Axis, ProjectPointOnLine(Footprint[1], Center, Axis));
      Axis := VectorNormalize(VectorSubtract(Other[1], Other[2]));
      SetVector(Center, 0, 0, 0);
      OtherZ1 := VectorDotProduct(Axis, ProjectPointOnLine(Other[1], Center, Axis));
      OtherZ2 := VectorDotProduct(Axis, ProjectPointOnLine(Other[2], Center, Axis));
      OwnZ1 := VectorDotProduct(Axis, ProjectPointOnLine(Footprint[1], Center, Axis));
      OwnZ2 := VectorDotProduct(Axis, ProjectPointOnLine(Footprint[2], Center, Axis));
      if (((OwnX1 - OtherX1) * (OwnX1 - OtherX2) <= 0) or
          ((OwnX2 - OtherX1) * (OwnX2 - OtherX2) <= 0) or
          ((OtherX1 - OwnX1) * (OtherX1 - OwnX2) <= 0) or
          ((OtherX2 - OwnX1) * (OtherX2 - OwnX2) <= 0)) and
         (((OwnZ1 - OtherZ1) * (OwnZ1 - OtherZ2) <= 0) or
          ((OwnZ2 - OtherZ1) * (OwnZ2 - OtherZ2) <= 0) or
          ((OtherZ1 - OwnZ1) * (OtherZ1 - OwnZ2) <= 0) or
          ((OtherZ2 - OwnZ1) * (OtherZ2 - OwnZ2) <= 0)) then
      begin
        Result := True;
        Exit;
      end;
    end;
end;
{ @end $85C8D4 }

{ @routine $85D120 TXPath_EnlargeBounds }
procedure TXPath.EnlargeBounds(X, Y: Integer;
  var MinX, MinY, MaxX, MaxY: Integer);
begin
  if X < MinX then MinX := X;
  if X > MaxX then MaxX := X;
  if Y < MinY then MinY := Y;
  if Y > MaxY then MaxY := Y;
end;
{ @end $85D120 }

{ @routine $85D154 TXPath_GetNearestCell }
procedure TXPath.GetNearestCell(Row, Column, Radius: Integer; var FoundRow, FoundColumn: Integer);
var
  Rows, Columns, LastRow, LastColumn, Distance: Integer;
  MinRow, MinColumn, MaxRow, MaxColumn: Integer;
  Grid: PXAStarCellArray;
  R, C: Integer;
begin
  if TXWorld(FWorld).PathGridDirty then
  begin
    ClearMapCells(0, 0, TXWorld(FWorld).Height, TXWorld(FWorld).Width);
    TXWorld(FWorld).PathGridDirty := False;
  end;
  FoundRow := -1;
  FoundColumn := -1;
  MinRow := $7FFFFFFF;
  MinColumn := $7FFFFFFF;
  MaxRow := -$7FFFFFFF;
  MaxColumn := -$7FFFFFFF;
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  Rows := TXWorld(FWorld).GetPathCellsHeight;
  Columns := TXWorld(FWorld).GetPathCellsWidth;
  LastRow := Rows - 1;
  LastColumn := Columns - 1;
  Row := ClampValue(Row, 0, Rows);
  Column := ClampValue(Column, 0, Columns);
  if Grid^[Row][Column].Cost = $7FFF then
  begin
    FoundRow := Row;
    FoundColumn := Column;
    Exit;
  end;
  Grid^[Row][Column].Cost := 1;
  EnlargeBounds(Row, Column, MinRow, MinColumn, MaxRow, MaxColumn);
  Distance := 1;
  while Distance < Radius do
  begin
    for R := Row - Radius to Row + Radius do
      for C := Column - Radius to Column + Radius do
        if IsInRangeI(R, 0, Rows) and IsInRangeI(C, 0, Columns) then
          if Grid^[R][C].Cost = Distance then
        begin
          if IsInRangeI(R + 1, 0, LastRow) and IsInRangeI(C, 0, LastColumn) then
          begin
            if Grid^[R + 1][C].Cost = $7FFF then
            begin
              FoundRow := R + 1;
              FoundColumn := C;
              ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
              Exit;
            end
            else if Grid^[R + 1][C].Cost = -2 then
            begin
              Grid^[R + 1][C].Cost := Distance + 1;
              EnlargeBounds(R + 1, C, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
          end;
          if IsInRangeI(R - 1, 0, LastRow) and IsInRangeI(C, 0, LastColumn) then
          begin
            if Grid^[R - 1][C].Cost = $7FFF then
            begin
              FoundRow := R - 1;
              FoundColumn := C;
              ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
              Exit;
            end
            else if Grid^[R - 1][C].Cost = -2 then
            begin
              Grid^[R - 1][C].Cost := Distance + 1;
              EnlargeBounds(R - 1, C, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
          end;
          if IsInRangeI(R, 0, LastRow) and IsInRangeI(C - 1, 0, LastColumn) then
          begin
            if Grid^[R][C - 1].Cost = $7FFF then
            begin
              FoundRow := R;
              FoundColumn := C - 1;
              ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
              Exit;
            end
            else if Grid^[R][C - 1].Cost = -2 then
            begin
              Grid^[R][C - 1].Cost := Distance + 1;
              EnlargeBounds(R, C - 1, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
          end;
          if IsInRangeI(R, 0, LastRow) and IsInRangeI(C + 1, 0, LastColumn) then
          begin
            if Grid^[R][C + 1].Cost = $7FFF then
            begin
              FoundRow := R;
              FoundColumn := C + 1;
              ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
              Exit;
            end
            else if Grid^[R][C + 1].Cost = -2 then
            begin
              Grid^[R][C + 1].Cost := Distance + 1;
              EnlargeBounds(R, C + 1, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
          end;
        end;
    Inc(Distance);
  end;
  ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
end;
{ @end $85D154 }

{ @routine $85D598 TXPath_GetNearestCellForGroup }
procedure TXPath.GetNearestCell(Row, Column: Integer; var Layer: Integer; MaxLayer, MaxIdle: Integer;
  var FoundRow, FoundColumn: Integer; Collection, Group: TObject; GroupIndex: Integer;
  var MinRow, MinColumn, MaxRow, MaxColumn: Integer); // @identity GetNearestCellForGroup
var
  Cost: Integer;
  // Untouched native EBP-$14 slot; original local name and type are lost.
  UnreferencedLocal14: Integer;
  Rows, Columns, Idle: Integer;
  Expanded, Found: Boolean;
  CellSize: Word;
  Grid: PXAStarCellArray;
  R, C: Integer;
begin
  if TXWorld(FWorld).PathGridDirty then
  begin
    ClearMapCells(0, 0, TXWorld(FWorld).Height, TXWorld(FWorld).Width);
    TXWorld(FWorld).PathGridDirty := False;
  end;
  CellSize := TXWorld(FWorld).CellSize;
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  Rows := TXWorld(FWorld).GetPathCellsHeight;
  Columns := TXWorld(FWorld).GetPathCellsWidth;
  Grid^[Row][Column].Cost := 1;
  EnlargeBounds(Row, Column, MinRow, MinColumn, MaxRow, MaxColumn);
  FoundRow := -1;
  FoundColumn := -1;
  Expanded := True;
  Idle := 0;
  while (Idle < MaxIdle) and (Layer < MaxLayer) do
  begin
    Expanded := False;
    Found := False;
    for R := Row - Layer - 1 to Row + Layer + 1 do
      for C := Column - Layer - 1 to Column + Layer + 1 do
        if IsInRange(R, 0, Rows) and IsInRangeI(C, 0, Columns) and
           (Grid^[R][C].Cost = Layer) then
        begin
          if IsInRange(R, 0, Rows) and IsInRangeI(C - 1, 0, Columns) and
             ((Grid^[R][C - 1].Cost = $7FFF) or (Grid^[R][C - 1].Cost = -1)) then
          begin
            Cost := Grid^[R][C - 1].Cost;
            if Cost <> -2 then
            begin
              Grid^[R][C - 1].Cost := Layer + 1;
              EnlargeBounds(R, C - 1, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
            Expanded := True;
            if not Found then
              if (Cost = $7FFF) and TXCollisionInterface(FCollision).TestMaskWithWorld(C - 1, R) and
                not CheckGroupsIntersection(Collection, Group, R, C - 1, GroupIndex) then
              begin
                FoundRow := R;
                FoundColumn := C - 1;
                Found := True;
              end;
          end;
          if IsInRange(R, 0, Rows) and IsInRangeI(C + 1, 0, Columns) and
             ((Grid^[R][C + 1].Cost = $7FFF) or (Grid^[R][C + 1].Cost = -1)) then
          begin
            Cost := Grid^[R][C + 1].Cost;
            if Cost <> -2 then
            begin
              Grid^[R][C + 1].Cost := Layer + 1;
              EnlargeBounds(R, C + 1, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
            Expanded := True;
            if not Found then
              if (Cost = $7FFF) and TXCollisionInterface(FCollision).TestMaskWithWorld(C + 1, R) and
                not CheckGroupsIntersection(Collection, Group, R, C + 1, GroupIndex) then
              begin
                FoundRow := R;
                FoundColumn := C + 1;
                Found := True;
              end;
          end;
          if IsInRange(R - 1, 0, Rows) and IsInRangeI(C, 0, Columns) and
             ((Grid^[R - 1][C].Cost = $7FFF) or (Grid^[R - 1][C].Cost = -1)) then
          begin
            Cost := Grid^[R - 1][C].Cost;
            if Cost <> -2 then
            begin
              Grid^[R - 1][C].Cost := Layer + 1;
              EnlargeBounds(R - 1, C, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
            Expanded := True;
            if not Found then
              if (Cost = $7FFF) and TXCollisionInterface(FCollision).TestMaskWithWorld(C, R - 1) and
                not CheckGroupsIntersection(Collection, Group, R - 1, C, GroupIndex) then
              begin
                FoundRow := R - 1;
                FoundColumn := C;
                Found := True;
              end;
          end;
          if IsInRange(R + 1, 0, Rows) and IsInRangeI(C, 0, Columns) and
             ((Grid^[R + 1][C].Cost = $7FFF) or (Grid^[R + 1][C].Cost = -1)) then
          begin
            Cost := Grid^[R + 1][C].Cost;
            if Cost <> -2 then
            begin
              Grid^[R + 1][C].Cost := Layer + 1;
              EnlargeBounds(R + 1, C, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
            Expanded := True;
            if not Found then
              if (Cost = $7FFF) and TXCollisionInterface(FCollision).TestMaskWithWorld(C, R + 1) and
                not CheckGroupsIntersection(Collection, Group, R + 1, C, GroupIndex) then
              begin
                FoundRow := R + 1;
                FoundColumn := C;
                Found := True;
              end;
          end;
        end;
    if not Expanded then Inc(Idle) else Idle := 0;
    if Found then Break;
    Inc(Layer);
  end;
end;
{ @end $85D598 }

procedure TXPath.GetNearestCellByPriority(Row, Column, Radius, Priority: Integer; var FoundRow, FoundColumn: Integer);
var
  Rows, Columns, LastRow, LastColumn, Distance: Integer;
  MinRow, MinColumn, MaxRow, MaxColumn: Integer;
  Grid: PXAStarCellArray;
  R, C: Integer;

  function CheckCell(ARow, AColumn: Integer): Boolean;
  begin
    Result := TXWorld(FWorld).Cells[ARow, AColumn].Priority = Priority;
  end;

begin
  if TXWorld(FWorld).PathGridDirty then
  begin
    ClearMapCells(0, 0, TXWorld(FWorld).Height, TXWorld(FWorld).Width);
    TXWorld(FWorld).PathGridDirty := False;
  end;
  FoundRow := -1;
  FoundColumn := -1;
  MinRow := $7FFFFFFF;
  MinColumn := $7FFFFFFF;
  MaxRow := -$7FFFFFFF;
  MaxColumn := -$7FFFFFFF;
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  Rows := TXWorld(FWorld).GetPathCellsHeight;
  Columns := TXWorld(FWorld).GetPathCellsWidth;
  LastRow := Rows - 1;
  LastColumn := Columns - 1;
  Row := ClampValue(Row, 0, Rows);
  Column := ClampValue(Column, 0, Columns);
  if TXWorld(FWorld).Cells[Row, Column].Priority = Priority then
  begin
    FoundRow := Row;
    FoundColumn := Column;
    Exit;
  end;
  Grid^[Row][Column].Cost := 1;
  EnlargeBounds(Row, Column, MinRow, MinColumn, MaxRow, MaxColumn);
  Distance := 1;
  while Distance < Radius do
  begin
    for R := Row - Radius to Row + Radius do
      for C := Column - Radius to Column + Radius do
        if IsInRangeI(R, 0, Rows) and IsInRangeI(C, 0, Columns) then
          if Grid^[R][C].Cost = Distance then
        begin
          if IsInRangeI(R + 1, 0, LastRow) and IsInRangeI(C, 0, LastColumn) then
          begin
            if TXWorld(FWorld).Cells[R, C].Priority = Priority then
            begin
              FoundRow := R + 1;
              FoundColumn := C;
              ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
              Exit;
            end
            else if Grid^[R + 1][C].Cost = -2 then
            begin
              Grid^[R + 1][C].Cost := Distance + 1;
              EnlargeBounds(R + 1, C, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
          end;
          if IsInRangeI(R - 1, 0, LastRow) and IsInRangeI(C, 0, LastColumn) then
          begin
            if TXWorld(FWorld).Cells[R - 1, C].Priority = Priority then
            begin
              FoundRow := R - 1;
              FoundColumn := C;
              ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
              Exit;
            end
            else if Grid^[R - 1][C].Cost = -2 then
            begin
              Grid^[R - 1][C].Cost := Distance + 1;
              EnlargeBounds(R - 1, C, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
          end;
          if IsInRangeI(R, 0, LastRow) and IsInRangeI(C - 1, 0, LastColumn) then
          begin
            if TXWorld(FWorld).Cells[R, C - 1].Priority = Priority then
            begin
              FoundRow := R;
              FoundColumn := C - 1;
              ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
              Exit;
            end
            else if Grid^[R][C - 1].Cost = -2 then
            begin
              Grid^[R][C - 1].Cost := Distance + 1;
              EnlargeBounds(R, C - 1, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
          end;
          if IsInRangeI(R, 0, LastRow) and IsInRangeI(C + 1, 0, LastColumn) then
          begin
            if TXWorld(FWorld).Cells[R, C + 1].Priority = Priority then
            begin
              FoundRow := R;
              FoundColumn := C + 1;
              ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
              Exit;
            end
            else if Grid^[R][C + 1].Cost = -2 then
            begin
              Grid^[R][C + 1].Cost := Distance + 1;
              EnlargeBounds(R, C + 1, MinRow, MinColumn, MaxRow, MaxColumn);
            end;
          end;
        end;
    Inc(Distance);
  end;
  ClearMapCells(MinRow, MinColumn, MaxRow, MaxColumn);
end;

{ @routine $85DB28 TXPath_PutQuad }
procedure TXPath.PutQuad(const Quad: TQuad; var MinRow, MinColumn, MaxRow, MaxColumn: Integer);
var
  Rows, Columns, LowX, HighX, LowZ, HighZ: Integer;
  Grid: PXAStarCellArray;
  I, Row, Column: Integer;
begin
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  Rows := TXWorld(FWorld).GetPathCellsHeight;
  Columns := TXWorld(FWorld).GetPathCellsWidth;
  LowX := $7FFFFFFF;
  LowZ := $7FFFFFFF;
  HighX := -$7FFFFFFF;
  HighZ := -$7FFFFFFF;
  for I := 0 to 3 do
  begin
    if LowX > Quad[I][0] then LowX := OSWGeometry.Round(Quad[I][0]);
    if HighX < Quad[I][0] then HighX := OSWGeometry.Round(Quad[I][0]);
    if LowZ > Quad[I][2] then LowZ := OSWGeometry.Round(Quad[I][2]);
    if HighZ < Quad[I][2] then HighZ := OSWGeometry.Round(Quad[I][2]);
  end;
  for Row := 2 * LowZ - 1 to 2 * HighZ + 1 do
    for Column := 2 * LowX - 1 to 2 * HighX + 1 do
      if IsInRangeI(Row, -Rows div 2, Rows div 2 - 1) and
         IsInRangeI(Column, -Columns div 2, Columns div 2 - 1) then
        if (IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], Column / 2, Row / 2) = 1) or
           (IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], Column / 2, (Row + 1) / 2) = 1) or
           (IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], (Column + 1) / 2, Row / 2) = 1) or
           (IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], (Column + 1) / 2, (Row + 1) / 2) = 1) then
          if Grid^[Row + Rows div 2][Column + Columns div 2].Cost = $7FFF then
          begin
            Grid^[Row + Rows div 2][Column + Columns div 2].Cost := -1;
            EnlargeBounds(Row + Rows div 2, Column + Columns div 2,
              MinRow, MinColumn, MaxRow, MaxColumn);
          end;
end;
{ @end $85DB28 }

{ @routine $85DDF0 TXPath_GetPath }
function TXPath.GetPath: Boolean;
type
  TSearchValues = array[1..2] of Integer;
var
  StartRow, StartColumn, EndRow, EndColumn, FirstPoint: Integer;
  Row, Column, ReservedRow, RowPlus, RowMinus, ColumnPlus, ColumnMinus: Integer;
  BlockSize, WorldWidth, WorldHeight: Integer;
  TargetRows, TargetColumns: TSearchValues;
  Candidate: TXAStarCell;
  ForwardEnd, ReverseEnd: TPathPoint;
  NextCost, OffsetX, OffsetY, Rows, Columns, LastRow, LastColumn, CellSize: Word;
  Costs: TSearchValues;
  Grid: PXAStarCellArray;
  DirtyGrid: PXPathCellChangedArray;
  SearchIndex, PathIndex: Integer;

  function NeighbourChecked(Side, Row, Column, NeighbourRow, NeighbourColumn: Integer;
    var FromRow, FromColumn, ToRow, ToColumn: Integer): Boolean;
  begin
    if TXWorld(FWorld).GetPathCellsAsAddress^[NeighbourRow][NeighbourColumn].Flags = 3 - Side then
    begin
      FromRow := Row;
      FromColumn := Column;
      ToRow := NeighbourRow;
      ToColumn := NeighbourColumn;
      Result := True;
      Exit;
    end;
    Result := False;
  end;

begin
  if TXWorld(FWorld).PathGridDirty then
  begin
    WorldWidth := TXWorld(FWorld).Width;
    WorldHeight := TXWorld(FWorld).Height;
    ClearMapCells(0, 0, WorldHeight, WorldWidth);
    TXWorld(FWorld).PathGridDirty := False;
  end;
  CellSize := TXWorld(FWorld).CellSize;
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  DirtyGrid := TXWorld(FWorld).GetPathCellChangedAsAddress;
  Rows := TXWorld(FWorld).GetPathCellsHeight + 1;
  Columns := TXWorld(FWorld).GetPathCellsWidth + 1;
  LastRow := Rows - 1;
  LastColumn := Columns - 1;
  BlockSize := TXWorld(FWorld).BlockSize;
  FOpenLists[1].Clear;
  FOpenLists[2].Clear;
  StartRow := FStartPoint.Y div CellSize;
  StartColumn := FStartPoint.X div CellSize;
  EndRow := FEndPoint.Y div CellSize;
  EndColumn := FEndPoint.X div CellSize;
  if (StartRow < 0) or (StartRow >= Rows) or (StartColumn < 0) or (StartColumn >= Columns) then
  begin
    Result := False;
    Exit;
  end;
  if (StartRow = EndRow) and (StartColumn = EndColumn) then
  begin
    Result := False;
    Exit;
  end;
  if (FWorld <> nil) and (FCollision <> nil) then
  begin
    if not TXCollisionInterface(FCollision).TestMaskWithWorld(FEndPoint.X, FEndPoint.Y) then
    begin
      Result := False;
      Exit;
    end;
    FCount := 0;
    OffsetX := FStartPoint.X mod CellSize;
    OffsetY := FStartPoint.Y mod CellSize;
    Costs[1] := 0;
    Costs[2] := 0;
    TargetRows[1] := EndRow;
    TargetColumns[1] := EndColumn;
    TargetRows[2] := StartRow;
    TargetColumns[2] := StartColumn;
    with Grid^[StartRow][StartColumn] do Cost := 0;
    DirtyGrid^[StartRow div BlockSize][StartColumn div BlockSize].Dirty := True;
    FOpenLists[1].Add(@Grid^[StartRow, StartColumn]);
    FOpenLists[2].Add(@Grid^[EndRow][EndColumn]);
    SearchIndex := 1;
    repeat
      Candidate := PXAStarCell(FOpenLists[SearchIndex].First)^;
      Row := Candidate.X;
      Column := Candidate.Y;
      RowPlus := Row + 1;
      ColumnPlus := Column + 1;
      RowMinus := Row - 1;
      ColumnMinus := Column - 1;
      Costs[SearchIndex] := Candidate.Cost;
      if (LastRow >= RowPlus) and (LastColumn >= ColumnPlus) then
        if TXCollisionInterface(FCollision).TestMaskWithWorld(ColumnPlus * CellSize + OffsetX, RowPlus * CellSize + OffsetY) then
        case SearchIndex of
          2:
            if ((Grid^[RowPlus][ColumnPlus].Flags div 2) = 0) and
               (FOpenLists[SearchIndex].IndexOf(@Grid^[RowPlus][ColumnPlus]) = -1) then
              FOpenLists[SearchIndex].Add(@Grid^[RowPlus][ColumnPlus]);
          1:
            if Grid^[RowPlus][ColumnPlus].Cost > Grid^[Row][Column].Cost then
            begin
              NextCost := Costs[SearchIndex] + 1;
              with Grid^[RowPlus][ColumnPlus] do
                if NextCost < Cost then
                begin
                  Cost := NextCost;
                  DirtyGrid^[RowPlus div BlockSize][ColumnPlus div BlockSize].Dirty := True;
                  Direction := rdSouthEast;
                end;
              if ((Grid^[RowPlus][ColumnPlus].Flags mod 2) = 0) and
                 (FOpenLists[SearchIndex].IndexOf(@Grid^[RowPlus][ColumnPlus]) = -1) then
                FOpenLists[SearchIndex].SortedInsert(@Grid^[RowPlus][ColumnPlus], TargetRows[SearchIndex], TargetColumns[SearchIndex]);
            end;
        end;
      if (RowMinus >= 0) and (LastColumn >= ColumnPlus) then
        if TXCollisionInterface(FCollision).TestMaskWithWorld(ColumnPlus * CellSize + OffsetX, RowMinus * CellSize + OffsetY) then
        case SearchIndex of
          2:
            if ((Grid^[RowMinus][ColumnPlus].Flags div 2) = 0) and
               (FOpenLists[SearchIndex].IndexOf(@Grid^[RowMinus][ColumnPlus]) = -1) then
              FOpenLists[SearchIndex].Add(@Grid^[RowMinus][ColumnPlus]);
          1:
            if Grid^[RowMinus][ColumnPlus].Cost > Grid^[Row][Column].Cost then
            begin
              NextCost := Costs[SearchIndex] + 1;
              with Grid^[RowMinus][ColumnPlus] do
                if NextCost < Cost then
                begin
                  Cost := NextCost;
                  DirtyGrid^[RowMinus div BlockSize][ColumnPlus div BlockSize].Dirty := True;
                  Direction := rdNorthEast;
                end;
              if ((Grid^[RowMinus][ColumnPlus].Flags mod 2) = 0) and
                 (FOpenLists[SearchIndex].IndexOf(@Grid^[RowMinus][ColumnPlus]) = -1) then
                FOpenLists[SearchIndex].SortedInsert(@Grid^[RowMinus][ColumnPlus], TargetRows[SearchIndex], TargetColumns[SearchIndex]);
            end;
        end;
      if (LastRow >= RowPlus) and (ColumnMinus >= 0) then
        if TXCollisionInterface(FCollision).TestMaskWithWorld(ColumnMinus * CellSize + OffsetX, RowPlus * CellSize + OffsetY) then
        case SearchIndex of
          2:
            if ((Grid^[RowPlus][ColumnMinus].Flags div 2) = 0) and
               (FOpenLists[SearchIndex].IndexOf(@Grid^[RowPlus][ColumnMinus]) = -1) then
              FOpenLists[SearchIndex].Add(@Grid^[RowPlus][ColumnMinus]);
          1:
            if Grid^[RowPlus][ColumnMinus].Cost > Grid^[Row][Column].Cost then
            begin
              NextCost := Costs[SearchIndex] + 1;
              with Grid^[RowPlus][ColumnMinus] do
                if NextCost < Cost then
                begin
                  Cost := NextCost;
                  DirtyGrid^[RowPlus div BlockSize][ColumnMinus div BlockSize].Dirty := True;
                  Direction := rdSouthWest;
                end;
              if ((Grid^[RowPlus][ColumnMinus].Flags mod 2) = 0) and
                 (FOpenLists[SearchIndex].IndexOf(@Grid^[RowPlus][ColumnMinus]) = -1) then
                FOpenLists[SearchIndex].SortedInsert(@Grid^[RowPlus][ColumnMinus], TargetRows[SearchIndex], TargetColumns[SearchIndex]);
            end;
        end;
      if (RowMinus >= 0) and (ColumnMinus >= 0) then
        if TXCollisionInterface(FCollision).TestMaskWithWorld(ColumnMinus * CellSize + OffsetX, RowMinus * CellSize + OffsetY) then
        case SearchIndex of
          2:
            if ((Grid^[RowMinus][ColumnMinus].Flags div 2) = 0) and
               (FOpenLists[SearchIndex].IndexOf(@Grid^[RowMinus][ColumnMinus]) = -1) then
              FOpenLists[SearchIndex].Add(@Grid^[RowMinus][ColumnMinus]);
          1:
            if Grid^[RowMinus][ColumnMinus].Cost > Grid^[Row][Column].Cost then
            begin
              NextCost := Costs[SearchIndex] + 1;
              with Grid^[RowMinus][ColumnMinus] do
                if NextCost < Cost then
                begin
                  Cost := NextCost;
                  DirtyGrid^[RowMinus div BlockSize][ColumnMinus div BlockSize].Dirty := True;
                  Direction := rdNorthWest;
                end;
              if ((Grid^[RowMinus][ColumnMinus].Flags mod 2) = 0) and
                 (FOpenLists[SearchIndex].IndexOf(@Grid^[RowMinus][ColumnMinus]) = -1) then
                FOpenLists[SearchIndex].SortedInsert(@Grid^[RowMinus][ColumnMinus], TargetRows[SearchIndex], TargetColumns[SearchIndex]);
            end;
        end;
      if (LastRow >= RowPlus) then
        if TXCollisionInterface(FCollision).TestMaskWithWorld(Column * CellSize + OffsetX, RowPlus * CellSize + OffsetY) then
        case SearchIndex of
          2:
            if ((Grid^[RowPlus][Column].Flags div 2) = 0) and
               (FOpenLists[SearchIndex].IndexOf(@Grid^[RowPlus][Column]) = -1) then
              FOpenLists[SearchIndex].Add(@Grid^[RowPlus][Column]);
          1:
            if Grid^[RowPlus][Column].Cost > Grid^[Row][Column].Cost then
            begin
              NextCost := Costs[SearchIndex] + 1;
              with Grid^[RowPlus][Column] do
                if NextCost < Cost then
                begin
                  Cost := NextCost;
                  DirtyGrid^[RowPlus div BlockSize][Column div BlockSize].Dirty := True;
                  Direction := rdSouth;
                end;
              if ((Grid^[RowPlus][Column].Flags mod 2) = 0) and
                 (FOpenLists[SearchIndex].IndexOf(@Grid^[RowPlus][Column]) = -1) then
                FOpenLists[SearchIndex].SortedInsert(@Grid^[RowPlus][Column], TargetRows[SearchIndex], TargetColumns[SearchIndex]);
            end;
        end;
      if (RowMinus >= 0) then
        if TXCollisionInterface(FCollision).TestMaskWithWorld(Column * CellSize + OffsetX, RowMinus * CellSize + OffsetY) then
        case SearchIndex of
          2:
            if ((Grid^[RowMinus][Column].Flags div 2) = 0) and
               (FOpenLists[SearchIndex].IndexOf(@Grid^[RowMinus][Column]) = -1) then
              FOpenLists[SearchIndex].Add(@Grid^[RowMinus][Column]);
          1:
            if Grid^[RowMinus][Column].Cost > Grid^[Row][Column].Cost then
            begin
              NextCost := Costs[SearchIndex] + 1;
              with Grid^[RowMinus][Column] do
                begin
                  Cost := NextCost;
                  DirtyGrid^[RowMinus div BlockSize][Column div BlockSize].Dirty := True;
                  Direction := rdNorth;
                end;
              if ((Grid^[RowMinus][Column].Flags mod 2) = 0) and
                 (FOpenLists[SearchIndex].IndexOf(@Grid^[RowMinus][Column]) = -1) then
                FOpenLists[SearchIndex].SortedInsert(@Grid^[RowMinus][Column], TargetRows[SearchIndex], TargetColumns[SearchIndex]);
            end;
        end;
      if (LastColumn >= ColumnPlus) then
        if TXCollisionInterface(FCollision).TestMaskWithWorld(ColumnPlus * CellSize + OffsetX, Row * CellSize + OffsetY) then
        case SearchIndex of
          2:
            if ((Grid^[Row][ColumnPlus].Flags div 2) = 0) and
               (FOpenLists[SearchIndex].IndexOf(@Grid^[Row][ColumnPlus]) = -1) then
              FOpenLists[SearchIndex].Add(@Grid^[Row][ColumnPlus]);
          1:
            if Grid^[Row][ColumnPlus].Cost > Grid^[Row][Column].Cost then
            begin
              NextCost := Costs[SearchIndex] + 1;
              with Grid^[Row][ColumnPlus] do
                begin
                  Cost := NextCost;
                  DirtyGrid^[Row div BlockSize][ColumnPlus div BlockSize].Dirty := True;
                  Direction := rdEast;
                end;
              if ((Grid^[Row][ColumnPlus].Flags mod 2) = 0) and
                 (FOpenLists[SearchIndex].IndexOf(@Grid^[Row][ColumnPlus]) = -1) then
                FOpenLists[SearchIndex].SortedInsert(@Grid^[Row][ColumnPlus], TargetRows[SearchIndex], TargetColumns[SearchIndex]);
            end;
        end;
      if (ColumnMinus >= 0) then
        if TXCollisionInterface(FCollision).TestMaskWithWorld(ColumnMinus * CellSize + OffsetX, Row * CellSize + OffsetY) then
        case SearchIndex of
          2:
            if ((Grid^[Row][ColumnMinus].Flags div 2) = 0) and
               (FOpenLists[SearchIndex].IndexOf(@Grid^[Row][ColumnMinus]) = -1) then
              FOpenLists[SearchIndex].Add(@Grid^[Row][ColumnMinus]);
          1:
            if Grid^[Row][ColumnMinus].Cost > Grid^[Row][Column].Cost then
            begin
              NextCost := Costs[SearchIndex] + 1;
              with Grid^[Row][ColumnMinus] do
                begin
                  Cost := NextCost;
                  DirtyGrid^[Row div BlockSize][ColumnMinus div BlockSize].Dirty := True;
                  Direction := rdWest;
                end;
              if ((Grid^[Row][ColumnMinus].Flags mod 2) = 0) and
                 (FOpenLists[SearchIndex].IndexOf(@Grid^[Row][ColumnMinus]) = -1) then
                FOpenLists[SearchIndex].SortedInsert(@Grid^[Row][ColumnMinus], TargetRows[SearchIndex], TargetColumns[SearchIndex]);
            end;
        end;
      Inc(Grid^[Row][Column].Flags, SearchIndex);
      DirtyGrid^[Row div BlockSize][Column div BlockSize].Dirty := True;
      FOpenLists[SearchIndex].Delete(FOpenLists[SearchIndex].IndexOf(@Grid^[Row][Column]));
      Costs[SearchIndex] := Costs[SearchIndex] + 1;
      SearchIndex := 3 - SearchIndex;
    until (Grid^[TargetRows[1]][TargetColumns[1]].Cost = Costs[1]) or
          (Costs[SearchIndex] > TXWorld(FWorld).MaxPathCost) or (FOpenLists[SearchIndex].Count = 0);
    if Grid^[FEndPoint.Y div CellSize][FEndPoint.X div CellSize].Cost = Costs[1] then
    begin
      Inc(Costs[1]);
      SetLength(FWorldPoints, Costs[1] + 3);
      SetLength(FPoints, Costs[1] + 3);
      FPoints[Costs[1] - 1].X := FEndPoint.X div CellSize;
      FPoints[Costs[1] - 1].Y := FEndPoint.Y div CellSize;
      PathIndex := Costs[1] - 1;
      Row := Costs[1] - 1;
      while PathIndex > 0 do
      begin
        if FPoints[Row].X - 1 >= 0 then
          if Grid^[FPoints[Row].Y][FPoints[Row].X - 1].Cost < PathIndex then
            if Grid^[FPoints[Row].Y][FPoints[Row].X - 1].Cost >= 0 then
            begin
              PathIndex := Grid^[FPoints[Row].Y][FPoints[Row].X - 1].Cost;
              FPoints[Row - 1].X := FPoints[Row].X - 1;
              FPoints[Row - 1].Y := FPoints[Row].Y;
            end;
        if FPoints[Row].X + 1 < Columns then
          if Grid^[FPoints[Row].Y][FPoints[Row].X + 1].Cost < PathIndex then
            if Grid^[FPoints[Row].Y][FPoints[Row].X + 1].Cost >= 0 then
            begin
              PathIndex := Grid^[FPoints[Row].Y][FPoints[Row].X + 1].Cost;
              FPoints[Row - 1].X := FPoints[Row].X + 1;
              FPoints[Row - 1].Y := FPoints[Row].Y;
            end;
        if FPoints[Row].Y - 1 >= 0 then
          if Grid^[FPoints[Row].Y - 1][FPoints[Row].X].Cost < PathIndex then
            if Grid^[FPoints[Row].Y - 1][FPoints[Row].X].Cost >= 0 then
            begin
              PathIndex := Grid^[FPoints[Row].Y - 1][FPoints[Row].X].Cost;
              FPoints[Row - 1].X := FPoints[Row].X;
              FPoints[Row - 1].Y := FPoints[Row].Y - 1;
            end;
        if FPoints[Row].Y + 1 < Rows then
          if Grid^[FPoints[Row].Y + 1][FPoints[Row].X].Cost < PathIndex then
            if Grid^[FPoints[Row].Y + 1][FPoints[Row].X].Cost >= 0 then
            begin
              PathIndex := Grid^[FPoints[Row].Y + 1][FPoints[Row].X].Cost;
              FPoints[Row - 1].X := FPoints[Row].X;
              FPoints[Row - 1].Y := FPoints[Row].Y + 1;
            end;
        if (FPoints[Row].X - 1 >= 0) and (FPoints[Row].Y - 1 >= 0) then
          if Grid^[FPoints[Row].Y - 1][FPoints[Row].X - 1].Cost < PathIndex then
            if Grid^[FPoints[Row].Y - 1][FPoints[Row].X - 1].Cost >= 0 then
            begin
              PathIndex := Grid^[FPoints[Row].Y - 1][FPoints[Row].X - 1].Cost;
              FPoints[Row - 1].X := FPoints[Row].X - 1;
              FPoints[Row - 1].Y := FPoints[Row].Y - 1;
            end;
        // The native +X/-Y bound reads the world-point array here.
        if (FWorldPoints[Row].X + 1 < Columns) and (FPoints[Row].Y - 1 >= 0) then
          if Grid^[FPoints[Row].Y - 1][FPoints[Row].X + 1].Cost < PathIndex then
            if Grid^[FPoints[Row].Y - 1][FPoints[Row].X + 1].Cost >= 0 then
            begin
              PathIndex := Grid^[FPoints[Row].Y - 1][FPoints[Row].X + 1].Cost;
              FPoints[Row - 1].X := FPoints[Row].X + 1;
              FPoints[Row - 1].Y := FPoints[Row].Y - 1;
            end;
        if (FPoints[Row].X - 1 >= 0) and (FPoints[Row].Y + 1 < Rows) then
          if Grid^[FPoints[Row].Y + 1][FPoints[Row].X - 1].Cost < PathIndex then
            if Grid^[FPoints[Row].Y + 1][FPoints[Row].X - 1].Cost >= 0 then
            begin
              PathIndex := Grid^[FPoints[Row].Y + 1][FPoints[Row].X - 1].Cost;
              FPoints[Row - 1].X := FPoints[Row].X - 1;
              FPoints[Row - 1].Y := FPoints[Row].Y + 1;
            end;
        if (FPoints[Row].X + 1 < Columns) and (FPoints[Row].Y + 1 < Rows) then
          if Grid^[FPoints[Row].Y + 1][FPoints[Row].X + 1].Cost < PathIndex then
            if Grid^[FPoints[Row].Y + 1][FPoints[Row].X + 1].Cost >= 0 then
            begin
              PathIndex := Grid^[FPoints[Row].Y + 1][FPoints[Row].X + 1].Cost;
              FPoints[Row - 1].X := FPoints[Row].X + 1;
              FPoints[Row - 1].Y := FPoints[Row].Y + 1;
            end;
        Dec(Row);
      end;
      FirstPoint := Row;
      for PathIndex := 0 to Costs[1] - FirstPoint do
        FPoints[PathIndex] := FPoints[PathIndex + FirstPoint];
      Dec(Costs[1], FirstPoint);
      SmoothPath(Costs[1]);
      for Row := Costs[1] - 1 downto 0 do
      begin
        FWorldPoints[Row].X := FPoints[Row].X * CellSize + OffsetX;
        FWorldPoints[Row].Y := FPoints[Row].Y * CellSize + OffsetY;
      end;
      FCount := Costs[1];
      TXWorld(FWorld).ResetPathCells;
      Result := True;
    end
    else
    begin
      TXWorld(FWorld).ResetPathCells;
      Result := False;
    end;
  end
  else Result := False;
end;
{ @end $85DDF0 }

{ @routine $85F618 TXPath_BuildPathTrack }
procedure TXPath.BuildPathTrack;
var
  Direction, LastDirection: Byte;
  Track: TXTrackPoint;
  I, Lookahead: Integer;
  Hit: TAffineVector;

  // @nested $85F558 GetDirection
  function GetDirection(First, Last: Integer): Byte; // @addr $85F558
  var
    X, Y, NextX, NextY: Integer;
  begin
    X := FPoints[First].X;
    Y := FPoints[First].Y;
    NextX := FPoints[Last].X;
    NextY := FPoints[Last].Y;
    if (X = NextX) and (NextY = Y - 1) then Result := 0
    else if (NextX = X + 1) and (NextY = Y - 1) then Result := 1
    else if (NextX = X + 1) and (Y = NextY) then Result := 2
    else if (NextX = X + 1) and (NextY = Y + 1) then Result := 3
    else if (X = NextX) and (NextY = Y + 1) then Result := 4
    else if (NextX = X - 1) and (NextY = Y + 1) then Result := 5
    else if (NextX = X - 1) and (Y = NextY) then Result := 6
    else if (NextX = X - 1) and (NextY = Y - 1) then Result := 7
    else Result := 8;
  end;

begin
  Track := TXGameObject(TXCollisionInterface(FCollision).FOwner).FMoveData;
  Track.AddPoint(TXWorld(FWorld).WorldToPosition(TCellPoint(FStartPoint)));
  if FCount > 2 then
  begin
    LastDirection := GetDirection(0, 1);
    for I := 2 to FCount - 1 do
    begin
      Direction := GetDirection(I - 1, I);
      if Direction <> LastDirection then
      begin
        Track.AddPoint(TXWorld(FWorld).WorldToPosition(TCellPoint(FPoints[I - 1])));
        LastDirection := Direction;
      end;
    end;
  end;
  Track.AddPoint(TXWorld(FWorld).WorldToPosition(TCellPoint(FEndPoint)));
  I := 0;
  while I < Track.GetPointCount - 1 do
  begin
    Lookahead := I + 2;
    while Lookahead < Track.GetPointCount do
    begin
      if TXCollisionInterface(FCollision).CheckLine(Track.GetPointsInfo(I).Position, Track.GetPointsInfo(Lookahead).Position, Hit) <> ctsNone then Break;
      Track.DeletePoint(Lookahead - 1);
    end;
    Inc(I);
  end;
end;
{ @end $85F618 }

function TXPath.CheckTrackPoints(var InvalidIndex: Integer): Boolean;
var
  I: Integer;
begin
  Result := True;
  InvalidIndex := -1;
  for I := 0 to FCount - 2 do
  begin
    if Abs(FWorldPoints[I].X - FWorldPoints[I + 1].X) > 1 then
    begin
      Result := False;
      InvalidIndex := I;
      Exit;
    end;
    if Abs(FWorldPoints[I].Y - FWorldPoints[I + 1].Y) > 1 then
    begin
      Result := False;
      InvalidIndex := I;
      Exit;
    end;
  end;
end;

function TXPath.CheckLocalTrackPoints(var InvalidIndex: Integer): Boolean;
var
  I: Integer;
begin
  Result := True;
  InvalidIndex := -1;
  for I := 0 to FCount - 2 do
  begin
    if Abs(FPoints[I].X - FPoints[I + 1].X) > 1 then
    begin
      Result := False;
      InvalidIndex := I;
      Exit;
    end;
    if Abs(FPoints[I].Y - FPoints[I + 1].Y) > 1 then
    begin
      Result := False;
      InvalidIndex := I;
      Exit;
    end;
  end;
end;

{ @routine $85F800 TXPath_BuildPathTrackToList }
procedure TXPath.BuildPathTrack(Points: TAffineVectorList); // @identity BuildPathTrackToList
var
  LastDirection, Direction: Byte;
  I: Integer;
  Point: TAffineVector;

  // @nested $85F740 GetDirection
  function GetDirection(First, Last: Integer): Byte; // @addr $85F740
  var
    X, Y, NextX, NextY: Integer;
  begin
    X := FWorldPoints[First].X;
    Y := FWorldPoints[First].Y;
    NextX := FWorldPoints[Last].X;
    NextY := FWorldPoints[Last].Y;
    if (X = NextX) and (NextY = Y - 1) then Result := 0
    else if (NextX = X + 1) and (NextY = Y - 1) then Result := 1
    else if (NextX = X + 1) and (Y = NextY) then Result := 2
    else if (NextX = X + 1) and (NextY = Y + 1) then Result := 3
    else if (X = NextX) and (NextY = Y + 1) then Result := 4
    else if (NextX = X - 1) and (NextY = Y + 1) then Result := 5
    else if (NextX = X - 1) and (Y = NextY) then Result := 6
    else if (NextX = X - 1) and (NextY = Y - 1) then Result := 7
    else Result := 8;
  end;

begin
  if Points <> nil then
    if FCollision <> nil then
    begin
      Points.Clear;
      Points.Add(TXWorld(FWorld).WorldToPosition(TCellPoint(FStartPoint)));
      if FCount > 2 then
      begin
        LastDirection := GetDirection(0, 1);
        for I := 1 to FCount - 2 do
        begin
          Direction := GetDirection(I, I + 1);
          if Direction <> LastDirection then
          begin
            Point := TXWorld(FWorld).WorldToPosition(TCellPoint(FWorldPoints[I]));
            Points.Add(Point);
            LastDirection := Direction;
          end;
        end;
      end;
      Points.Add(TXWorld(FWorld).WorldToPosition(TCellPoint(FEndPoint)));
    end;
end;
{ @end $85F800 }

{$IFDEF FPC}
var
  gMTPathPoolLock: TCriticalSection = nil;
  gMTPathPool: TPathWorkerPool = nil;
  gMTPathConfig: TPathConfig;
  gMTPathConfigLoaded: Boolean = False;

function ResolveMTPathIniFileName(const IniFileName: string): string;
var
  ExeLocalPath: string;
begin
  Result := IniFileName;
  if (Result <> '') and FileExists(Result) then
    Exit;
  if (IniFileName <> '') and (ExtractFilePath(IniFileName) = '') then
  begin
    ExeLocalPath := ExtractFilePath(ParamStr(0)) + IniFileName;
    if FileExists(ExeLocalPath) then
      Result := ExeLocalPath;
  end;
end;

function GetMTPathConfig: TPathConfig;
var
  IniPath: string;
begin
  if gMTPathPoolLock <> nil then
    gMTPathPoolLock.Enter;
  try
    if not gMTPathConfigLoaded then
    begin
      IniPath := ResolveMTPathIniFileName('cossacks.ini');
      gMTPathConfig := LoadPathfindConfigFromIni(IniPath);
      gMTPathConfigLoaded := True;
    end;
    Result := gMTPathConfig;
  finally
    if gMTPathPoolLock <> nil then
      gMTPathPoolLock.Leave;
  end;
end;

function GetMTPathWorkerPool(InitialGridCells: Integer): TPathWorkerPool;
var
  IniPath: string;
begin
  if gMTPathPoolLock <> nil then
    gMTPathPoolLock.Enter;
  try
    if gMTPathPool = nil then
    begin
      IniPath := ResolveMTPathIniFileName('cossacks.ini');
      gMTPathConfig := LoadPathfindConfigFromIni(IniPath);
      gMTPathConfigLoaded := True;
      gMTPathPool := TPathWorkerPool.CreateFromIni(IniPath, InitialGridCells);
    end
    else if InitialGridCells > 0 then
      gMTPathPool.PreallocateScratch(InitialGridCells);
    Result := gMTPathPool;
  finally
    if gMTPathPoolLock <> nil then
      gMTPathPoolLock.Leave;
  end;
end;

procedure ShutdownMTPathWorkerPool;
begin
  if gMTPathPoolLock <> nil then
    gMTPathPoolLock.Enter;
  try
    FreeAndNil(gMTPathPool);
    gMTPathConfigLoaded := False;
  finally
    if gMTPathPoolLock <> nil then
      gMTPathPoolLock.Leave;
  end;
end;

function BuildMTPathSnapshotFromWorld(WorldObj: TObject; Version: LongWord): TPathGridSnapshot;
var
  WObj: TXWorld;
  W, H, X, Y, Prio: Integer;
  Mask, PrioByte: Byte;
begin
  Result := nil;
  if (WorldObj = nil) or not (WorldObj is TXWorld) then
    Exit;
  WObj := TXWorld(WorldObj);
  W := WObj.Width;
  H := WObj.Height;
  if (W <= 0) or (H <= 0) then
    Exit;

  Result := TPathGridSnapshot.Create(W, H, WObj.CellSize, WObj.BlockSize);
  for Y := 0 to H - 1 do
    for X := 0 to W - 1 do
    begin
      if (Y <= High(WObj.Cells)) and (X <= High(WObj.Cells[Y])) and Assigned(WObj.Cells[Y, X]) then
        Prio := WObj.Cells[Y, X].Priority
      else
        Prio := 0;

      if Prio < 0 then
        PrioByte := 0
      else if Prio > 255 then
        PrioByte := 255
      else
        PrioByte := Byte(Prio);

      // Mirrors TXWorld.UpdatePathCells threshold (Priority > 1 -> obstacle)
      if Prio > 1 then
        Mask := PATH_LAYER_NONE
      else
        Mask := PATH_LAYER_TERRAIN;

      Result.SetCell(X, Y, Mask, PrioByte, 0);
    end;
  Result.Seal(Version);
end;

procedure SolveMTPathBatch(Snapshot: TPathGridSnapshot; const Requests: TPathRequestArray;
  out Results: TPathResultArray);
var
  Pool: TPathWorkerPool;
begin
  SetLength(Results, 0);
  if (Snapshot = nil) or (Length(Requests) = 0) then
    Exit;
  Pool := GetMTPathWorkerPool(Snapshot.CellCount);
  Pool.SolveBatch(Snapshot, Requests, Results);
end;

procedure SolveMTPathBatchForWorld(WorldObj: TObject; const Requests: TPathRequestArray;
  out Results: TPathResultArray; SnapshotVersion: LongWord);
var
  Snapshot: TPathGridSnapshot;
begin
  SetLength(Results, 0);
  if Length(Requests) = 0 then
    Exit;
  Snapshot := BuildMTPathSnapshotFromWorld(WorldObj, SnapshotVersion);
  if Snapshot = nil then
    Exit;
  try
    SolveMTPathBatch(Snapshot, Requests, Results);
  finally
    Snapshot.Free;
  end;
end;

procedure TXPath.ApplyMTPathResult(const Res: TPathResult);
var
  I, CellSize, OffsetX, OffsetY: Integer;
begin
  if (not Res.Found) or (Res.PathLength <= 0) then
  begin
    FCount := 0;
    Exit;
  end;

  CellSize := 1;
  if (FWorld <> nil) and (FWorld is TXWorld) and (TXWorld(FWorld).CellSize > 0) then
    CellSize := TXWorld(FWorld).CellSize;
  OffsetX := FStartPoint.X mod CellSize;
  OffsetY := FStartPoint.Y mod CellSize;

  SetLength(FPoints, Res.PathLength);
  SetLength(FWorldPoints, Res.PathLength);
  for I := 0 to Res.PathLength - 1 do
  begin
    FPoints[I].X := Res.Points[I].X;
    FPoints[I].Y := Res.Points[I].Y;
    FWorldPoints[I].X := Res.Points[I].X * CellSize + OffsetX;
    FWorldPoints[I].Y := Res.Points[I].Y * CellSize + OffsetY;
  end;
  FCount := Res.PathLength;
end;
{$ENDIF}

// @unit-initialization $85F90C
// @unit-finalization $85F8DC
initialization
{$IFDEF FPC}
  gMTPathPoolLock := TCriticalSection.Create;
finalization
  ShutdownMTPathWorkerPool;
  FreeAndNil(gMTPathPoolLock);
{$ENDIF}
end.
