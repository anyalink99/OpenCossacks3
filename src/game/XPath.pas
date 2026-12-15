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
    procedure HeapPush(Item: Pointer; TargetX, TargetY: Integer);
    function HeapPop(TargetX, TargetY: Integer): Pointer;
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
  if FCount <= 0 then
  begin
    Add(TObject(Item));
    Exit;
  end;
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

procedure TXAStarList.HeapPush(Item: Pointer; TargetX, TargetY: Integer);
var
  Pos, Parent, NewCap: Integer;
  ParentItem: TObject;
begin
  if FCount = FCapacity then
  begin
    NewCap := FCapacity * 2;
    if NewCap < 256 then NewCap := 256;
    SetCapacity(NewCap);
  end;
  Pos := FCount;
  Inc(FCount);
  while Pos > 0 do
  begin
    Parent := (Pos - 1) shr 1;
    ParentItem := FList^[Parent];
    if IsFunctionFLess(PXAStarCell(Item)^, PXAStarCell(ParentItem)^, TargetX, TargetY) then
    begin
      FList^[Pos] := ParentItem;
      Pos := Parent;
    end
    else
      Break;
  end;
  FList^[Pos] := TObject(Item);
end;

function TXAStarList.HeapPop(TargetX, TargetY: Integer): Pointer;
var
  Pos, Left, Right, Best: Integer;
  LastItem: TObject;
begin
  if FCount <= 0 then
  begin
    Result := nil;
    Exit;
  end;
  Result := Pointer(FList^[0]);
  Dec(FCount);
  if FCount > 0 then
  begin
    LastItem := FList^[FCount];
    Pos := 0;
    while True do
    begin
      Left := (Pos shl 1) + 1;
      if Left >= FCount then Break;
      Best := Left;
      Right := Left + 1;
      if (Right < FCount) and
         IsFunctionFLess(PXAStarCell(FList^[Right])^, PXAStarCell(FList^[Left])^, TargetX, TargetY) then
        Best := Right;
      if IsFunctionFLess(PXAStarCell(FList^[Best])^, PXAStarCell(LastItem)^, TargetX, TargetY) then
      begin
        FList^[Pos] := FList^[Best];
        Pos := Best;
      end
      else
        Break;
    end;
    FList^[Pos] := LastItem;
  end;
end;

{ @routine $85BE1C TXPath_Create }
constructor TXPath.Create;
begin
  FOpenLists[1] := TXAStarList.Create;
  FOpenLists[1].FReleaseStorageOnClear := False;
  FOpenLists[1].GrowthDelta := 256;
  FOpenLists[2] := TXAStarList.Create;
  FOpenLists[2].FReleaseStorageOnClear := False;
  FOpenLists[2].GrowthDelta := 256;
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
    if I > PointCount - 2 then Break;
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
    if I > PointCount - 2 then Break;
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
  MaxR, MaxC: Integer;
  Grid: PXAStarCellArray;
  CollisionIntf: TXCollisionInterface;
  Row, Column: Integer;
begin
  if (FWorld = nil) or (FCollision = nil) then Exit;
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  MaxR := TXWorld(FWorld).GetPathCellsHeight;
  MaxC := TXWorld(FWorld).GetPathCellsWidth;
  if MinRow < 0 then MinRow := 0;
  if MaxRow > MaxR then MaxRow := MaxR;
  if MinColumn < 0 then MinColumn := 0;
  if MaxColumn > MaxC then MaxColumn := MaxC;
  CollisionIntf := TXCollisionInterface(FCollision);
  for Row := MinRow to MaxRow do
    for Column := MinColumn to MaxColumn do
      if not CollisionIntf.TestMaskWithWorld(Column, Row) then Grid^[Row][Column].Cost := -2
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
  ScanMinR, ScanMaxR, ScanMinC, ScanMaxC: Integer;
  Grid: PXAStarCellArray;
  R, C: Integer;
  Expanded: Boolean;
