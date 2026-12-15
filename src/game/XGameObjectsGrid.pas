unit XGameObjectsGrid;

interface
uses Classes, OSWPersistentClasses, OSWGeometry, XGameObject, XTypes, Types, XCollisionMask;

type
  TXGridDefragMode = (gdmHoleVertical, gdmBalanceVertical, gdmHoleHorizontal, gdmBalanceHorizontal); // @size $01
  TXGridDefragModes = set of TXGridDefragMode; // @size $01
  TXGridGameObjectMap = array of array of TXGameObject;

  TXGameObjectsGrid = class(TObject) // @size $64
  public
    Cells: TXGridGameObjectMap; // @offset $04
    Changed: Boolean; // @offset $08
    ForceRebuild: Boolean; // @offset $09
    Count: Integer; // @offset $0C
    Width: Integer; // @offset $10
    Columns: Integer; // @offset $14
    Height: Integer; // @offset $18
    RequestedFormation: TXGridFormat; // @offset $1C
    Formation: TXGridFormat; // @offset $1D
    OwnerGroup: TObject; // @offset $20
    OnChanged: TNotifyEvent; // @offset $28
    MinimumColumns: Integer; // @offset $30
    MaximumColumns: Integer; // @offset $34
    FNeedsDefragmentation: Boolean; // @offset $38
    SortByPriority: Boolean; // @offset $39
    LayoutChanges: TXGridDefragModes; // @offset $3A
    MinX: Integer; // @offset $3C
    MaxX: Integer; // @offset $40
    MaxY: Integer; // @offset $44
    MinY: Integer; // @offset $48
    MaxHoleVertical: Integer; // @offset $4C
    MaxHoleHorizontal: Integer; // @offset $50
    MaxUnbalanceVertical: Integer; // @offset $54
    MaxUnbalanceHorizontal: Integer; // @offset $58
    ScratchObjects: TPersistentObjectList; // @offset $5C
    FStaticGrid: Boolean; // @offset $60
    constructor Create; // @addr $7C0448
    procedure Clear; // @addr $7C04F0
    destructor Destroy; override; // @addr $7C04BC
    procedure Rebuild(NewFormation: TXGridFormat; NewWidth: Integer); overload; // @addr $7C0850 @identity RebuildFormation
    function CalcRows(ColumnCount: Integer): Integer; // @addr $7C2238
    procedure SetGridFormatChanged(Value: TXGridFormat); // @addr $7C255C
    procedure SetUsePriorities(Value: Boolean); // @addr $7C2834
    function FindGameObjectNotIndexed(Obj: TXGameObject): TSmallPoint; // @addr $7C21E8
    function FindGameObject(Obj: TXGameObject): TSmallPoint; // @addr $7C2190
    function IsGameObjectInRow(Obj: TXGameObject; Index: Integer): Boolean; // @addr $7C2050
    function IsGameObjectInCol(Obj: TXGameObject; Index: Integer): Boolean; // @addr $7C20F0
    procedure LoadFromBinStream(Stream: TStream); // @addr $7C258C
    procedure SaveToBinStream(Stream: TStream); // @addr $7C2708
    procedure DoChessFormation; // @addr $7C2328
    procedure DoLineFormation; // @addr $7C2390
    procedure DoNoneFormation; // @addr $7C2430
    procedure DoWedgeFormation; // @addr $7C2438
    procedure DeleteGameObject(Obj: TXGameObject); // @addr $7C1608
    procedure BuildDefragHoleHorizontal; // @addr $7C2844
    procedure BuildDefragBalanceHorizontal; // @addr $7C29AC
    procedure BuildDefragHoleVertical; // @addr $7C2C54
    procedure BuildDefragBalanceVertical; // @addr $7C2B00
    procedure BuildTrim; // @addr $7C3004
    function GetGameObject(Row, Column: Integer): TXGameObject; // @addr $7C126C
    function GetNearestGameObject(Row, Column: Integer; RowNearest, ColumnNearest: Boolean): TXGameObject; // @addr $7C1290
    procedure Rebuild; overload; // @addr $7C0540
    procedure RebuildExt(X, Y, Dirx, Diry: Single); // @addr $7C0FF8
    procedure Initialize(Rows, Cols: Integer); // @addr $7C1578
    function IsDefragmentationNeeded: Boolean; // @addr $7C16DC
    function IsDefragmentationNeededH: Boolean; // @addr $7C17B4
    procedure Defragmentation; // @addr $7C1998
    procedure DefragmentationH; // @addr $7C1BD8
    procedure WidthReflect; // @addr $7C1EDC
    procedure HeightReflect; // @addr $7C1F90
    procedure SetGridColsChanged(Value: Integer); // @addr $7C2544
    function GetGridChanged: Boolean; // @addr $7C256C
    function GetMaxHoleHorizontal: Integer; // @addr $7C2DBC
    function GetMaxHoleVertical: Integer; // @addr $7C2EBC
    function GetMaxUnbalanceHorizontal: Integer; // @addr $7C2FBC
    function GetMaxUnbalanceVertical: Integer; // @addr $7C2FE0
    procedure AsCollisionMask(Mask: TXCollisionMask); // @unbound
    function GetCenterPoint: TPoint; // @unbound
  end;

function SmallPoint(X, Y: SmallInt): TSmallPoint; // @addr $7C0438

implementation

uses debug, XGroup, XPlayer, XProject;

var
  UnassignedGridPosition: TSmallPoint = (X: -1; Y: -1); // @addr $8FA5CC
  FinalizedGridPosition: TSmallPoint = (X: -2; Y: -2); // @addr $8FA5D0

{ @routine $7C0438 SmallPoint }
function SmallPoint(X, Y: SmallInt): TSmallPoint;
begin
  Result.X := X;
  Result.Y := Y;
end;
{ @end $7C0438 }

{ @routine $7C0448 TXGameObjectsGrid_Create }
constructor TXGameObjectsGrid.Create;
begin
  ScratchObjects := TPersistentObjectList.Create;
  ScratchObjects.ReleaseStorageOnClear := False;
  Clear;
  SortByPriority := True;
  MinimumColumns := 1;
  MaximumColumns := 100;
  Formation := gfLine;
  RequestedFormation := Formation;
  Width := Columns;
  FNeedsDefragmentation := True;
  FStaticGrid := False;
end;
{ @end $7C0448 }

{ @routine $7C04BC TXGameObjectsGrid_Destroy }
destructor TXGameObjectsGrid.Destroy;
begin
  Clear;
  ScratchObjects.Free;
  inherited Destroy;
end;
{ @end $7C04BC }

{ @routine $7C04F0 TXGameObjectsGrid_Clear }
procedure TXGameObjectsGrid.Clear;
begin
  ScratchObjects.Clear;
  MaxHoleVertical := -1;
  MaxHoleHorizontal := -1;
  MaxUnbalanceVertical := -1;
  MaxUnbalanceHorizontal := -1;
  Cells := nil;
  Columns := 0;
  Height := 0;
  Count := 0;
  Changed := True;
  ForceRebuild := False;
end;
{ @end $7C04F0 }

{ @routine $7C0540 TXGameObjectsGrid_Rebuild }
procedure TXGameObjectsGrid.Rebuild;
begin
  if ForceRebuild or GetGridChanged or (LayoutChanges <> []) then Rebuild(RequestedFormation, Width);
end;
{ @end $7C0540 }