begin
  FoundRow := -1;
  FoundColumn := -1;
  if (FWorld = nil) or (FCollision = nil) then Exit;
  if TXWorld(FWorld).PathGridDirty then
  begin
    ClearMapCells(0, 0, TXWorld(FWorld).Height, TXWorld(FWorld).Width);
    TXWorld(FWorld).PathGridDirty := False;
  end;
  MinRow := $7FFFFFFF;
  MinColumn := $7FFFFFFF;
  MaxRow := -$7FFFFFFF;
  MaxColumn := -$7FFFFFFF;
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  Rows := TXWorld(FWorld).GetPathCellsHeight;
  Columns := TXWorld(FWorld).GetPathCellsWidth;
  if (Rows <= 0) or (Columns <= 0) then Exit;
  LastRow := Rows - 1;
  LastColumn := Columns - 1;
  Row := ClampValue(Row, 0, LastRow);
  Column := ClampValue(Column, 0, LastColumn);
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
    Expanded := False;
    ScanMinR := MinRow;
    ScanMaxR := MaxRow;
    ScanMinC := MinColumn;
    ScanMaxC := MaxColumn;
    if ScanMinR < Row - Radius then ScanMinR := Row - Radius;
    if ScanMaxR > Row + Radius then ScanMaxR := Row + Radius;
    if ScanMinC < Column - Radius then ScanMinC := Column - Radius;
    if ScanMaxC > Column + Radius then ScanMaxC := Column + Radius;
    if ScanMinR < 0 then ScanMinR := 0;
    if ScanMaxR > Rows then ScanMaxR := Rows;
    if ScanMinC < 0 then ScanMinC := 0;
    if ScanMaxC > Columns then ScanMaxC := Columns;
    for R := ScanMinR to ScanMaxR do
      for C := ScanMinC to ScanMaxC do
        if Grid^[R][C].Cost = Distance then
        begin
          if (R + 1 >= 0) and (R + 1 <= LastRow) and (C >= 0) and (C <= LastColumn) then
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
              Expanded := True;
            end;
          end;
          if (R - 1 >= 0) and (R - 1 <= LastRow) and (C >= 0) and (C <= LastColumn) then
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
              Expanded := True;
            end;
          end;
          if (R >= 0) and (R <= LastRow) and (C - 1 >= 0) and (C - 1 <= LastColumn) then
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
              Expanded := True;
            end;
          end;
          if (R >= 0) and (R <= LastRow) and (C + 1 >= 0) and (C + 1 <= LastColumn) then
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
              Expanded := True;
            end;
          end;
        end;
    if not Expanded then Break;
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
  Rows, Columns, Idle: Integer;
  ScanMinR, ScanMaxR, ScanMinC, ScanMaxC: Integer;
  Expanded, Found: Boolean;
  Grid: PXAStarCellArray;
  CollisionIntf: TXCollisionInterface;
  R, C: Integer;