{ @routine $7C0850 TXGameObjectsGrid_RebuildFormation }
procedure TXGameObjectsGrid.Rebuild(NewFormation: TXGridFormat; NewWidth: Integer); // @identity RebuildFormation
var
  Row, Index, Column, CompactColumn, CompactRow, PreviousLastColumn,
    PreviousLastRow, Priority, OtherIndex: Integer;
  PreviousCells: TXGridGameObjectMap;
  CellPosition: TSmallPoint;
  FrontRow, BackRow: Integer;
  GameObject: TXGameObject;
  CurrentProject: TXProject;

  // @nested $7C0574 ProcessRow
  procedure ProcessRow(var Row: Integer; GameObject: TXGameObject; FromCenter: Boolean); // @addr $7C0574 @ida "void __usercall $name(int *Row@<eax>, void *GameObject@<edx>, bool FromCenter@<cl>, void *Frame@<^0>);"
  var
    Priority: Integer;
    OldCell: TSmallPoint;
    Column: Integer;
    Occupant: TXGameObject;
  begin
    {$IFNDEF UTILITY}debug.Assert(True, ''){$ENDIF};
    if GameObject.Tag = Integer(FinalizedGridPosition) then Exit;
    Priority := GameObject.GetPriority;
    GameObject.Tag := Integer(FinalizedGridPosition);
    OldCell := FindGameObjectNotIndexed(GameObject);
    while True do
    begin
      if (Row < 0) or (Row >= Height) then Exit;
      if (Row = 0) or FromCenter then
      begin
        for Column := Columns div 2 downto 0 do
        begin
          Occupant := Cells[Row, Column];
          if Occupant = GameObject then Exit;
          if Occupant <> nil then
          begin
            if Occupant.GetPriority < Priority then
            begin
              Cells[OldCell.Y, OldCell.X] := Occupant;
              Occupant.Tag := Integer(UnassignedGridPosition);
              Cells[Row, Column] := GameObject;
              Exit;
            end;
            if Occupant.GetPriority = Priority then Occupant.Tag := Integer(FinalizedGridPosition);
          end;

          Occupant := Cells[Row, Columns - 1 - Column];
          if Occupant = GameObject then Exit;
          if Occupant <> nil then
          begin
            if Occupant.GetPriority < Priority then
            begin
              Cells[OldCell.Y, OldCell.X] := Occupant;
              Occupant.Tag := Integer(UnassignedGridPosition);
              Cells[Row, Columns - 1 - Column] := GameObject;
              Exit;
            end;
            if Occupant.GetPriority = Priority then Occupant.Tag := Integer(FinalizedGridPosition);
          end;
        end;
      end
      else
      begin
        for Column := 0 to Columns div 2 do
        begin
          Occupant := Cells[Row, Column];
          if Occupant = GameObject then Exit;
          if Occupant <> nil then
          begin
            if Occupant.GetPriority < Priority then
            begin
              Cells[OldCell.Y, OldCell.X] := Occupant;
              Occupant.Tag := Integer(UnassignedGridPosition);
              Cells[Row, Column] := GameObject;
              Exit;
            end;
            if Occupant.GetPriority = Priority then Occupant.Tag := Integer(FinalizedGridPosition);
          end;

          Occupant := Cells[Row, Columns - 1 - Column];
          if Occupant = GameObject then Exit;
          if Occupant <> nil then
          begin
            if Occupant.GetPriority < Priority then
            begin
              Cells[OldCell.Y, OldCell.X] := Occupant;
              Occupant.Tag := Integer(UnassignedGridPosition);
              Cells[Row, Columns - 1 - Column] := GameObject;
              Exit;
            end;
            if Occupant.GetPriority = Priority then Occupant.Tag := Integer(FinalizedGridPosition);
          end;
        end;
      end;
      Row := Row + 1;
    end;
  end;

begin
  CurrentProject := TXProject(TXPlayer(TXGroup(OwnerGroup).GetPlayer).FOwner.Project);
  if not CurrentProject.FRecordManager.ActionRecordGroupGrid(TXGroup(OwnerGroup)) then Exit;
  if LayoutChanges <> [] then
  begin
    if gdmBalanceVertical in LayoutChanges then BuildDefragBalanceVertical
    else if gdmHoleVertical in LayoutChanges then BuildDefragHoleVertical;
    if gdmBalanceHorizontal in LayoutChanges then BuildDefragBalanceHorizontal
    else if gdmHoleHorizontal in LayoutChanges then BuildDefragHoleHorizontal;
    LayoutChanges := [];
    ForceRebuild := True;
    BuildTrim;
    Exit;
  end;
  ForceRebuild := False;
  PreviousCells := Cells;
  PreviousLastColumn := Columns - 1;
  PreviousLastRow := Height - 1;
  Cells := nil;
  Formation := NewFormation;
  if NewWidth > TXGroup(OwnerGroup).GetCountGameObjects then
    NewWidth := TXGroup(OwnerGroup).GetCountGameObjects;
  Columns := NewWidth;
  Height := CalcRows(NewWidth);
  SetLength(Cells, Height, Columns);
  Width := Columns;
  RequestedFormation := Formation;
  MinX := 0;
  MinY := 0;
  MaxY := Height - 1;
  MaxX := Columns - 1;
  MaxHoleVertical := -1;
  MaxHoleHorizontal := -1;
  MaxUnbalanceVertical := -1;
  MaxUnbalanceHorizontal := -1;

  if Columns <= 0 then Exit;
  case Formation of
    gfNone: DoNoneFormation;
    gfLine: DoLineFormation;
    gfChess: DoChessFormation;
    gfWedge: DoWedgeFormation;
    gfStatic: ;
  else
    {$IFNDEF UTILITY}debug.Assert(False, ''){$ENDIF};
  end;

  ScratchObjects.Clear;
  for Index := 0 to TXGroup(OwnerGroup).GetCountGameObjects - 1 do
  begin
    GameObject := TXGameObject(TXGroup(OwnerGroup).GetGameObject(Index));
    GameObject.Tag := Integer(UnassignedGridPosition);
    if GameObject.GetPriority > 0 then ScratchObjects.Push(GameObject);
  end;

  CompactRow := 0;
  for Row := 0 to PreviousLastRow do
  begin
    CompactColumn := 0;
    for Column := 0 to PreviousLastColumn do
      if PreviousCells[Row, Column] <> nil then
      begin
        PreviousCells[Row, Column].Tag := Integer(SmallPoint(CompactColumn, CompactRow));
        CompactColumn := CompactColumn + 1;
      end;
    if CompactColumn > 0 then CompactRow := CompactRow + 1;
  end;

  {$IFNDEF UTILITY}debug.Assert(True, ''){$ENDIF};
  CompactRow := 0;
  for Row := 0 to Height - 1 do
  begin
    CompactColumn := 0;
    for Column := 0 to Columns - 1 do
    begin
      GameObject := Cells[Row, Column];
      if (GameObject = nil) or (GameObject.Tag = Integer(FinalizedGridPosition)) then Continue;
      CellPosition := SmallPoint(CompactColumn, CompactRow);
      if GameObject.Tag <> Integer(CellPosition) then
        for Index := 0 to TXGroup(OwnerGroup).GetCountGameObjects - 1 do
          if (TXGameObject(TXGroup(OwnerGroup).GetGameObject(Index)).Tag <>
              Integer(FinalizedGridPosition)) and
            (TXGameObject(TXGroup(OwnerGroup).GetGameObject(Index)).Tag =
              Integer(CellPosition)) then
          begin
            GameObject := TXGameObject(TXGroup(OwnerGroup).GetGameObject(Index));
            Break;
          end;
      if GameObject <> Cells[Row, Column] then
      begin
        CellPosition := FindGameObjectNotIndexed(GameObject);
        Cells[CellPosition.Y, CellPosition.X] := Cells[Row, Column];
        Cells[Row, Column] := GameObject;
      end;
      GameObject.Tag := Integer(FinalizedGridPosition);
      CompactColumn := CompactColumn + 1;
    end;
    if CompactColumn > 0 then CompactRow := CompactRow + 1;
  end;

  if SortByPriority then
  begin
    for Index := 0 to ScratchObjects.Count - 2 do
    begin
      Priority := TXGameObject(ScratchObjects.List^[Index]).GetPriority;
      for OtherIndex := Index + 1 to ScratchObjects.Count - 1 do
        if Priority < TXGameObject(ScratchObjects.List^[OtherIndex]).GetPriority then
        begin
          Priority := TXGameObject(ScratchObjects.List^[OtherIndex]).GetPriority;
          ScratchObjects.Exchange(Index, OtherIndex);
        end;
    end;
    FrontRow := 0;
    BackRow := Height div 2;
    for Index := 0 to ScratchObjects.Count - 1 do
      TXGameObject(ScratchObjects.List^[Index]).Tag := Integer(UnassignedGridPosition);
    for Index := 0 to ScratchObjects.Count - 1 do
    begin
      GameObject := TXGameObject(ScratchObjects.List^[Index]);
      if GameObject.GetPriority >= 500 then ProcessRow(BackRow, GameObject, True)
      else ProcessRow(FrontRow, GameObject, False);
    end;
  end;

  PreviousCells := nil;
  for Row := 0 to Height - 1 do
    for Column := 0 to Columns - 1 do
    begin
      GameObject := Cells[Row, Column];
      if GameObject <> nil then GameObject.Tag := Integer(SmallPoint(Column, Row));
    end;
  Changed := False;
  if Assigned(OnChanged) then OnChanged(Self);
  ScratchObjects.Clear;
end;
{ @end $7C0850 }

{ @routine $7C0FF8 TXGameObjectsGrid_RebuildExt }
procedure TXGameObjectsGrid.RebuildExt(X, Y, Dirx, Diry: Single);
var
  Direction: TAffineVector;
  OuterIndex, ObjectCount: Integer;
  SortNeeded: Boolean;
  InnerIndex, ObjectIndex, Slots: Integer;
  Origin, Side: TAffineVector;

  // @nested $7C0E8C SortByDir
  procedure SortByDir(First, Last: Integer; Axis: TAffineVector); // @addr $7C0E8C @ida "void __usercall $name(int First@<eax>, int Last@<edx>, float *Axis@<ecx>, void *Frame@<^0>);"
  var
    Index: Integer;
    Mid, Hi, Lo: Integer;
    GameObject: TXGameObject;
    Offset: TAffineVector;
    Depth: Single;
  begin
    if First < 0 then First := 0;
    if Last >= ScratchObjects.Count then Last := ScratchObjects.Count - 1;
    for Index := First to Last do
    begin
      GameObject := TXGameObject(ScratchObjects.Get(Index));
      Offset := VectorSubtract(AffineVectorMake(GameObject.GetAbsolutePosition), Origin);
      Offset[1] := 0;
      GameObject.FTagFloat := VectorDotProduct(Offset, Axis);
    end;

    for Index := First + 1 to Last do
    begin
      Lo := First;
      Hi := Index - 1;
      Depth := TXGameObject(ScratchObjects.Get(Index)).FTagFloat;
      while Hi > Lo do
      begin
        Mid := Lo + (Hi - Lo) div 2;
        if Depth < TXGameObject(ScratchObjects.Get(Mid)).FTagFloat then Hi := Mid - 1
        else Lo := Mid + 1;
      end;
      if Depth < TXGameObject(ScratchObjects.Get(Lo)).FTagFloat then
        ScratchObjects.Move(Index, Lo)
      else ScratchObjects.Move(Index, Lo + 1);
    end;
  end;

begin
  Direction := AffineVectorMake(Dirx, 0, Diry);
  SortNeeded := VectorLength(Direction) > 0.000001;
  ObjectCount := TXGroup(OwnerGroup).GetCountGameObjects;
  Count := ObjectCount;
  Columns := Width;
  Height := CalcRows(Columns);
  if Columns * Height < ObjectCount then
  begin
    Columns := OSWGeometry.Ceil(ObjectCount / Height);
    Height := CalcRows(Columns);
  end
  else if Columns > ObjectCount then
  begin
    Columns := TXGroup(OwnerGroup).GetCountGameObjects;
    Height := 1;
  end;
  SetLength(Cells, Height, Columns);
  Width := Columns;
  NormalizeVector(Direction);
  Side := VectorRotateAroundY(Direction, -Pi / 2);
  Origin := AffineVectorMake(X, 0, Y);

  ScratchObjects.Clear;
  for OuterIndex := 0 to ObjectCount - 1 do
    ScratchObjects.Push(Pointer(TXGroup(OwnerGroup).GetGameObject(OuterIndex)));
  if SortNeeded then SortByDir(0, ObjectCount - 1, Side);
  for OuterIndex := 0 to Height - 1 do
    for InnerIndex := 0 to Columns - 1 do
      Cells[OuterIndex, InnerIndex] := nil;

  ObjectIndex := 0;
  NegateVector(Direction);
  for OuterIndex := 0 to Columns - 1 do
  begin
    if OuterIndex > 0 then Slots := Height
    else Slots := ObjectCount - Height * (Columns - 1);
    if SortNeeded then SortByDir(ObjectIndex, ObjectIndex + Slots - 1, Direction);
    for InnerIndex := Height - Slots to Height - 1 do
    begin
      if ObjectIndex < ObjectCount then
        Cells[InnerIndex, OuterIndex] := TXGameObject(ScratchObjects.Get(ObjectIndex));
      ObjectIndex := ObjectIndex + 1;
    end;
    if ObjectIndex >= ObjectCount then Break;
  end;
end;
{ @end $7C0FF8 }

{ @routine $7C126C TXGameObjectsGrid_GetGameObject }
function TXGameObjectsGrid.GetGameObject(Row, Column: Integer): TXGameObject;
begin
  Result := nil;
  if (Row < Height) and (Row >= 0) and (Column < Columns) and (Column >= 0) then
    Result := Cells[Row, Column];
end;
{ @end $7C126C }

{ @routine $7C1290 TXGameObjectsGrid_GetNearestGameObject }
function TXGameObjectsGrid.GetNearestGameObject(Row, Column: Integer;
  RowNearest, ColumnNearest: Boolean): TXGameObject;
var
  LowIndex, HighIndex, I: Integer;
  RowObject, ColumnObject: TXGameObject;
  RowPosition, ColumnPosition: TSmallPoint;