begin
  FoundRow := -1;
  FoundColumn := -1;
  if (FWorld = nil) or (FCollision = nil) then Exit;
  if TXWorld(FWorld).PathGridDirty then
  begin
    ClearMapCells(0, 0, TXWorld(FWorld).Height, TXWorld(FWorld).Width);
    TXWorld(FWorld).PathGridDirty := False;
  end;
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  Rows := TXWorld(FWorld).GetPathCellsHeight;
  Columns := TXWorld(FWorld).GetPathCellsWidth;
  if (Row < 0) or (Row > Rows) or (Column < 0) or (Column > Columns) then Exit;
  CollisionIntf := TXCollisionInterface(FCollision);
  Grid^[Row][Column].Cost := 1;
  EnlargeBounds(Row, Column, MinRow, MinColumn, MaxRow, MaxColumn);
  Idle := 0;
  while (Idle < MaxIdle) and (Layer < MaxLayer) do
  begin
    Expanded := False;
    Found := False;
    ScanMinR := Row - Layer - 1;
    ScanMaxR := Row + Layer + 1;
    ScanMinC := Column - Layer - 1;
    ScanMaxC := Column + Layer + 1;
    if ScanMinR < 0 then ScanMinR := 0;
    if ScanMaxR > Rows then ScanMaxR := Rows;
    if ScanMinC < 0 then ScanMinC := 0;
    if ScanMaxC > Columns then ScanMaxC := Columns;
    for R := ScanMinR to ScanMaxR do
      for C := ScanMinC to ScanMaxC do
        if Grid^[R][C].Cost = Layer then
        begin
          if (C - 1 >= 0) and (C - 1 <= Columns) and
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
              if (Cost = $7FFF) and CollisionIntf.TestMaskWithWorld(C - 1, R) and
                not CheckGroupsIntersection(Collection, Group, R, C - 1, GroupIndex) then
              begin
                FoundRow := R;
                FoundColumn := C - 1;
                Found := True;
              end;
          end;
          if (C + 1 >= 0) and (C + 1 <= Columns) and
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
              if (Cost = $7FFF) and CollisionIntf.TestMaskWithWorld(C + 1, R) and
                not CheckGroupsIntersection(Collection, Group, R, C + 1, GroupIndex) then
              begin
                FoundRow := R;
                FoundColumn := C + 1;
                Found := True;
              end;
          end;
          if (R - 1 >= 0) and (R - 1 <= Rows) and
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
              if (Cost = $7FFF) and CollisionIntf.TestMaskWithWorld(C, R - 1) and
                not CheckGroupsIntersection(Collection, Group, R - 1, C, GroupIndex) then
              begin
                FoundRow := R - 1;
                FoundColumn := C;
                Found := True;
              end;
          end;
          if (R + 1 >= 0) and (R + 1 <= Rows) and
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
              if (Cost = $7FFF) and CollisionIntf.TestMaskWithWorld(C, R + 1) and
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
  ScanMinR, ScanMaxR, ScanMinC, ScanMaxC: Integer;
  Grid: PXAStarCellArray;
  R, C: Integer;
  Expanded: Boolean;
begin
  FoundRow := -1;
  FoundColumn := -1;
  if (FWorld = nil) or (FCollision = nil) then Exit;
  if TXWorld(FWorld).PathGridDirty then
  begin
    ClearMapCells(0, 0, TXWorld(FWorld).Height, TXWorld(FWorld).Width);
    TXWorld(FWorld).PathGridDirty := False;
  end;
  MinRow := $7FFFFFFF;
  MinColumn := $7FFFFFFF;
  MaxRow := -$7FFFFFFF;
  MaxColumn := -$7FFFFFFF;
  Grid := TXWorld(FWorld).GetPathCellsAsAddress;
  Rows := TXWorld(FWorld).GetPathCellsHeight;
  Columns := TXWorld(FWorld).GetPathCellsWidth;
  if (Rows <= 0) or (Columns <= 0) then Exit;
  LastRow := Rows - 1;
  LastColumn := Columns - 1;
  Row := ClampValue(Row, 0, LastRow);
  Column := ClampValue(Column, 0, LastColumn);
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
    Expanded := False;
    ScanMinR := MinRow;
    ScanMaxR := MaxRow;
    ScanMinC := MinColumn;
    ScanMaxC := MaxColumn;
    if ScanMinR < Row - Radius then ScanMinR := Row - Radius;
    if ScanMaxR > Row + Radius then ScanMaxR := Row + Radius;
    if ScanMinC < Column - Radius then ScanMinC := Column - Radius;
    if ScanMaxC > Column + Radius then ScanMaxC := Column + Radius;
    if ScanMinR < 0 then ScanMinR := 0;
    if ScanMaxR > Rows then ScanMaxR := Rows;
    if ScanMinC < 0 then ScanMinC := 0;
    if ScanMaxC > Columns then ScanMaxC := Columns;
    for R := ScanMinR to ScanMaxR do
      for C := ScanMinC to ScanMaxC do
        if Grid^[R][C].Cost = Distance then
        begin
          if (R + 1 >= 0) and (R + 1 <= LastRow) and (C >= 0) and (C <= LastColumn) then
          begin
            if TXWorld(FWorld).Cells[R + 1, C].Priority = Priority then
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
              Expanded := True;
            end;
          end;
          if (R - 1 >= 0) and (R - 1 <= LastRow) and (C >= 0) and (C <= LastColumn) then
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
              Expanded := True;
            end;
          end;
          if (R >= 0) and (R <= LastRow) and (C - 1 >= 0) and (C - 1 <= LastColumn) then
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
              Expanded := True;
            end;
          end;
          if (R >= 0) and (R <= LastRow) and (C + 1 >= 0) and (C + 1 <= LastColumn) then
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
              Expanded := True;
            end;
          end;
        end;
    if not Expanded then Break;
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
const
  FLAG_CLOSED1 = 1;
  FLAG_CLOSED2 = 2;
  FLAG_OPEN1   = 4;
  FLAG_OPEN2   = 8;