begin
  Result := nil;
  if Row >= Height then
  begin
    if not RowNearest then Exit;
    Row := Height - 1;
  end;
  if Column >= Columns then
  begin
    if not ColumnNearest then Exit;
    Column := Columns - 1;
  end;
  if Row < 0 then
  begin
    if not RowNearest then Exit;
    Row := 0;
  end;
  if Column < 0 then
  begin
    if not ColumnNearest then Exit;
    Column := 0;
  end;
  Result := Cells[Row][Column];
  if Result = nil then
  begin
    if RowNearest then
    begin
      LowIndex := Row;
      HighIndex := Row;
      for I := Row downto 0 do
        if Cells[I][Column] <> nil then
        begin
          LowIndex := I;
          Break;
        end;
      for I := Row to Height do
        if Cells[I][Column] <> nil then
        begin
          HighIndex := I;
          Break;
        end;
      if (Cells[LowIndex][Column] <> nil) and (Cells[HighIndex][Column] = nil) then
        RowObject := Cells[LowIndex][Column]
      else if (Cells[LowIndex][Column] = nil) and (Cells[HighIndex][Column] <> nil) then
        RowObject := Cells[HighIndex][Column]
      else if (Cells[LowIndex][Column] <> nil) and (Cells[HighIndex][Column] <> nil) then
      begin
        if Row - LowIndex > HighIndex - Row then RowObject := Cells[HighIndex][Column]
        else RowObject := Cells[LowIndex][Column];
      end;
    end;
    if ColumnNearest then
    begin
      LowIndex := Column;
      HighIndex := Column;
      for I := Column downto 0 do
        if Cells[Row][I] <> nil then
        begin
          LowIndex := I;
          Break;
        end;
      for I := Column to Columns do
        if Cells[Row][I] <> nil then
        begin
          HighIndex := I;
          Break;
        end;
      if (Cells[Row][LowIndex] <> nil) and (Cells[Row][HighIndex] = nil) then
        ColumnObject := Cells[Row][LowIndex]
      else if (Cells[Row][LowIndex] = nil) and (Cells[Row][HighIndex] <> nil) then
        ColumnObject := Cells[Row][HighIndex]
      else if (Cells[Row][LowIndex] <> nil) and (Cells[Row][HighIndex] <> nil) then
      begin
        if Column - LowIndex > HighIndex - Column then ColumnObject := Cells[Row][HighIndex]
        else ColumnObject := Cells[Row][LowIndex];
      end;
    end;
    if (ColumnObject <> nil) or (RowObject <> nil) then
      if (ColumnObject <> nil) and (RowObject <> nil) then
      begin
        ColumnPosition := FindGameObject(ColumnObject);
        RowPosition := FindGameObject(RowObject);
        if Abs(ColumnPosition.Y - Column) > Abs(RowPosition.X - Row) then
          Result := RowObject
        else Result := ColumnObject;
      end
      else if ColumnObject <> nil then Result := ColumnObject
      else Result := RowObject;
  end;
end;
{ @end $7C1290 }

{ @routine $7C1578 TXGameObjectsGrid_Initialize }
procedure TXGameObjectsGrid.Initialize(Rows, Cols: Integer);
var ObjectCount: Integer;
begin
  Clear;
  ObjectCount := TXGroup(OwnerGroup).GetCountGameObjects;
  Count := ObjectCount;
  Columns := Cols;
  Height := Rows;
  if ObjectCount > Columns * Height then
  begin
    Columns := OSWGeometry.Ceil(ObjectCount / Height);
    Height := CalcRows(Columns);
  end;
  SetLength(Cells, Height, Columns);
  Width := Columns;
  Formation := RequestedFormation;
end;
{ @end $7C1578 }

{ @routine $7C1608 TXGameObjectsGrid_DeleteGameObject }
procedure TXGameObjectsGrid.DeleteGameObject(Obj: TXGameObject);
var Pos: TSmallPoint; X, Y: Integer;
begin
  Pos := TSmallPoint(Integer(Obj.Tag));
  if (Pos.X >= 0) and (Pos.X < Columns) and (Pos.Y >= 0) and (Pos.Y < Height) and (Cells[Pos.Y, Pos.X] = Obj) then
  begin
    Cells[Pos.Y, Pos.X] := nil;
    Dec(Count);
    Changed := True;
    MaxHoleVertical := -1;
    MaxHoleHorizontal := -1;
    MaxUnbalanceVertical := -1;
    MaxUnbalanceHorizontal := -1;
  end
  else
    for X := Columns - 1 downto 0 do
      for Y := Height - 1 downto 0 do
        if Obj = Cells[Y, X] then
        begin
          Cells[Y, X] := nil;
          Dec(Count);
          Changed := True;
          MaxHoleVertical := -1;
          MaxHoleHorizontal := -1;
          MaxUnbalanceVertical := -1;
          MaxUnbalanceHorizontal := -1;
          Exit;
        end;
end;
{ @end $7C1608 }

{ @routine $7C16DC TXGameObjectsGrid_IsDefragmentationNeeded }
function TXGameObjectsGrid.IsDefragmentationNeeded: Boolean;
var X, Y: Integer;
begin
  Result := False;
  if (Formation = gfNone) or (Formation = gfLine) then
  begin
    if Height > 1 then
      for X := 0 to Columns - 1 do
        if (Cells[0, X] = nil) and Assigned(Cells[1, X]) then
        begin
          Result := True;
          Exit;
        end;
  end
  else if Formation = gfChess then
  begin
    if Height > 2 then
      for X := 0 to Columns - 1 do
        if (Cells[0, X] = nil) and Assigned(Cells[2, X]) then
        begin
          Result := True;
          Exit;
        end;
  end
  else if Formation = gfWedge then
  begin
    for X := 0 to Columns - 1 do
    begin
      Y := Abs(Columns div 2 - X);
      if Y < Height then
        if (Cells[Y, X] = nil) and Assigned(Cells[Y + 1, X]) then
        begin
          Result := True;
          Exit;
        end;
    end;
  end
  else if Formation = gfStatic then
  begin
    { Custom formations keep their existing layout. }
  end;
end;
{ @end $7C16DC }

{ @routine $7C17B4 TXGameObjectsGrid_IsDefragmentationNeededH }
function TXGameObjectsGrid.IsDefragmentationNeededH: Boolean;
var X, Y, Mid, LastX, LastY: Integer;
begin
  Result := False;
  LastY := MaxY;
  LastX := MaxX;
  Mid := LastX div 2;
  if Mid >= 0 then
  begin
    if (Formation = gfNone) or (Formation = gfLine) then
    begin
        for Y := 0 to LastY do
          for X := Mid downto 1 do
            if (Cells[Y, X] = nil) and Assigned(Cells[Y, X - 1]) then
            begin
              Result := True;
              Exit;
            end;
        for Y := 0 to LastY do
          for X := Mid to LastX - 1 do
            if (Cells[Y, X] = nil) and Assigned(Cells[Y, X + 1]) then
            begin
              Result := True;
              Exit;
            end;
    end
    else if Formation = gfChess then
    begin
        for Y := 0 to LastY do
          for X := Mid downto 2 do
            if (Cells[Y, X] = nil) and Assigned(Cells[Y, X - 1]) then
            begin
              Result := True;
              Exit;
            end;
        for Y := 0 to LastY do
          for X := Mid to LastX - 2 do
            if (Cells[Y, X] = nil) and Assigned(Cells[Y, X + 1]) then
            begin
              Result := True;
              Exit;
            end;
    end
    else if Formation = gfWedge then
    begin
        for Y := 0 to LastY do
          for X := Mid downto 1 do
            if (Cells[Y, X] = nil) and Assigned(Cells[Y, X - 1]) then
            begin
              Result := True;
              Exit;
            end;
        for Y := 0 to LastY do
          for X := Mid to LastX - 1 do
            if (Cells[Y, X] = nil) and Assigned(Cells[Y, X + 1]) then
            begin
              Result := True;
              Exit;
            end;
    end
    else if Formation = gfStatic then
    begin
      { Custom formations keep their existing layout. }
    end;
  end;
end;
{ @end $7C17B4 }

{ @routine $7C1998 TXGameObjectsGrid_Defragmentation }
procedure TXGameObjectsGrid.Defragmentation;
var Parity, X, Y, EndIndex, LastY, LastX, I, Occupied: Integer;
begin
  if (Formation = gfLine) or (Formation = gfChess) then
  begin
    MaxHoleVertical := -1;
    MaxHoleHorizontal := -1;
    MaxUnbalanceVertical := -1;
    MaxUnbalanceHorizontal := -1;
    LastY := MaxY;
    LastX := MaxX;
    ScratchObjects.Clear;
    Parity := 0;
    if Formation = gfChess then
      for X := 0 to LastX do
      begin
        Occupied := 0;
        for Y := 0 to LastY do
          if Assigned(Cells[Y, X]) then Occupied := Occupied + 1;
        if Occupied = (Height + 1) div 2 then
        begin
          if X mod 2 = 0 then Parity := 0 else Parity := 1;
          Break;
        end;
      end;
    for X := 0 to LastX do
    begin
      if Formation = gfLine then
      begin
        Y := 0;
        EndIndex := LastY;
        repeat
          if Assigned(Cells[Y, X]) then Y := Y + 1
          else
          begin
            for I := Y to LastY - 1 do
            begin
              Cells[I, X] := Cells[I + 1, X];
              if Assigned(Cells[I, X]) then Cells[I, X].Tag := Integer(SmallPoint(X, I));
            end;
            Cells[EndIndex, X] := nil;
            EndIndex := EndIndex - 1;
          end;
        until Y > EndIndex;
      end
      else if Formation = gfChess then
      begin
        ScratchObjects.Clear;
        for Y := 0 to LastY do
          if Assigned(Cells[Y, X]) then
          begin
            ScratchObjects.Add(Cells[Y, X]);
            Cells[Y, X] := nil;
          end;
        if X mod 2 = 0 then I := Parity else I := 1 - Parity;
        for Y := 0 to ScratchObjects.Count - 1 do
        begin
          Cells[I + 2 * Y, X] := TXGameObject(ScratchObjects[Y]);
          Cells[I + 2 * Y, X].Tag := Integer(SmallPoint(X, I + 2 * Y));
        end;
      end;
    end;
  end;
end;
{ @end $7C1998 }

{ @routine $7C1BD8 TXGameObjectsGrid_DefragmentationH }
procedure TXGameObjectsGrid.DefragmentationH;
var EndIndex, RightEnd, LastX, LastY, X, Y, I: Integer;
begin
  if (Formation = gfLine) or (Formation = gfChess) then
  begin
    MaxHoleVertical := -1;
    MaxHoleHorizontal := -1;
    MaxUnbalanceVertical := -1;
    MaxUnbalanceHorizontal := -1;
    ScratchObjects.Clear;
    LastY := MaxY;
    LastX := MaxX;
    if LastX < 0 then Exit;
    for Y := 0 to LastY do
    begin
      if Formation = gfLine then
      begin
        X := LastX div 2;
        EndIndex := 0;
        repeat
          if Assigned(Cells[Y, X]) then X := X - 1
          else
          begin
            for I := X downto 1 do
            begin
              Cells[Y, I] := Cells[Y, I - 1];
              if Assigned(Cells[Y, I]) then Cells[Y, I].Tag := Integer(SmallPoint(I, Y));
            end;
            Cells[Y, EndIndex] := nil;
            EndIndex := EndIndex + 1;
          end;
        until X < EndIndex;
        X := LastX div 2;
        RightEnd := LastX;
        repeat
          if Assigned(Cells[Y, X]) then X := X + 1
          else
          begin
            for I := X to LastX - 1 do
            begin
              Cells[Y, I] := Cells[Y, I + 1];
              if Assigned(Cells[Y, I]) then Cells[Y, I].Tag := Integer(SmallPoint(I, Y));
            end;
            Cells[Y, RightEnd] := nil;
            RightEnd := RightEnd - 1;
          end;
        until X > RightEnd;
      end;
      if Formation = gfChess then
      begin
        for X := LastX div 2 downto 0 do
          if Assigned(Cells[Y, X]) then
          begin
            ScratchObjects.Add(Cells[Y, X]);
            Cells[Y, X] := nil;
          end;
        I := LastX div 2;
        if (Y + I mod 2) mod 2 <> 0 then I := I - 1;
        for X := 0 to ScratchObjects.Count - 1 do
        begin
          Cells[Y, I - 2 * X] := TXGameObject(ScratchObjects[X]);
          Cells[Y, I - 2 * X].Tag := Integer(SmallPoint(I - 2 * X, Y));
        end;
        ScratchObjects.Clear;
        for X := LastX div 2 to LastX do
          if Assigned(Cells[Y, X]) then
          begin
            ScratchObjects.Add(Cells[Y, X]);
            Cells[Y, X] := nil;
          end;
        I := LastX div 2;
        if (Y + I mod 2) mod 2 <> 0 then I := I + 1;
        for X := 0 to ScratchObjects.Count - 1 do
        begin
          Cells[Y, I + 2 * X] := TXGameObject(ScratchObjects[X]);
          Cells[Y, I + 2 * X].Tag := Integer(SmallPoint(I + 2 * X, Y));
        end;
        ScratchObjects.Clear;
      end;
    end;
  end;
end;
{ @end $7C1BD8 }

{ @routine $7C1EDC TXGameObjectsGrid_WidthReflect }
procedure TXGameObjectsGrid.WidthReflect;
var X, Y, Last: Integer; Obj: TXGameObject;
begin
  Last := Columns - 1;
  for X := Last div 2 downto 0 do
    for Y := Height - 1 downto 0 do
    begin
      Obj := Cells[Y, X];
      Cells[Y, X] := Cells[Y, Last - X];
      Cells[Y, Last - X] := Obj;
      if Assigned(Cells[Y, X]) then Cells[Y, X].Tag := Integer(SmallPoint(X, Y));
      if Assigned(Cells[Y, Last - X]) then Cells[Y, Last - X].Tag := Integer(SmallPoint(Last - X, Y));
    end;
end;
{ @end $7C1EDC }

{ @routine $7C1F90 TXGameObjectsGrid_HeightReflect }
procedure TXGameObjectsGrid.HeightReflect;
var X, Y, Last: Integer; Obj: TXGameObject;
begin
  Last := Height - 1;
  for X := Columns - 1 downto 0 do
    for Y := Last div 2 downto 0 do
    begin
      Obj := Cells[Y, X];
      Cells[Y, X] := Cells[Last - Y, X];
      Cells[Last - Y, X] := Obj;
      if Assigned(Cells[Y, X]) then Cells[Y, X].Tag := Integer(SmallPoint(X, Y));
      if Assigned(Cells[Last - Y, X]) then Cells[Last - Y, X].Tag := Integer(SmallPoint(X, Last - Y));
    end;
  if Formation <> gfWedge then Defragmentation;
end;
{ @end $7C1F90 }

procedure TXGameObjectsGrid.AsCollisionMask(Mask: TXCollisionMask);
var
  Row, Column, LastRow, LastColumn: Integer;
begin
  if Assigned(Mask) then
  begin
    LastColumn := MaxX;
    LastRow := MaxY;
    Mask.SetSize(Height, Columns);
    Mask.Clear;
    for Row := 0 to LastRow do
      for Column := 0 to LastColumn do
        if Assigned(Cells[Row, Column]) then Mask.SetItem(Row, Column, True);
  end;
end;

{ @routine $7C2050 TXGameObjectsGrid_IsGameObjectInRow }
function TXGameObjectsGrid.IsGameObjectInRow(Obj: TXGameObject; Index: Integer): Boolean;
var I: Integer; Pos: TSmallPoint;
begin
  Result := False;
  Pos := TSmallPoint(Integer(Obj.Tag));
  if (Pos.X >= 0) and (Pos.X < Columns) and (Pos.Y >= 0) and (Pos.Y < Height) and (Cells[Pos.Y, Pos.X] = Obj) then
  begin
    Result := Index = Pos.Y;
    Exit;
  end;
  if (Index < 0) or (Index >= Height) then Exit;
  for I := Columns - 1 downto 0 do
    if Obj = Cells[Index, I] then
    begin
      Cells[Index, I].Tag := Integer(SmallPoint(I, Index));
      Result := True;
      Exit;
    end;
end;
{ @end $7C2050 }