var
  StartRow, StartColumn, EndRow, EndColumn, FirstPoint: Integer;
  Row, Column, RowPlus, RowMinus, ColumnPlus, ColumnMinus: Integer;
  BlockSize, WorldWidth, WorldHeight, Head2: Integer;
  TargetRows, TargetColumns: TSearchValues;
  CandidatePtr: PXAStarCell;
  Candidate: TXAStarCell;
  NextCost, OffsetX, OffsetY, Rows, Columns, LastRow, LastColumn, CellSize: Word;
  Costs: TSearchValues;
  Grid: PXAStarCellArray;
  DirtyGrid: PXPathCellChangedArray;
  WorldObj: TXWorld;
  CollisionIntf: TXCollisionInterface;
  SearchIndex, PathIndex: Integer;

  procedure ProcessNeighbor(NR, NC: Integer; Dir: TXRotationDirection);
  var
    Neighbor: PXAStarCell;
  begin
    if not CollisionIntf.TestMaskWithWorld(NC * CellSize + OffsetX, NR * CellSize + OffsetY) then
      Exit;
    Neighbor := @Grid^[NR][NC];
    if SearchIndex = 2 then
    begin
      if (Neighbor^.Flags and (FLAG_CLOSED2 or FLAG_OPEN2)) = 0 then
      begin
        Neighbor^.Flags := Neighbor^.Flags or FLAG_OPEN2;
        DirtyGrid^[NR div BlockSize][NC div BlockSize].Dirty := True;
        FOpenLists[2].Add(TObject(Neighbor));
      end;
    end
    else
    begin
      if Neighbor^.Cost > Candidate.Cost then
      begin
        NextCost := Costs[1] + 1;
        if NextCost < Neighbor^.Cost then
        begin
          Neighbor^.Cost := NextCost;
          DirtyGrid^[NR div BlockSize][NC div BlockSize].Dirty := True;
          Neighbor^.Direction := Dir;
        end;
        if (Neighbor^.Flags and (FLAG_CLOSED1 or FLAG_OPEN1)) = 0 then
        begin
          Neighbor^.Flags := Neighbor^.Flags or FLAG_OPEN1;
          DirtyGrid^[NR div BlockSize][NC div BlockSize].Dirty := True;
          FOpenLists[1].HeapPush(Neighbor, TargetRows[1], TargetColumns[1]);
        end;
      end;
    end;
  end;