{ @routine $7C20F0 TXGameObjectsGrid_IsGameObjectInCol }
function TXGameObjectsGrid.IsGameObjectInCol(Obj: TXGameObject; Index: Integer): Boolean;
var I: Integer; Pos: TSmallPoint;
begin
  Result := False;
  Pos := TSmallPoint(Integer(Obj.Tag));
  if (Pos.X >= 0) and (Pos.X < Columns) and (Pos.Y >= 0) and (Pos.Y < Height) and (Cells[Pos.Y, Pos.X] = Obj) then
  begin
    Result := Index = Pos.X;
    Exit;
  end;
  if (Index < 0) or (Index >= Columns) then Exit;
  for I := Height - 1 downto 0 do
    if Obj = Cells[I, Index] then
    begin
      Cells[I, Index].Tag := Integer(SmallPoint(Index, I));
      Result := True;
      Exit;
    end;
end;
{ @end $7C20F0 }

{ @routine $7C2190 TXGameObjectsGrid_FindGameObject }
function TXGameObjectsGrid.FindGameObject(Obj: TXGameObject): TSmallPoint;
begin
  Result := TSmallPoint(Integer(Obj.Tag));
  if (Result.X >= 0) and (Result.X < Columns) and (Result.Y >= 0) and (Result.Y < Height) and
     (Cells[Result.Y, Result.X] = Obj) then Exit;
  Result := FindGameObjectNotIndexed(Obj);
  Obj.Tag := Integer(Result);
end;
{ @end $7C2190 }

{ @routine $7C21E8 TXGameObjectsGrid_FindGameObjectNotIndexed }
function TXGameObjectsGrid.FindGameObjectNotIndexed(Obj: TXGameObject): TSmallPoint;
var X, Y: Integer;
begin
  for Y := Height - 1 downto 0 do
    for X := Columns - 1 downto 0 do
      if Obj = Cells[Y, X] then
      begin
        Result := SmallPoint(X, Y);
        Exit;
      end;
  Result := SmallPoint(-1, -1);
end;
{ @end $7C21E8 }

function TXGameObjectsGrid.GetCenterPoint: TPoint;
begin
  Result.X := MinX + (MaxX - MinX) div 2;
  Result.Y := MinY + (MaxY - MinY) div 2;
end;

{ @routine $7C2238 TXGameObjectsGrid_CalcRows }
function TXGameObjectsGrid.CalcRows(ColumnCount: Integer): Integer;
var
  Wedge: Integer;
begin
  Result := 1;
  if ColumnCount <> 0 then
    case Formation of
      gfNone, gfLine:
        begin
          Result := TXGroup(OwnerGroup).GetCountGameObjects div ColumnCount;
          if TXGroup(OwnerGroup).GetCountGameObjects mod ColumnCount > 0 then Result := Result + 1;
        end;
      gfWedge:
        begin
          if ColumnCount mod 2 = 0 then
          begin
            Result := (ColumnCount + 2) div 2;
            Wedge := Result * Result - 1;
          end
          else
          begin
            Result := (ColumnCount + 1) div 2;
            Wedge := Result * Result;
          end;
          Wedge := TXGroup(OwnerGroup).GetCountGameObjects - Wedge;
          Result := Result + Wedge div ColumnCount;
          if Wedge mod ColumnCount > 0 then Result := Result + 1;
        end;
      gfChess:
        begin
          Result := (TXGroup(OwnerGroup).GetCountGameObjects * 2) div ColumnCount;
          if (TXGroup(OwnerGroup).GetCountGameObjects * 2) mod ColumnCount > 0 then Result := Result + 1;
        end;
      gfStatic: Result := Height;
    else
      {$IFNDEF UTILITY}debug.Assert(False, ''){$ENDIF};
    end;
end;
{ @end $7C2238 }

{ @routine $7C2328 TXGameObjectsGrid_DoChessFormation }
procedure TXGameObjectsGrid.DoChessFormation;
var X, Y: Integer; EvenRow: Boolean;
begin
  Count := 0;
  EvenRow := True;
  for Y := 0 to Height - 1 do
  begin
    if EvenRow then X := 0 else X := 1;
    while X < Columns do
    begin
      Cells[Y, X] := TXGameObject(TXGroup(OwnerGroup).GetGameObject(Count));
      X := X + 2;
      Inc(Count);
      if Count = TXGroup(OwnerGroup).GetCountGameObjects then Exit;
    end;
    EvenRow := not EvenRow;
  end;
end;
{ @end $7C2328 }

{ @routine $7C2390 TXGameObjectsGrid_DoLineFormation }
procedure TXGameObjectsGrid.DoLineFormation;
var Y, X, Last, Offset: Integer; FillLeft: Boolean;
begin
  Count := 0;
  Last := Columns - 1;
  for Y := 0 to Height - 1 do
  begin
    FillLeft := False;
    Offset := 0;
    for X := Columns - 1 downto 0 do
    begin
      if FillLeft then
      begin
        Cells[Y, Offset] := TXGameObject(TXGroup(OwnerGroup).GetGameObject(Count));
        FillLeft := False;
        Offset := Offset + 1;
      end
      else
      begin
        Cells[Y, Last - Offset] := TXGameObject(TXGroup(OwnerGroup).GetGameObject(Count));
        FillLeft := True;
      end;
      Count := Count + 1;
      if Count = TXGroup(OwnerGroup).GetCountGameObjects then Exit;
    end;
  end;
end;
{ @end $7C2390 }

{ @routine $7C2430 TXGameObjectsGrid_DoNoneFormation }
procedure TXGameObjectsGrid.DoNoneFormation;
begin
  DoLineFormation;
end;
{ @end $7C2430 }

{ @routine $7C2438 TXGameObjectsGrid_DoWedgeFormation }
procedure TXGameObjectsGrid.DoWedgeFormation;
var Mid, Spread, First, Last, X, Y: Integer;
begin
  Count := 0;
  Spread := 0;
  Mid := Columns div 2;
  for Y := 0 to Height - 2 do
  begin
    First := Mid - Spread;
    if First < 0 then First := 0;
    Last := Mid + Spread;
    if Last >= Columns then Last := Columns - 1;
    for X := First to Last do
    begin
      Cells[Y, X] := TXGameObject(TXGroup(OwnerGroup).GetGameObject(Count));
      Count := Count + 1;
      if Count = TXGroup(OwnerGroup).GetCountGameObjects then Exit;
    end;
    Spread := Spread + 1;
  end;
  for X := 0 to Columns div 2 do
  begin
    Cells[Height - 1, X] := TXGameObject(TXGroup(OwnerGroup).GetGameObject(Count));
    Count := Count + 1;
    if Count = TXGroup(OwnerGroup).GetCountGameObjects then Exit;
    Cells[Height - 1, Columns - 1 - X] := TXGameObject(TXGroup(OwnerGroup).GetGameObject(Count));
    Count := Count + 1;
    if Count = TXGroup(OwnerGroup).GetCountGameObjects then Exit;
  end;
end;
{ @end $7C2438 }

{ @routine $7C2544 TXGameObjectsGrid_SetGridColsChanged }
procedure TXGameObjectsGrid.SetGridColsChanged(Value: Integer);
begin
  if Value < 1 then Value := 1;
  if Value <> Width then
  begin
    Changed := True;
    Width := Value;
  end;
end;
{ @end $7C2544 }

{ @routine $7C255C TXGameObjectsGrid_SetGridFormatChanged }
procedure TXGameObjectsGrid.SetGridFormatChanged(Value: TXGridFormat);
begin
  if Value <> RequestedFormation then
  begin
    Changed := True;
    RequestedFormation := Value;
  end;
end;
{ @end $7C255C }

{ @routine $7C256C TXGameObjectsGrid_GetGridChanged }
function TXGameObjectsGrid.GetGridChanged: Boolean;
begin
  Result := Changed or (TXGroup(OwnerGroup).GetCountGameObjects <> Count);
end;
{ @end $7C256C }