begin
  Result := False;
  if (FWorld = nil) or (FCollision = nil) then Exit;
  WorldObj := TXWorld(FWorld);
  CollisionIntf := TXCollisionInterface(FCollision);
  if WorldObj.PathGridDirty then
  begin
    WorldWidth := WorldObj.Width;
    WorldHeight := WorldObj.Height;
    ClearMapCells(0, 0, WorldHeight, WorldWidth);
    WorldObj.PathGridDirty := False;
  end;
  CellSize := WorldObj.CellSize;
  if CellSize = 0 then Exit;
  Grid := WorldObj.GetPathCellsAsAddress;
  DirtyGrid := WorldObj.GetPathCellChangedAsAddress;
  Rows := WorldObj.GetPathCellsHeight + 1;
  Columns := WorldObj.GetPathCellsWidth + 1;
  LastRow := Rows - 1;
  LastColumn := Columns - 1;
  BlockSize := WorldObj.BlockSize;
  FOpenLists[1].Clear;
  FOpenLists[2].Clear;
  StartRow := FStartPoint.Y div CellSize;
  StartColumn := FStartPoint.X div CellSize;
  EndRow := FEndPoint.Y div CellSize;
  EndColumn := FEndPoint.X div CellSize;
  if (StartRow < 0) or (StartRow >= Rows) or (StartColumn < 0) or (StartColumn >= Columns) then
    Exit;
  if (EndRow < 0) or (EndRow >= Rows) or (EndColumn < 0) or (EndColumn >= Columns) then
    Exit;
  if (StartRow = EndRow) and (StartColumn = EndColumn) then
    Exit;
  if not CollisionIntf.TestMaskWithWorld(FEndPoint.X, FEndPoint.Y) then
    Exit;

  FCount := 0;
  OffsetX := FStartPoint.X mod CellSize;
  OffsetY := FStartPoint.Y mod CellSize;
  Costs[1] := 0;
  Costs[2] := 0;
  TargetRows[1] := EndRow;
  TargetColumns[1] := EndColumn;
  TargetRows[2] := StartRow;
  TargetColumns[2] := StartColumn;

  Grid^[StartRow][StartColumn].Cost := 0;
  Grid^[StartRow][StartColumn].Flags := Grid^[StartRow][StartColumn].Flags or FLAG_OPEN1;
  DirtyGrid^[StartRow div BlockSize][StartColumn div BlockSize].Dirty := True;
  FOpenLists[1].HeapPush(@Grid^[StartRow][StartColumn], EndRow, EndColumn);

  Grid^[EndRow][EndColumn].Flags := Grid^[EndRow][EndColumn].Flags or FLAG_OPEN2;
  DirtyGrid^[EndRow div BlockSize][EndColumn div BlockSize].Dirty := True;
  FOpenLists[2].Add(TObject(@Grid^[EndRow][EndColumn]));
  Head2 := 0;

  SearchIndex := 1;
  repeat
    if SearchIndex = 1 then
    begin
      CandidatePtr := PXAStarCell(FOpenLists[1].HeapPop(EndRow, EndColumn));
      Candidate := CandidatePtr^;
      CandidatePtr^.Flags := (CandidatePtr^.Flags and not FLAG_OPEN1) or FLAG_CLOSED1;
    end
    else
    begin
      CandidatePtr := PXAStarCell(FOpenLists[2].List^[Head2]);
      Inc(Head2);
      Candidate := CandidatePtr^;
      CandidatePtr^.Flags := (CandidatePtr^.Flags and not FLAG_OPEN2) or FLAG_CLOSED2;
    end;
    Row := Candidate.X;
    Column := Candidate.Y;
    DirtyGrid^[Row div BlockSize][Column div BlockSize].Dirty := True;
    RowPlus := Row + 1;
    ColumnPlus := Column + 1;
    RowMinus := Row - 1;
    ColumnMinus := Column - 1;
    Costs[SearchIndex] := Candidate.Cost;
    if (LastRow >= RowPlus) and (LastColumn >= ColumnPlus) then
      ProcessNeighbor(RowPlus, ColumnPlus, rdSouthEast);
    if (RowMinus >= 0) and (LastColumn >= ColumnPlus) then
      ProcessNeighbor(RowMinus, ColumnPlus, rdNorthEast);
    if (LastRow >= RowPlus) and (ColumnMinus >= 0) then
      ProcessNeighbor(RowPlus, ColumnMinus, rdSouthWest);
    if (RowMinus >= 0) and (ColumnMinus >= 0) then
      ProcessNeighbor(RowMinus, ColumnMinus, rdNorthWest);
    if (LastRow >= RowPlus) then
      ProcessNeighbor(RowPlus, Column, rdSouth);
    if (RowMinus >= 0) then
      ProcessNeighbor(RowMinus, Column, rdNorth);
    if (LastColumn >= ColumnPlus) then
      ProcessNeighbor(Row, ColumnPlus, rdEast);
    if (ColumnMinus >= 0) then
      ProcessNeighbor(Row, ColumnMinus, rdWest);
    Costs[SearchIndex] := Costs[SearchIndex] + 1;
    SearchIndex := 3 - SearchIndex;
  until (Grid^[EndRow][EndColumn].Cost = Costs[1]) or
        (Costs[SearchIndex] > WorldObj.MaxPathCost) or
        ((SearchIndex = 1) and (FOpenLists[1].Count = 0)) or
        ((SearchIndex = 2) and (Head2 >= FOpenLists[2].Count));

  if Grid^[EndRow][EndColumn].Cost = Costs[1] then
  begin
    Inc(Costs[1]);
    SetLength(FWorldPoints, Costs[1] + 3);
    SetLength(FPoints, Costs[1] + 3);
    FPoints[Costs[1] - 1].X := EndColumn;
    FPoints[Costs[1] - 1].Y := EndRow;
    PathIndex := Costs[1] - 1;
    Row := Costs[1] - 1;
    while (PathIndex > 0) and (Row > 0) do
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
      if (FPoints[Row].X + 1 < Columns) and (FPoints[Row].Y - 1 >= 0) then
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
    WorldObj.ResetPathCells;
    Result := True;
  end
  else
  begin
    WorldObj.ResetPathCells;
    Result := False;
  end;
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
  gMTPathAllocatedCells: Integer = 0;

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
      gMTPathAllocatedCells := InitialGridCells;
    end
    else if InitialGridCells > gMTPathAllocatedCells then
    begin
      gMTPathPool.PreallocateScratch(InitialGridCells);
      gMTPathAllocatedCells := InitialGridCells;
    end;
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
    gMTPathAllocatedCells := 0;
  finally
    if gMTPathPoolLock <> nil then
      gMTPathPoolLock.Leave;
  end;