{ @routine $7C258C TXGameObjectsGrid_LoadFromBinStream }
procedure TXGameObjectsGrid.LoadFromBinStream(Stream: TStream);
var Y, X, Index: Integer;
begin
  Clear;
  Stream.Read(Columns, SizeOf(Columns));
  Stream.Read(Height, SizeOf(Height));
  Stream.Read(Formation, SizeOf(Formation));
  Stream.Read(Changed, SizeOf(Changed));
  Stream.Read(Count, SizeOf(Count));
  Stream.Read(Width, SizeOf(Width));
  Stream.Read(RequestedFormation, SizeOf(RequestedFormation));
  Stream.Read(MinimumColumns, SizeOf(MinimumColumns));
  Stream.Read(MaximumColumns, SizeOf(MaximumColumns));
  Stream.Read(FNeedsDefragmentation, SizeOf(FNeedsDefragmentation));
  Stream.Read(SortByPriority, SizeOf(SortByPriority));
  SetLength(Cells, Height, Columns);
  MinX := 0;
  MaxX := Columns - 1;
  MinY := 0;
  MaxY := Height - 1;
  MaxHoleVertical := -1;
  MaxHoleHorizontal := -1;
  MaxUnbalanceVertical := -1;
  MaxUnbalanceHorizontal := -1;
  for Y := 0 to Height - 1 do
    for X := 0 to Columns - 1 do
    begin
      Stream.Read(Index, SizeOf(Index));
      if Index <> -1 then Cells[Y, X] := TXGameObject(TXGroup(OwnerGroup).GetGameObject(Index));
    end;
end;
{ @end $7C258C }

{ @routine $7C2708 TXGameObjectsGrid_SaveToBinStream }
procedure TXGameObjectsGrid.SaveToBinStream(Stream: TStream);
var Y, X, Index: Integer;
begin
  Stream.Write(Columns, SizeOf(Columns));
  Stream.Write(Height, SizeOf(Height));
  Stream.Write(Formation, SizeOf(Formation));
  Stream.Write(Changed, SizeOf(Changed));
  Stream.Write(Count, SizeOf(Count));
  Stream.Write(Width, SizeOf(Width));
  Stream.Write(RequestedFormation, SizeOf(RequestedFormation));
  Stream.Write(MinimumColumns, SizeOf(MinimumColumns));
  Stream.Write(MaximumColumns, SizeOf(MaximumColumns));
  Stream.Write(FNeedsDefragmentation, SizeOf(FNeedsDefragmentation));
  Stream.Write(SortByPriority, SizeOf(SortByPriority));
  for Y := 0 to Height - 1 do
    for X := 0 to Columns - 1 do
    begin
      if Cells[Y, X] = nil then Index := -1
      else Index := TXGroup(OwnerGroup).GetGameObjectIndex(Cells[Y, X]);
      Stream.Write(Index, SizeOf(Index));
    end;
end;
{ @end $7C2708 }

{ @routine $7C2834 TXGameObjectsGrid_SetUsePriorities }
procedure TXGameObjectsGrid.SetUsePriorities(Value: Boolean);
begin
  if Value <> SortByPriority then
  begin
    SortByPriority := Value;
    Changed := True;
  end;
end;
{ @end $7C2834 }

{ @routine $7C2844 TXGameObjectsGrid_BuildDefragHoleHorizontal }
procedure TXGameObjectsGrid.BuildDefragHoleHorizontal;
var I, J, K, Mid: Integer;
begin
  Mid := Columns div 2;
  MinX := Mid;
  MaxX := Mid;
  for I := Height - 1 downto 0 do
  begin
    J := Mid;
    repeat
      if Cells[I, J] = nil then
      begin
        for K := J - 1 downto 0 do
          if Assigned(Cells[I, K]) then
          begin
            if K < MinX then MinX := K;
            Cells[I, J] := Cells[I, K];
            Cells[I, J].Tag := Integer(SmallPoint(J, I));
            Cells[I, K] := nil;
            Break;
          end;
      end
      else if J < MinX then MinX := J;
      J := J - 1;
    until J <= 0;
    if Assigned(Cells[I, 0]) then MinX := 0;
    J := Mid;
    repeat
      if Cells[I, J] = nil then
      begin
        for K := J + 1 to Columns - 1 do
          if Assigned(Cells[I, K]) then
          begin
            if K > MaxX then MaxX := K;
            Cells[I, J] := Cells[I, K];
            Cells[I, J].Tag := Integer(SmallPoint(J, I));
            Cells[I, K] := nil;
            Break;
          end;
      end
      else if J > MaxX then MaxX := J;
      J := J + 1;
    until J >= Columns;
    if Assigned(Cells[I, Columns - 1]) then MaxX := Columns - 1;
  end;
  MaxHoleVertical := -1;
  MaxHoleHorizontal := -1;
  MaxUnbalanceVertical := -1;
  MaxUnbalanceHorizontal := -1;
end;
{ @end $7C2844 }

{ @routine $7C29AC TXGameObjectsGrid_BuildDefragBalanceHorizontal }
procedure TXGameObjectsGrid.BuildDefragBalanceHorizontal;
var I, J, K, Center: Integer;
begin
  MinX := Columns;
  MaxX := 0;
  for J := Columns - 1 downto 0 do
    for I := Height - 1 downto 0 do
      if Assigned(Cells[I, J]) then
      begin
        if J < MinX then MinX := J;
        if J > MaxX then MaxX := J;
      end;
  if MinX > MaxX then
  begin
    MinX := 0;
    MaxX := 0;
    MaxHoleVertical := 0;
    MaxHoleHorizontal := 0;
    MaxUnbalanceVertical := 0;
    MaxUnbalanceHorizontal := 0;
    Exit;
  end;
  Center := (MaxX + MinX + 1) div 2;
  for I := Height - 1 downto 0 do
  begin
    ScratchObjects.Clear;
    for J := Columns - 1 downto 0 do
      if Assigned(Cells[I, J]) then
      begin
        ScratchObjects.Push(Cells[I, J]);
        Cells[I, J] := nil;
      end;
    J := (MaxX + MinX + 1 + ScratchObjects.Count) div 2 - 1;
    for K := 0 to ScratchObjects.Count - 1 do
    begin
      {$IFNDEF UTILITY}debug.Assert(J >= 0, ''){$ENDIF};
      {$IFNDEF UTILITY}debug.Assert(J < Columns, ''){$ENDIF};
      Cells[I, J] := TXGameObject(ScratchObjects[K]);
      Cells[I, J].Tag := Integer(SmallPoint(J, I));
      J := J - 1;
    end;
  end;
  MaxHoleVertical := -1;
  MaxHoleHorizontal := 0;
  MaxUnbalanceVertical := -1;
  MaxUnbalanceHorizontal := 0;
end;
{ @end $7C29AC }

{ @routine $7C2B00 TXGameObjectsGrid_BuildDefragBalanceVertical }
procedure TXGameObjectsGrid.BuildDefragBalanceVertical;
var I, J, K, Center: Integer;
begin
  MinY := Height;
  MaxY := 0;
  for I := Columns - 1 downto 0 do
    for J := Height - 1 downto 0 do
      if Assigned(Cells[J, I]) then
      begin
        if J < MinY then MinY := J;
        if J > MaxY then MaxY := J;
      end;
  if MinY > MaxY then
  begin
    MinY := 0;
    MaxY := 0;
    MaxHoleVertical := 0;
    MaxHoleHorizontal := 0;
    MaxUnbalanceVertical := 0;
    MaxUnbalanceHorizontal := 0;
    Exit;
  end;
  Center := (MaxY + MinY + 1) div 2;
  for I := Columns - 1 downto 0 do
  begin
    ScratchObjects.Clear;
    for J := Height - 1 downto 0 do
      if Assigned(Cells[J, I]) then
      begin
        ScratchObjects.Push(Cells[J, I]);
        Cells[J, I] := nil;
      end;
    J := (MaxY + MinY + 1 + ScratchObjects.Count) div 2 - 1;
    for K := 0 to ScratchObjects.Count - 1 do
    begin
      {$IFNDEF UTILITY}debug.Assert(J >= 0, ''){$ENDIF};
      {$IFNDEF UTILITY}debug.Assert(J < Height, ''){$ENDIF};
      Cells[J, I] := TXGameObject(ScratchObjects[K]);
      Cells[J, I].Tag := Integer(SmallPoint(I, J));
      J := J - 1;
    end;
  end;
  MaxHoleVertical := 0;
  MaxHoleHorizontal := -1;
  MaxUnbalanceVertical := 0;
  MaxUnbalanceHorizontal := -1;
end;
{ @end $7C2B00 }

{ @routine $7C2C54 TXGameObjectsGrid_BuildDefragHoleVertical }
procedure TXGameObjectsGrid.BuildDefragHoleVertical;
var I, J, K, Mid: Integer;
begin
  Mid := Height div 2;
  MinY := Mid;
  MaxY := Mid;
  for I := Columns - 1 downto 0 do
  begin
    J := Mid;
    repeat
      if Cells[J, I] = nil then
      begin
        for K := J - 1 downto 0 do
          if Assigned(Cells[K, I]) then
          begin
            if K < MinY then MinY := K;
            Cells[J, I] := Cells[K, I];
            Cells[J, I].Tag := Integer(SmallPoint(I, J));
            Cells[K, I] := nil;
            Break;
          end;
      end
      else if J < MinY then MinY := J;
      J := J - 1;
    until J <= 0;
    if Assigned(Cells[0, I]) then MinY := 0;
    J := Mid;
    repeat
      if Cells[J, I] = nil then
      begin
        for K := J + 1 to Height - 1 do
          if Assigned(Cells[K, I]) then
          begin
            if K > MaxY then MaxY := K;
            Cells[J, I] := Cells[K, I];
            Cells[J, I].Tag := Integer(SmallPoint(I, J));
            Cells[K, I] := nil;
            Break;
          end;
      end
      else if J > MaxY then MaxY := J;
      J := J + 1;
    until J >= Height;
    if Assigned(Cells[Height - 1, I]) then MaxY := Height - 1;
  end;
  MaxHoleVertical := -1;
  MaxHoleHorizontal := -1;
  MaxUnbalanceVertical := -1;
  MaxUnbalanceHorizontal := -1;
end;
{ @end $7C2C54 }

{ @routine $7C2DBC TXGameObjectsGrid_GetMaxHoleHorizontal }
function TXGameObjectsGrid.GetMaxHoleHorizontal: Integer;
var I, J, K, Mid, Balance: Integer; Found: Boolean;
begin
  if (MaxHoleHorizontal < 0) or (MaxUnbalanceHorizontal < 0) then
  begin
    Mid := (MaxX + MinX + 1) div 2;
    MaxHoleHorizontal := 0;
    MaxUnbalanceHorizontal := 0;
    for I := MaxY downto MinY do
    begin
      J := MaxX;
      Balance := 0;
      while (J >= MinX) and (not Assigned(Cells[I, J])) do J := J - 1;
      while J >= MinX do
      begin
        if not Assigned(Cells[I, J]) then
        begin
          Found := False;
          for K := J - 1 downto MinX do
            if Assigned(Cells[I, K]) then
            begin
              if J - K > MaxHoleHorizontal then MaxHoleHorizontal := J - K;
              J := K;
              Found := True;
              Break;
            end;
          if not Found then Break;
        end;
        if Assigned(Cells[I, J]) then
          if J >= Mid then Balance := Balance + 1 else Balance := Balance - 1;
        J := J - 1;
      end;
      if Abs(Balance) > MaxUnbalanceHorizontal then MaxUnbalanceHorizontal := Abs(Balance);
    end;
  end;
  Result := MaxHoleHorizontal;
end;
{ @end $7C2DBC }

{ @routine $7C2EBC TXGameObjectsGrid_GetMaxHoleVertical }
function TXGameObjectsGrid.GetMaxHoleVertical: Integer;
var I, J, K, Mid, Balance: Integer; Found: Boolean;
begin
  if (MaxHoleVertical < 0) or (MaxUnbalanceVertical < 0) then
  begin
    Mid := (MaxY + MinY + 1) div 2;
    MaxHoleVertical := 0;
    MaxUnbalanceVertical := 0;
    for I := MaxX downto MinX do
    begin
      J := MaxY;
      Balance := 0;
      while (J >= MinY) and (not Assigned(Cells[J, I])) do J := J - 1;
      while J >= MinY do
      begin
        if not Assigned(Cells[J, I]) then
        begin
          Found := False;
          for K := J - 1 downto MinY do
            if Assigned(Cells[K, I]) then
            begin
              if J - K > MaxHoleVertical then MaxHoleVertical := J - K;
              Found := True;
              J := K;
              Break;
            end;
          if not Found then Break;
        end;
        if Assigned(Cells[J, I]) then
          if J >= Mid then Balance := Balance + 1 else Balance := Balance - 1;
        J := J - 1;
      end;
      if Abs(Balance) > MaxUnbalanceVertical then MaxUnbalanceVertical := Abs(Balance);
    end;
  end;
  Result := MaxHoleVertical;
end;
{ @end $7C2EBC }

{ @routine $7C2FBC TXGameObjectsGrid_GetMaxUnbalanceHorizontal }
function TXGameObjectsGrid.GetMaxUnbalanceHorizontal: Integer;
begin
  if MaxUnbalanceHorizontal < 0 then GetMaxHoleHorizontal;
  {$IFNDEF UTILITY}debug.Assert(MaxUnbalanceHorizontal >= 0, ''){$ENDIF};
  Result := MaxUnbalanceHorizontal;
end;
{ @end $7C2FBC }

{ @routine $7C2FE0 TXGameObjectsGrid_GetMaxUnbalanceVertical }
function TXGameObjectsGrid.GetMaxUnbalanceVertical: Integer;
begin
  if MaxUnbalanceVertical < 0 then GetMaxHoleVertical;
  {$IFNDEF UTILITY}debug.Assert(MaxUnbalanceVertical >= 0, ''){$ENDIF};
  Result := MaxUnbalanceVertical;
end;
{ @end $7C2FE0 }

{ @routine $7C3004 TXGameObjectsGrid_BuildTrim }
procedure TXGameObjectsGrid.BuildTrim;
var X, Y, DestX, DestY: Integer;
begin
  if (MinX <> 0) or (MinY <> 0) or (MaxX + 1 <> Columns) or (MaxY + 1 <> Height) then
  begin
    if (MinX <> 0) or (MinY <> 0) then
    begin
      for X := MinX to MaxX do
        for Y := MinY to MaxY do
          if Assigned(Cells[Y, X]) then
          begin
            DestX := X - MinX;
            DestY := Y - MinY;
            {$IFNDEF UTILITY}debug.Assert(DestX >= 0, ''){$ENDIF};
            {$IFNDEF UTILITY}debug.Assert(DestY >= 0, ''){$ENDIF};
            Cells[DestY, DestX] := Cells[Y, X];
            Cells[Y, X] := nil;
            Cells[DestY, DestX].Tag := Integer(SmallPoint(DestX, DestY));
          end;
      MaxX := MaxX - MinX;
      MinX := 0;
      MaxY := MaxY - MinY;
      MinY := 0;
    end;
    Height := MaxY + 1;
    Columns := MaxX + 1;
    SetLength(Cells, Height, Columns);
  end;
end;
{ @end $7C3004 }

// @unit-initialization $7C3158
// @unit-finalization $7C3128
initialization
finalization
end.