end;

function BuildMTPathSnapshotFromWorld(WorldObj: TObject; Version: LongWord): TPathGridSnapshot;
var
  WObj: TXWorld;
  W, H, X, Y, Prio, MaxY, MaxX, RowOffset: Integer;
  PassPtr, PrioPtr: PByte;
  Cell: TXCell;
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
  PassPtr := Result.PassMaskData;
  PrioPtr := Result.PriorityData;
  MaxY := High(WObj.Cells);
  if MaxY >= H then MaxY := H - 1;
  for Y := 0 to MaxY do
  begin
    RowOffset := Y * W;
    MaxX := High(WObj.Cells[Y]);
    if MaxX >= W then MaxX := W - 1;
    PassPtr := Result.PassMaskData;
    Inc(PassPtr, RowOffset);
    PrioPtr := Result.PriorityData;
    Inc(PrioPtr, RowOffset);
    for X := 0 to MaxX do
    begin
      Cell := WObj.Cells[Y, X];
      if Cell <> nil then
        Prio := Cell.Priority
      else
        Prio := 0;

      if Prio < 0 then
        PrioPtr^ := 0
      else if Prio > 255 then
        PrioPtr^ := 255
      else
        PrioPtr^ := Byte(Prio);

      // Mirrors TXWorld.UpdatePathCells threshold (Priority > 1 -> obstacle)
      if Prio > 1 then
        PassPtr^ := PATH_LAYER_NONE
      else
        PassPtr^ := PATH_LAYER_TERRAIN;

      Inc(PrioPtr);
      Inc(PassPtr);
    end;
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
  I, Len, CellSize, OffsetX, OffsetY: Integer;
begin
  Len := Res.PathLength;
  if Len > Length(Res.Points) then
    Len := Length(Res.Points);
  if (not Res.Found) or (Len <= 0) then
  begin
    FCount := 0;
    Exit;
  end;

  CellSize := 1;
  if (FWorld <> nil) and (FWorld is TXWorld) and (TXWorld(FWorld).CellSize > 0) then
    CellSize := TXWorld(FWorld).CellSize;
  OffsetX := FStartPoint.X mod CellSize;
  OffsetY := FStartPoint.Y mod CellSize;

  SetLength(FPoints, Len);
  SetLength(FWorldPoints, Len);
  for I := 0 to Len - 1 do
  begin
    FPoints[I].X := Res.Points[I].X;
    FPoints[I].Y := Res.Points[I].Y;
    FWorldPoints[I].X := Res.Points[I].X * CellSize + OffsetX;
    FWorldPoints[I].Y := Res.Points[I].Y * CellSize + OffsetY;
  end;
  FCount := Len;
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
