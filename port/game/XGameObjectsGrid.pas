unit XGameObjectsGrid;
{$I oc3.inc}

{ Formation grid of a group: TXGameObjectsGrid (cells of game objects, layout modes, defragmentation, save/load).
  Ported from this repository's decomp/ recovery and the disassembly of the game binary (0x7C0438..0x7C3128).
  The cell of an object is cached in its TComponent.Tag as a packed small point (low word column, high word row). }

interface

uses Classes, Types, OSWPersistentClasses, XGameObject;

const
  { typed constants of the original (0x8FA5CC / 0x8FA5D0): packed cells (-1,-1) and (-2,-2) }
  G_008FA5CC: Integer = Integer($FFFFFFFF);
  G_008FA5D0: Integer = Integer($FFFEFFFE);
  { defragmentation mode bits (byte at +$3A) }
  cGridDefragHoleV = $01;
  cGridDefragBalanceV = $02;
  cGridDefragHoleH = $04;
  cGridDefragBalanceH = $08;

type
  TXGridGameObjectMap = array of array of TXGameObject;

  TXGameObjectsGrid = class(TObject)
  public
    Cells: TXGridGameObjectMap; { 4 }
    Changed: Boolean; { 8 }
    Member0564: Boolean; { 9 force rebuild }
    Count: Integer; { C }
    Width: Integer; { 10 requested columns }
    Columns: Integer; { 14 column count of Cells }
    Height: Integer; { 18 row count of Cells }
    Member1135: Byte; { 1C requested mode }
    Formation: Byte; { 1D current mode }
    Member1095: TObject; { 20 owner TXGroup }
    OnChanged: TNotifyEvent; { 28 }
    Member1072: Integer; { 30 min columns }
    Member1062: Integer; { 34 max columns }
    FField0529: Boolean; { 38 }
    Member1190: Boolean; { 39 sort by priority }
    Member1049: Byte; { 3A defragmentation bits }
    MinX: Integer; { 3C }
    MaxX: Integer; { 40 }
    MaxY: Integer; { 44 }
    MinY: Integer; { 48 }
    Member1061: Integer; { 4C }
    Member1060: Integer; { 50 }
    Member1067: Integer; { 54 }
    Member1066: Integer; { 58 }
    Member1159: TPersistentObjectList; { 5C }
    FHasLocked: Boolean; { 60 }
  public
    constructor Create;
    destructor Destroy; override;
    procedure Sub_007C04F0;                                       { Clear }
    procedure Sub_007C0540;                                       { Update }
    procedure Sub_007C0850(Kind: Byte; AWidth: Integer);          { Rebuild }
    procedure Sub_007C0FF8(A, B, C, D: Single);                   { RebuildOriented }
    function Sub_007C126C(Row, Col: Integer): TXGameObject;
    function Sub_007C1290(Row, Col: Integer; RowNearest, ColNearest: Boolean): TXGameObject;
    procedure Sub_007C1578(ARows, ACols: Integer);
    procedure Sub_007C1608(Obj: TXGameObject);                    { Remove }
    function Sub_007C16DC: Boolean;
    function Sub_007C17B4: Boolean;
    procedure Sub_007C1998;
    procedure Sub_007C1BD8;
    procedure Sub_007C1EDC;
    procedure Sub_007C1F90;
    function Sub_007C2050(Obj: TXGameObject; Index: Integer): Boolean;
    function Sub_007C20F0(Obj: TXGameObject; Index: Integer): Boolean;
    function Sub_007C2190(Obj: TXGameObject): TSmallPoint;
    function Sub_007C21E8(Obj: TXGameObject): TSmallPoint;
    function Sub_007C2238(N: Integer): Integer;
    procedure Sub_007C2328;
    procedure Sub_007C2390;
    procedure Sub_007C2430;
    procedure Sub_007C2438;
    procedure Sub_007C2544(Value: Integer);
    procedure Sub_007C255C(Value: Byte);
    function Sub_007C256C: Boolean;
    procedure Sub_007C258C(Stream: TStream);                      { Load }
    procedure Sub_007C2708(Stream: TStream);                      { Save }
    procedure Sub_007C2834(Value: Boolean);
    procedure Sub_007C2844;
    procedure Sub_007C29AC;
    procedure Sub_007C2B00;
    procedure Sub_007C2C54;
    function Sub_007C2DBC: Integer;
    function Sub_007C2EBC: Integer;
    function Sub_007C2FBC: Integer;
    function Sub_007C2FE0: Integer;
    procedure Sub_007C3004;
    { names used by other units }
    property FField04: TXGridGameObjectMap read Cells write Cells;
    property FField0C: Integer read Count write Count;
    property FField10: Integer read Width write Width;
    property FField18: Integer read Height write Height;
    property FField1C: Byte read Member1135 write Member1135;
    property FField30: Integer read Member1072 write Member1072;
    property FField34: Integer read Member1062 write Member1062;
    property FField3A: Byte read Member1049 write Member1049;
  end;

function Sub_007C0438(Col, Row: SmallInt): Integer;

implementation

uses debug, OSWGeometry, OSWVectorTypes, XGroup, XPlayer, XProject, XRecordManager;

function Sub_007C0438(Col, Row: SmallInt): Integer;
begin
  Result := Integer(Word(Col)) or (Integer(Word(Row)) shl 16);
end;

function CellOf(Col, Row: SmallInt): TSmallPoint; inline;
begin
  Result.x := Col;
  Result.y := Row;
end;

function TagCell(Obj: TXGameObject): TSmallPoint; inline;
var
  T: Integer;
begin
  T := Integer(Obj.Tag);
  Result.x := SmallInt(Word(T));
  Result.y := SmallInt(Word(T shr 16));
end;

function PackCell(const P: TSmallPoint): Integer; inline;
begin
  Result := Sub_007C0438(P.x, P.y);
end;

function OwnerGroup(G: TXGameObjectsGrid): TXGroup; inline;
begin
  Result := TXGroup(G.Member1095);
end;

{ 0x7C0448 }
constructor TXGameObjectsGrid.Create;
begin
  inherited Create;
  Member1159 := TPersistentObjectList.Create;
  Member1159.OwnsItems := False;
  Sub_007C04F0;
  Member1190 := True;
  Member1072 := 1;
  Member1062 := 100;
  Formation := 2;
  Member1135 := 2;
  Width := Columns;
  FField0529 := True;
  FHasLocked := False;
end;

{ 0x7C04BC }
destructor TXGameObjectsGrid.Destroy;
begin
  Sub_007C04F0;
  Member1159.Free;
  inherited Destroy;
end;

{ 0x7C04F0 }
procedure TXGameObjectsGrid.Sub_007C04F0;
begin
  Member1159.Clear;
  Member1061 := -1;
  Member1060 := -1;
  Member1067 := -1;
  Member1066 := -1;
  Cells := nil;
  Columns := 0;
  Height := 0;
  Count := 0;
  Changed := True;
  Member0564 := False;
end;

{ 0x7C0540 }
procedure TXGameObjectsGrid.Sub_007C0540;
begin
  if Member0564 or Sub_007C256C or (Member1049 <> 0) then
    Sub_007C0850(Member1135, Width);
end;

{ 0x7C0850 (nested 0x7C0574 = Place) }
procedure TXGameObjectsGrid.Sub_007C0850(Kind: Byte; AWidth: Integer);
var
  I, J, K, N, Cnt, Row, OldMaxCol, OldMaxRow, Priority: Integer;
  OldMap: TXGridGameObjectMap;
  Cell, Saved: TSmallPoint;
  RowA, RowB: Integer;
  Obj: TXGameObject;
  Rec: TXRecordManager;

  { 0x7C0574 }
  procedure Place(var ARow: Integer; AObj: TXGameObject; BothSides: Boolean);
  var
    Col, Prio: Integer;
    Other: TXGameObject;
    SavedCell: TSmallPoint;

    function TryCell(C: Integer): Boolean;
    begin
      Result := False;
      Other := Cells[ARow][C];
      if Other = AObj then
      begin
        Result := True;
        Exit;
      end;
      if Other <> nil then
      begin
        if Other.Sub_007C7E80 < Prio then
        begin
          Cells[SavedCell.y][SavedCell.x] := Other;
          Other.Tag := G_008FA5CC;
          Cells[ARow][C] := AObj;
          Result := True;
          Exit;
        end;
        if Other.Sub_007C7E80 = Prio then
          Other.Tag := G_008FA5D0;
      end;
    end;

  begin
    Sub_008CE250(True, '');
    if Integer(AObj.Tag) = G_008FA5D0 then
      Exit;
    Prio := AObj.Sub_007C7E80;
    AObj.Tag := G_008FA5D0;
    SavedCell := Sub_007C21E8(AObj);
    while (ARow >= 0) and (ARow < Height) do
    begin
      if (ARow = 0) or BothSides then
      begin
        for Col := Columns div 2 downto 0 do
        begin
          if TryCell(Col) then Exit;
          if TryCell(Columns - 1 - Col) then Exit;
        end;
      end
      else
      begin
        for Col := 0 to Columns div 2 do
        begin
          if TryCell(Col) then Exit;
          if TryCell(Columns - 1 - Col) then Exit;
        end;
      end;
      Inc(ARow);
    end;
  end;

begin
  Rec := TXRecordManager(TXProject(TXPlayer(OwnerGroup(Self).Sub_007B049C).FPlayers.FProject).FRecordManager);
  if not Rec.Sub_00732D8C(Member1095) then
    Exit;
  if Member1049 <> 0 then
  begin
    if Member1049 and cGridDefragBalanceV <> 0 then
      Sub_007C2B00
    else if Member1049 and cGridDefragHoleV <> 0 then
      Sub_007C2C54;
    if Member1049 and cGridDefragBalanceH <> 0 then
      Sub_007C29AC
    else if Member1049 and cGridDefragHoleH <> 0 then
      Sub_007C2844;
    Member1049 := 0;
    Member0564 := True;
    Sub_007C3004;
    Exit;
  end;
  Member0564 := False;
  OldMap := Cells;
  OldMaxCol := Columns - 1;
  OldMaxRow := Height - 1;
  Cells := nil;
  Formation := Kind;
  if AWidth > OwnerGroup(Self).Sub_007B1F4C then
    AWidth := OwnerGroup(Self).Sub_007B1F4C;
  Columns := AWidth;
  Height := Sub_007C2238(AWidth);
  SetLength(Cells, Height, Columns);
  Width := Columns;
  Member1135 := Formation;
  MinX := 0;
  MinY := 0;
  MaxY := Height - 1;
  MaxX := Columns - 1;
  Member1061 := -1;
  Member1060 := -1;
  Member1067 := -1;
  Member1066 := -1;
  if Columns <= 0 then
    Exit;
  case Formation of
    0: Sub_007C2430;
    1: Sub_007C2438;
    2: Sub_007C2390;
    3: Sub_007C2328;
    4: ;
  else
    Sub_008CE250(False, '');
  end;
  Member1159.Clear;
  { objects that take part in the priority placement }
  for N := 0 to OwnerGroup(Self).Sub_007B1F4C - 1 do
  begin
    Obj := OwnerGroup(Self).Sub_007B1D58(N);
    Obj.Tag := G_008FA5CC;
    if Obj.Sub_007C7E80 > 0 then
      Member1159.Sub_0089E558(Obj);
  end;
  { compacted cell each object had in the old map }
  Row := 0;
  for I := 0 to OldMaxRow do
  begin
    Cnt := 0;
    for J := 0 to OldMaxCol do
    begin
      if OldMap[I][J] = nil then
        Continue;
      OldMap[I][J].Tag := Sub_007C0438(Cnt, Row);
      Inc(Cnt);
    end;
    if Cnt > 0 then
      Inc(Row);
  end;
  Sub_008CE250(True, '');
  { move every object back to the compacted cell it had before }
  Row := 0;
  for I := 0 to Height - 1 do
  begin
    Cnt := 0;
    for J := 0 to Columns - 1 do
    begin
      Obj := Cells[I][J];
      if (Obj = nil) or (Integer(Obj.Tag) = G_008FA5D0) then
        Continue;
      K := Sub_007C0438(Cnt, Row);
      if Integer(Obj.Tag) <> K then
        for N := 0 to OwnerGroup(Self).Sub_007B1F4C - 1 do
          if (Integer(OwnerGroup(Self).Sub_007B1D58(N).Tag) <> G_008FA5D0) and
             (Integer(OwnerGroup(Self).Sub_007B1D58(N).Tag) = K) then
          begin
            Obj := OwnerGroup(Self).Sub_007B1D58(N);
            Break;
          end;
      if Obj <> Cells[I][J] then
      begin
        Cell := Sub_007C21E8(Obj);
        Cells[Cell.y][Cell.x] := Cells[I][J];
        Cells[I][J] := Obj;
      end;
      Obj.Tag := G_008FA5D0;
      Inc(Cnt);
    end;
    if Cnt > 0 then
      Inc(Row);
  end;
  if Member1190 then
  begin
    for N := 0 to Member1159.Count - 2 do
    begin
      Priority := TXGameObject(Member1159.List^[N]).Sub_007C7E80;
      for K := N + 1 to Member1159.Count - 1 do
        if Priority < TXGameObject(Member1159.List^[K]).Sub_007C7E80 then
        begin
          Priority := TXGameObject(Member1159.List^[K]).Sub_007C7E80;
          Member1159.Sub_0089DEC0(N, K);
        end;
    end;
    RowA := 0;
    RowB := Height div 2;
    for N := 0 to Member1159.Count - 1 do
      TXGameObject(Member1159.List^[N]).Tag := G_008FA5CC;
    for N := 0 to Member1159.Count - 1 do
    begin
      Obj := TXGameObject(Member1159.List^[N]);
      if Obj.Sub_007C7E80 >= 500 then
        Place(RowB, Obj, True)
      else
        Place(RowA, Obj, False);
    end;
  end;
  OldMap := nil;
  for I := 0 to Height - 1 do
    for J := 0 to Columns - 1 do
    begin
      Obj := Cells[I][J];
      if Obj <> nil then
        Obj.Tag := Sub_007C0438(J, I);
    end;
  Changed := False;
  if Assigned(OnChanged) then
    OnChanged(Self);
  Member1159.Clear;
end;

{ 0x7C0FF8 (nested 0x7C0E8C = SortRange) }
procedure TXGameObjectsGrid.Sub_007C0FF8(A, B, C, D: Single);
var
  Temp, J, K, I, Total: Integer;
  HasDirection: Boolean;
  Direction, Perpendicular, Origin: TAffineVector;

  procedure SortRange(Left, Right: Integer; Dir: TAffineVector);
  var
    I, Low, High, Middle: Integer;
    Key: Single;
    Obj: TXGameObject;
    Projected: TAffineVector;
  begin
    if Left < 0 then Left := 0;
    if Right >= Member1159.Count then Right := Member1159.Count - 1;
    for I := Left to Right do
    begin
      Obj := TXGameObject(Member1159.Sub_0089DF30(I));
      Sub_004A2504(Sub_004A215C(Obj.Sub_004CA428), Origin, Projected);
      Projected[1] := 0;
      Obj.FTagFloat := Sub_004A29D0(Projected, Dir);
    end;
    for I := Left + 1 to Right do
    begin
      Low := Left;
      High := I - 1;
      Key := TXGameObject(Member1159.Sub_0089DF30(I)).FTagFloat;
      while Low < High do
      begin
        Middle := Low + (High - Low) div 2;
        if TXGameObject(Member1159.Sub_0089DF30(Middle)).FTagFloat > Key then
          High := Middle - 1
        else
          Low := Middle + 1;
      end;
      if TXGameObject(Member1159.Sub_0089DF30(Low)).FTagFloat > Key then
        Member1159.Sub_0089DFD8(I, Low)
      else
        Member1159.Sub_0089DFD8(I, Low + 1);
    end;
  end;

begin
  Direction := Sub_004A2144(C, 0, D);
  HasDirection := Sub_004A31FC(Direction) > 1E-6;
  Total := OwnerGroup(Self).Sub_007B1F4C;
  Count := Total;
  Columns := Width;
  Height := Sub_007C2238(Columns);
  if Columns * Height < Total then
  begin
    Columns := Sub_004A6A6C(Total / Height);
    Height := Sub_007C2238(Columns);
  end
  else if Columns > Total then
  begin
    Columns := OwnerGroup(Self).Sub_007B1F4C;
    Height := 1;
  end;
  SetLength(Cells, Height, Columns);
  Width := Columns;
  Sub_004A328C(Direction);
  Perpendicular := Sub_004A3C30(Direction, -1.5707963705);
  Origin := Sub_004A2144(A, 0, B);
  Member1159.Clear;
  for I := 0 to Total - 1 do
    Member1159.Sub_0089E558(OwnerGroup(Self).Sub_007B1D58(I));
  if HasDirection then
    SortRange(0, Total - 1, Perpendicular);
  for I := 0 to Height - 1 do
    for J := 0 to Columns - 1 do
      Cells[I][J] := nil;
  K := 0;
  Sub_004A359C(Direction);
  for I := 0 to Columns - 1 do
  begin
    if I > 0 then
      Temp := Height
    else
      Temp := Total - Height * (Columns - 1);
    if HasDirection then
      SortRange(K, K + Temp - 1, Direction);
    for J := Height - Temp to Height - 1 do
    begin
      if K < Total then
        Cells[J][I] := TXGameObject(Member1159.Sub_0089DF30(K));
      Inc(K);
    end;
    if K >= Total then
      Exit;
  end;
end;

{ 0x7C126C }
function TXGameObjectsGrid.Sub_007C126C(Row, Col: Integer): TXGameObject;
begin
  Result := nil;
  if (Row < Height) and (Row >= 0) and (Col < Columns) and (Col >= 0) then
    Result := Cells[Row][Col];
end;

{ 0x7C1290 }
function TXGameObjectsGrid.Sub_007C1290(Row, Col: Integer; RowNearest, ColNearest: Boolean): TXGameObject;
var
  I, First, Last: Integer;
  RowCandidate, ColCandidate: TXGameObject;
  RowCell, ColCell: TSmallPoint;

  { PORT: the original scans up to index Height/Columns inclusive (one past the end); out of range reads as nil here }
  function At(R, C: Integer): TXGameObject;
  begin
    if (R >= 0) and (R < Length(Cells)) and (C >= 0) and (C < Length(Cells[R])) then
      Result := Cells[R][C]
    else
      Result := nil;
  end;

begin
  Result := nil;
  { PORT: uninitialized locals in the original }
  RowCandidate := nil;
  ColCandidate := nil;
  if Row >= Height then
  begin
    if not RowNearest then Exit;
    Row := Height - 1;
  end;
  if Col >= Columns then
  begin
    if not ColNearest then Exit;
    Col := Columns - 1;
  end;
  if Row < 0 then
  begin
    if not RowNearest then Exit;
    Row := 0;
  end;
  if Col < 0 then
  begin
    if not ColNearest then Exit;
    Col := 0;
  end;
  Result := Cells[Row][Col];
  if Result <> nil then
    Exit;
  if RowNearest then
  begin
    First := Row;
    Last := Row;
    for I := Row downto 0 do
      if At(I, Col) <> nil then begin First := I; Break; end;
    for I := Row to Height do
      if At(I, Col) <> nil then begin Last := I; Break; end;
    if (At(First, Col) <> nil) and (At(Last, Col) = nil) then
      RowCandidate := At(First, Col)
    else if (At(First, Col) = nil) and (At(Last, Col) <> nil) then
      RowCandidate := At(Last, Col)
    else if (At(First, Col) <> nil) and (At(Last, Col) <> nil) then
    begin
      if Row - First > Last - Row then
        RowCandidate := At(Last, Col)
      else
        RowCandidate := At(First, Col);
    end;
  end;
  if ColNearest then
  begin
    First := Col;
    Last := Col;
    for I := Col downto 0 do
      if At(Row, I) <> nil then begin First := I; Break; end;
    for I := Col to Columns do
      if At(Row, I) <> nil then begin Last := I; Break; end;
    if (At(Row, First) <> nil) and (At(Row, Last) = nil) then
      ColCandidate := At(Row, First)
    else if (At(Row, First) = nil) and (At(Row, Last) <> nil) then
      ColCandidate := At(Row, Last)
    else if (At(Row, First) <> nil) and (At(Row, Last) <> nil) then
    begin
      if Col - First > Last - Col then
        ColCandidate := At(Row, Last)
      else
        ColCandidate := At(Row, First);
    end;
  end;
  if (ColCandidate <> nil) or (RowCandidate <> nil) then
  begin
    if (ColCandidate <> nil) and (RowCandidate <> nil) then
    begin
      ColCell := Sub_007C2190(ColCandidate);
      RowCell := Sub_007C2190(RowCandidate);
      { the original compares the column candidate's row with Col and the row candidate's column with Row }
      if Abs(ColCell.y - Col) > Abs(RowCell.x - Row) then
        Result := RowCandidate
      else
        Result := ColCandidate;
    end
    else if ColCandidate <> nil then
      Result := ColCandidate
    else
      Result := RowCandidate;
  end;
end;

{ 0x7C1578 }
procedure TXGameObjectsGrid.Sub_007C1578(ARows, ACols: Integer);
var
  Total: Integer;
begin
  Sub_007C04F0;
  Total := OwnerGroup(Self).Sub_007B1F4C;
  Count := Total;
  Columns := ACols;
  Height := ARows;
  if Total > Columns * Height then
  begin
    Columns := Sub_004A6A6C(Total / Height);
    Height := Sub_007C2238(Columns);
  end;
  SetLength(Cells, Height, Columns);
  Width := Columns;
  Formation := Member1135;
end;

{ 0x7C1608 }
procedure TXGameObjectsGrid.Sub_007C1608(Obj: TXGameObject);
var
  Cached: TSmallPoint;
  Row, Col: Integer;
begin
  Cached := TagCell(Obj);
  if (Cached.x >= 0) and (Cached.x < Columns) and (Cached.y >= 0) and (Cached.y < Height) and
     (Cells[Cached.y][Cached.x] = Obj) then
  begin
    Cells[Cached.y][Cached.x] := nil;
    Dec(Count);
    Changed := True;
    Member1061 := -1; Member1060 := -1; Member1067 := -1; Member1066 := -1;
  end
  else
  begin
    for Col := Columns - 1 downto 0 do
      for Row := Height - 1 downto 0 do
        if Cells[Row][Col] = Obj then
        begin
          Cells[Row][Col] := nil;
          Dec(Count);
          Changed := True;
          Member1061 := -1; Member1060 := -1; Member1067 := -1; Member1066 := -1;
          Exit;
        end;
  end;
end;

{ 0x7C16DC }
function TXGameObjectsGrid.Sub_007C16DC: Boolean;
var
  Col, Row: Integer;
begin
  Result := False;
  if (Formation = 0) or (Formation = 2) then
  begin
    if Height > 1 then
      for Col := 0 to Columns - 1 do
        if (Cells[0][Col] = nil) and (Cells[1][Col] <> nil) then begin Result := True; Exit; end;
  end
  else if Formation = 3 then
  begin
    if Height > 2 then
      for Col := 0 to Columns - 1 do
        if (Cells[0][Col] = nil) and (Cells[2][Col] <> nil) then begin Result := True; Exit; end;
  end
  else if Formation = 1 then
  begin
    for Col := 0 to Columns - 1 do
    begin
      Row := Abs(Columns div 2 - Col);
      { PORT: for Row = Height - 1 the original (0x7C16DC) reads the row behind the last one, past the end of Cells,
        and reads through that pointer; the port takes that row as empty. }
      if (Row < Height) and (Cells[Row][Col] = nil) and (Row + 1 < Height) and (Cells[Row + 1][Col] <> nil) then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;
end;

{ 0x7C17B4 }
function TXGameObjectsGrid.Sub_007C17B4: Boolean;
var
  Row, Col, Middle, LastRow, LastCol: Integer;
begin
  Result := False;
  LastRow := MaxY;
  LastCol := MaxX;
  Middle := LastCol div 2;
  if Middle >= 0 then
  begin
    if (Formation = 0) or (Formation = 2) or (Formation = 1) then
    begin
      for Row := 0 to LastRow do
        for Col := Middle downto 1 do
          if (Cells[Row][Col] = nil) and (Cells[Row][Col - 1] <> nil) then begin Result := True; Exit; end;
      for Row := 0 to LastRow do
        for Col := Middle to LastCol - 1 do
          if (Cells[Row][Col] = nil) and (Cells[Row][Col + 1] <> nil) then begin Result := True; Exit; end;
    end
    else if Formation = 3 then
    begin
      for Row := 0 to LastRow do
        for Col := Middle downto 2 do
          if (Cells[Row][Col] = nil) and (Cells[Row][Col - 1] <> nil) then begin Result := True; Exit; end;
      for Row := 0 to LastRow do
        for Col := Middle to LastCol - 2 do
          if (Cells[Row][Col] = nil) and (Cells[Row][Col + 1] <> nil) then begin Result := True; Exit; end;
    end;
  end;
end;

{ 0x7C1998 }
procedure TXGameObjectsGrid.Sub_007C1998;
var
  Col, Parity, Row, Bottom, LastRow, LastCol, Aux, NonEmpty: Integer;
begin
  if (Formation = 2) or (Formation = 3) then
  begin
    Member1061 := -1; Member1060 := -1; Member1067 := -1; Member1066 := -1;
    LastRow := MaxY;
    LastCol := MaxX;
    Member1159.Clear;
    Parity := 0;
    if Formation = 3 then
      for Col := 0 to LastCol do
      begin
        NonEmpty := 0;
        for Row := 0 to LastRow do
          if Cells[Row][Col] <> nil then Inc(NonEmpty);
        if NonEmpty = (Height + 1) div 2 then
        begin
          if Col mod 2 = 0 then Parity := 0 else Parity := 1;
          Break;
        end;
      end;
    for Col := 0 to LastCol do
    begin
      if Formation = 2 then
      begin
        Row := 0;
        Bottom := LastRow;
        repeat
          if Cells[Row][Col] <> nil then
            Inc(Row)
          else
          begin
            for Aux := Row to LastRow - 1 do
            begin
              Cells[Aux][Col] := Cells[Aux + 1][Col];
              if Cells[Aux][Col] <> nil then
                Cells[Aux][Col].Tag := Sub_007C0438(Col, Aux);
            end;
            Cells[Bottom][Col] := nil;
            Dec(Bottom);
          end;
        until Row > Bottom;
      end
      else if Formation = 3 then
      begin
        Member1159.Clear;
        for Row := 0 to LastRow do
          if Cells[Row][Col] <> nil then
          begin
            Member1159.Sub_0089DD90(Cells[Row][Col]);
            Cells[Row][Col] := nil;
          end;
        if Col mod 2 = 0 then Aux := Parity else Aux := 1 - Parity;
        { PORT: a column with more objects than every other row holds puts the last ones behind the last row: the
          original (0x7C1998) writes them past the end of Cells and gives each the Tag of that row (it reads the
          object back from there). The port keeps the cells that exist and gives the object the same Tag. }
        for Row := 0 to Member1159.Count - 1 do
        begin
          if Row * 2 + Aux < Length(Cells) then
            Cells[Row * 2 + Aux][Col] := TXGameObject(Member1159.Sub_0089DF30(Row));
          TXGameObject(Member1159.Sub_0089DF30(Row)).Tag := Sub_007C0438(Col, SmallInt(Row * 2 + Aux));
        end;
      end;
    end;
  end;
end;

{ 0x7C1BD8 }
procedure TXGameObjectsGrid.Sub_007C1BD8;
var
  Aux, Row, Index, Top, Bottom, LastCol, LastRow: Integer;
begin
  if (Formation = 2) or (Formation = 3) then
  begin
    Member1061 := -1; Member1060 := -1; Member1067 := -1; Member1066 := -1;
    Member1159.Clear;
    LastRow := MaxY;
    LastCol := MaxX;
    if LastCol >= 0 then
      for Row := 0 to LastRow do
      begin
        if Formation = 2 then
        begin
          Index := LastCol div 2;
          Top := 0;
          repeat
            if Cells[Row][Index] <> nil then
              Dec(Index)
            else
            begin
              for Aux := Index downto 1 do
              begin
                Cells[Row][Aux] := Cells[Row][Aux - 1];
                if Cells[Row][Aux] <> nil then
                  Cells[Row][Aux].Tag := Sub_007C0438(Aux, Row);
              end;
              Cells[Row][Top] := nil;
              Inc(Top);
            end;
          until Top > Index;
          Index := LastCol div 2;
          Bottom := LastCol;
          repeat
            if Cells[Row][Index] <> nil then
              Inc(Index)
            else
            begin
              for Aux := Index to LastCol - 1 do
              begin
                Cells[Row][Aux] := Cells[Row][Aux + 1];
                if Cells[Row][Aux] <> nil then
                  Cells[Row][Aux].Tag := Sub_007C0438(Aux, Row);
              end;
              Cells[Row][Bottom] := nil;
              Dec(Bottom);
            end;
          until Index > Bottom;
        end;
        if Formation = 3 then
        begin
          for Index := LastCol div 2 downto 0 do
            if Cells[Row][Index] <> nil then
            begin
              Member1159.Sub_0089DD90(Cells[Row][Index]);
              Cells[Row][Index] := nil;
            end;
          Aux := LastCol div 2;
          if (Aux mod 2 + Row) mod 2 <> 0 then Dec(Aux);
          for Index := 0 to Member1159.Count - 1 do
          begin
            Cells[Row][Aux - Index * 2] := TXGameObject(Member1159.Sub_0089DF30(Index));
            Cells[Row][Aux - Index * 2].Tag := Sub_007C0438(Aux - Index * 2, Row);
          end;
          Member1159.Clear;
          for Index := LastCol div 2 to LastCol do
            if Cells[Row][Index] <> nil then
            begin
              Member1159.Sub_0089DD90(Cells[Row][Index]);
              Cells[Row][Index] := nil;
            end;
          Aux := LastCol div 2;
          if (Aux mod 2 + Row) mod 2 <> 0 then Inc(Aux);
          for Index := 0 to Member1159.Count - 1 do
          begin
            Cells[Row][Index * 2 + Aux] := TXGameObject(Member1159.Sub_0089DF30(Index));
            Cells[Row][Index * 2 + Aux].Tag := Sub_007C0438(Index * 2 + Aux, Row);
          end;
          Member1159.Clear;
        end;
      end;
  end;
end;

{ 0x7C1EDC }
procedure TXGameObjectsGrid.Sub_007C1EDC;
var
  Row, Col, MaxCol: Integer;
  Temp: TXGameObject;
begin
  MaxCol := Columns - 1;
  for Col := MaxCol div 2 downto 0 do
    for Row := Height - 1 downto 0 do
    begin
      Temp := Cells[Row][Col];
      Cells[Row][Col] := Cells[Row][MaxCol - Col];
      Cells[Row][MaxCol - Col] := Temp;
      if Cells[Row][Col] <> nil then
        Cells[Row][Col].Tag := Sub_007C0438(Col, Row);
      if Cells[Row][MaxCol - Col] <> nil then
        Cells[Row][MaxCol - Col].Tag := Sub_007C0438(MaxCol - Col, Row);
    end;
end;

{ 0x7C1F90 }
procedure TXGameObjectsGrid.Sub_007C1F90;
var
  Row, Col, LastRow: Integer;
  Temp: TXGameObject;
begin
  LastRow := Height - 1;
  for Col := Columns - 1 downto 0 do
    for Row := LastRow div 2 downto 0 do
    begin
      Temp := Cells[Row][Col];
      Cells[Row][Col] := Cells[LastRow - Row][Col];
      Cells[LastRow - Row][Col] := Temp;
      if Cells[Row][Col] <> nil then
        Cells[Row][Col].Tag := Sub_007C0438(Col, Row);
      if Cells[LastRow - Row][Col] <> nil then
        Cells[LastRow - Row][Col].Tag := Sub_007C0438(Col, LastRow - Row);
    end;
  if Formation <> 1 then
    Sub_007C1998;
end;

{ 0x7C2050 }
function TXGameObjectsGrid.Sub_007C2050(Obj: TXGameObject; Index: Integer): Boolean;
var
  I: Integer;
  Cached: TSmallPoint;
begin
  Result := False;
  Cached := TagCell(Obj);
  if (Cached.x >= 0) and (Cached.x < Columns) and (Cached.y >= 0) and (Cached.y < Height) and
     (Cells[Cached.y][Cached.x] = Obj) then
  begin
    Result := Index = Cached.y;
    Exit;
  end;
  if (Index >= 0) and (Index < Height) then
    for I := Columns - 1 downto 0 do
      if Cells[Index][I] = Obj then
      begin
        Cells[Index][I].Tag := Sub_007C0438(I, Index);
        Result := True;
        Exit;
      end;
end;

{ 0x7C20F0 }
function TXGameObjectsGrid.Sub_007C20F0(Obj: TXGameObject; Index: Integer): Boolean;
var
  I: Integer;
  Cached: TSmallPoint;
begin
  Result := False;
  Cached := TagCell(Obj);
  if (Cached.x >= 0) and (Cached.x < Columns) and (Cached.y >= 0) and (Cached.y < Height) and
     (Cells[Cached.y][Cached.x] = Obj) then
  begin
    Result := Index = Cached.x;
    Exit;
  end;
  if (Index >= 0) and (Index < Columns) then
    for I := Height - 1 downto 0 do
      if Cells[I][Index] = Obj then
      begin
        Cells[I][Index].Tag := Sub_007C0438(Index, I);
        Result := True;
        Exit;
      end;
end;

{ 0x7C2190 }
function TXGameObjectsGrid.Sub_007C2190(Obj: TXGameObject): TSmallPoint;
begin
  Result := TagCell(Obj);
  if not ((Result.x >= 0) and (Result.x < Columns) and (Result.y >= 0) and (Result.y < Height) and
          (Cells[Result.y][Result.x] = Obj)) then
  begin
    Result := Sub_007C21E8(Obj);
    Obj.Tag := PackCell(Result);
  end;
end;

{ 0x7C21E8 }
function TXGameObjectsGrid.Sub_007C21E8(Obj: TXGameObject): TSmallPoint;
var
  Row, Col: Integer;
begin
  for Row := Height - 1 downto 0 do
    for Col := Columns - 1 downto 0 do
      if Cells[Row][Col] = Obj then
      begin
        Result := CellOf(Col, Row);
        Exit;
      end;
  Result := CellOf(-1, -1);
end;

{ 0x7C2238 }
function TXGameObjectsGrid.Sub_007C2238(N: Integer): Integer;
var
  T: Integer;
begin
  Result := 1;
  if N <> 0 then
    case Formation of
      0, 2:
        begin
          Result := OwnerGroup(Self).Sub_007B1F4C div N;
          if OwnerGroup(Self).Sub_007B1F4C mod N > 0 then Inc(Result);
        end;
      1:
        begin
          if N mod 2 = 0 then
          begin
            Result := (N + 2) div 2;
            T := Result * Result - 1;
          end
          else
          begin
            Result := (N + 1) div 2;
            T := Result * Result;
          end;
          T := OwnerGroup(Self).Sub_007B1F4C - T;
          Result := Result + T div N;
          if T mod N > 0 then Inc(Result);
        end;
      3:
        begin
          Result := (OwnerGroup(Self).Sub_007B1F4C * 2) div N;
          if (OwnerGroup(Self).Sub_007B1F4C * 2) mod N > 0 then Inc(Result);
        end;
      4: Result := Height;
    else
      Sub_008CE250(False, '');
    end;
end;

{ 0x7C2328 }
procedure TXGameObjectsGrid.Sub_007C2328;
var
  Row, Col: Integer;
  FirstColumn: Boolean;
begin
  Count := 0;
  FirstColumn := True;
  for Row := 0 to Height - 1 do
  begin
    if FirstColumn then Col := 0 else Col := 1;
    while Col < Columns do
    begin
      Cells[Row][Col] := OwnerGroup(Self).Sub_007B1D58(Count);
      Inc(Col, 2);
      Inc(Count);
      if OwnerGroup(Self).Sub_007B1F4C = Count then Exit;
    end;
    FirstColumn := not FirstColumn;
  end;
end;

{ 0x7C2390 }
procedure TXGameObjectsGrid.Sub_007C2390;
var
  Row, Col, I, LastCol: Integer;
  RightSide: Boolean;
begin
  Count := 0;
  LastCol := Columns - 1;
  for Row := 0 to Height - 1 do
  begin
    RightSide := False;
    Col := 0;
    for I := Columns - 1 downto 0 do
    begin
      if RightSide then
      begin
        Cells[Row][Col] := OwnerGroup(Self).Sub_007B1D58(Count);
        RightSide := False;
        Inc(Col);
      end
      else
      begin
        Cells[Row][LastCol - Col] := OwnerGroup(Self).Sub_007B1D58(Count);
        RightSide := True;
      end;
      Inc(Count);
      if OwnerGroup(Self).Sub_007B1F4C = Count then Exit;
    end;
  end;
end;

{ 0x7C2430 }
procedure TXGameObjectsGrid.Sub_007C2430;
begin
  Sub_007C2390;
end;

{ 0x7C2438 }
procedure TXGameObjectsGrid.Sub_007C2438;
var
  Row, Col, Middle, Radius, Left, Right: Integer;
begin
  Count := 0;
  Radius := 0;
  Middle := Columns div 2;
  for Row := 0 to Height - 2 do
  begin
    Left := Middle - Radius;
    if Left < 0 then Left := 0;
    Right := Middle + Radius;
    if Right >= Columns then Right := Columns - 1;
    for Col := Left to Right do
    begin
      Cells[Row][Col] := OwnerGroup(Self).Sub_007B1D58(Count);
      Inc(Count);
      if Count = OwnerGroup(Self).Sub_007B1F4C then Exit;
    end;
    Inc(Radius);
  end;
  for Col := 0 to Columns div 2 do
  begin
    Cells[Height - 1][Col] := OwnerGroup(Self).Sub_007B1D58(Count);
    Inc(Count);
    if Count = OwnerGroup(Self).Sub_007B1F4C then Exit;
    Cells[Height - 1][Columns - 1 - Col] := OwnerGroup(Self).Sub_007B1D58(Count);
    Inc(Count);
    if Count = OwnerGroup(Self).Sub_007B1F4C then Exit;
  end;
end;

{ 0x7C2544 }
procedure TXGameObjectsGrid.Sub_007C2544(Value: Integer);
begin
  if Value < 1 then Value := 1;
  if Value <> Width then
  begin
    Changed := True;
    Width := Value;
  end;
end;

{ 0x7C255C }
procedure TXGameObjectsGrid.Sub_007C255C(Value: Byte);
begin
  if Value <> Member1135 then
  begin
    Changed := True;
    Member1135 := Value;
  end;
end;

{ 0x7C256C }
function TXGameObjectsGrid.Sub_007C256C: Boolean;
begin
  Result := Changed or (OwnerGroup(Self).Sub_007B1F4C <> Count);
end;

{ 0x7C258C: save format, field order as in the original }
procedure TXGameObjectsGrid.Sub_007C258C(Stream: TStream);
var
  Row, Col, ID: Integer;
begin
  Sub_007C04F0;
  Stream.Read(Columns, 4);
  Stream.Read(Height, 4);
  Stream.Read(Formation, 1);
  Stream.Read(Changed, 1);
  Stream.Read(Count, 4);
  Stream.Read(Width, 4);
  Stream.Read(Member1135, 1);
  Stream.Read(Member1072, 4);
  Stream.Read(Member1062, 4);
  Stream.Read(FField0529, 1);
  Stream.Read(Member1190, 1);
  SetLength(Cells, Height, Columns);
  MinX := 0;
  MaxX := Columns - 1;
  MinY := 0;
  MaxY := Height - 1;
  Member1061 := -1; Member1060 := -1; Member1067 := -1; Member1066 := -1;
  for Row := 0 to Height - 1 do
    for Col := 0 to Columns - 1 do
    begin
      Stream.Read(ID, 4);
      if ID <> -1 then
        Cells[Row][Col] := OwnerGroup(Self).Sub_007B1D58(ID);
    end;
end;

{ 0x7C2708 }
procedure TXGameObjectsGrid.Sub_007C2708(Stream: TStream);
var
  Row, Col, ID: Integer;
begin
  Stream.Write(Columns, 4);
  Stream.Write(Height, 4);
  Stream.Write(Formation, 1);
  Stream.Write(Changed, 1);
  Stream.Write(Count, 4);
  Stream.Write(Width, 4);
  Stream.Write(Member1135, 1);
  Stream.Write(Member1072, 4);
  Stream.Write(Member1062, 4);
  Stream.Write(FField0529, 1);
  Stream.Write(Member1190, 1);
  for Row := 0 to Height - 1 do
    for Col := 0 to Columns - 1 do
    begin
      if Cells[Row][Col] = nil then
        ID := -1
      else
        ID := OwnerGroup(Self).Sub_007BFD2C(Cells[Row][Col]);
      Stream.Write(ID, 4);
    end;
end;

{ 0x7C2834 }
procedure TXGameObjectsGrid.Sub_007C2834(Value: Boolean);
begin
  if Value = Member1190 then Exit;
  Member1190 := Value;
  Changed := True;
end;

{ 0x7C2844 }
procedure TXGameObjectsGrid.Sub_007C2844;
var
  Mid, Y, X, I: Integer;
begin
  Mid := Columns div 2;
  MinX := Mid;
  MaxX := Mid;
  for Y := Height - 1 downto 0 do
  begin
    X := Mid;
    repeat
      if Cells[Y][X] = nil then
      begin
        for I := X - 1 downto 0 do
          if Cells[Y][I] <> nil then
          begin
            if I < MinX then MinX := I;
            Cells[Y][X] := Cells[Y][I];
            Cells[Y][X].Tag := Sub_007C0438(X, Y);
            Cells[Y][I] := nil;
            Break;
          end;
      end
      else if X < MinX then
        MinX := X;
      Dec(X);
    until X <= 0;
    if Cells[Y][0] <> nil then MinX := 0;
    X := Mid;
    repeat
      if Cells[Y][X] = nil then
      begin
        for I := X + 1 to Columns - 1 do
          if Cells[Y][I] <> nil then
          begin
            if I > MaxX then MaxX := I;
            Cells[Y][X] := Cells[Y][I];
            Cells[Y][X].Tag := Sub_007C0438(X, Y);
            Cells[Y][I] := nil;
            Break;
          end;
      end
      else if X > MaxX then
        MaxX := X;
      Inc(X);
    until X >= Columns;
    if Cells[Y][Columns - 1] <> nil then MaxX := Columns - 1;
  end;
  Member1061 := -1; Member1060 := -1; Member1067 := -1; Member1066 := -1;
end;

{ 0x7C29AC }
procedure TXGameObjectsGrid.Sub_007C29AC;
var
  I, J, K: Integer;
begin
  MinX := Columns;
  MaxX := 0;
  for I := Columns - 1 downto 0 do
    for J := Height - 1 downto 0 do
      if Cells[J][I] <> nil then
      begin
        if I < MinX then MinX := I;
        if I > MaxX then MaxX := I;
      end;
  if MinX > MaxX then
  begin
    MinX := 0; MaxX := 0;
    Member1061 := 0; Member1060 := 0; Member1067 := 0; Member1066 := 0;
  end
  else
  begin
    for J := Height - 1 downto 0 do
    begin
      Member1159.Clear;
      for I := Columns - 1 downto 0 do
        if Cells[J][I] <> nil then
        begin
          Member1159.Sub_0089E558(Cells[J][I]);
          Cells[J][I] := nil;
        end;
      I := (MaxX + MinX + 1 + Member1159.Count) div 2 - 1;
      for K := 0 to Member1159.Count - 1 do
      begin
        Sub_008CE250(I >= 0, '');
        Sub_008CE250(I < Columns, '');
        Cells[J][I] := TXGameObject(Member1159.Sub_0089DF30(K));
        Cells[J][I].Tag := Sub_007C0438(I, J);
        Dec(I);
      end;
    end;
    Member1061 := -1; Member1060 := 0; Member1067 := -1; Member1066 := 0;
  end;
end;

{ 0x7C2B00 }
procedure TXGameObjectsGrid.Sub_007C2B00;
var
  X, Y, I: Integer;
begin
  MinY := Height;
  MaxY := 0;
  for X := Columns - 1 downto 0 do
    for Y := Height - 1 downto 0 do
      if Cells[Y][X] <> nil then
      begin
        if Y < MinY then MinY := Y;
        if Y > MaxY then MaxY := Y;
      end;
  if MinY > MaxY then
  begin
    MinY := 0; MaxY := 0;
    Member1061 := 0; Member1060 := 0; Member1067 := 0; Member1066 := 0;
  end
  else
  begin
    for X := Columns - 1 downto 0 do
    begin
      Member1159.Clear;
      for Y := Height - 1 downto 0 do
        if Cells[Y][X] <> nil then
        begin
          Member1159.Sub_0089E558(Cells[Y][X]);
          Cells[Y][X] := nil;
        end;
      Y := (MaxY + MinY + 1 + Member1159.Count) div 2 - 1;
      for I := 0 to Member1159.Count - 1 do
      begin
        Sub_008CE250(Y >= 0, '');
        Sub_008CE250(Y < Height, '');
        Cells[Y][X] := TXGameObject(Member1159.Sub_0089DF30(I));
        Cells[Y][X].Tag := Sub_007C0438(X, Y);
        Dec(Y);
      end;
    end;
    Member1061 := 0; Member1060 := -1; Member1067 := 0; Member1066 := -1;
  end;
end;

{ 0x7C2C54 }
procedure TXGameObjectsGrid.Sub_007C2C54;
var
  M, X, Y, Z: Integer;
begin
  M := Height div 2;
  MinY := M;
  MaxY := M;
  for X := Columns - 1 downto 0 do
  begin
    Y := M;
    repeat
      if Cells[Y][X] = nil then
      begin
        for Z := Y - 1 downto 0 do
          if Cells[Z][X] <> nil then
          begin
            if Z < MinY then MinY := Z;
            Cells[Y][X] := Cells[Z][X];
            Cells[Y][X].Tag := Sub_007C0438(X, Y);
            Cells[Z][X] := nil;
            Break;
          end;
      end
      else if Y < MinY then
        MinY := Y;
      Dec(Y);
    until Y <= 0;
    if Cells[0][X] <> nil then MinY := 0;
    Y := M;
    repeat
      if Cells[Y][X] = nil then
      begin
        for Z := Y + 1 to Height - 1 do
          if Cells[Z][X] <> nil then
          begin
            if Z > MaxY then MaxY := Z;
            Cells[Y][X] := Cells[Z][X];
            Cells[Y][X].Tag := Sub_007C0438(X, Y);
            Cells[Z][X] := nil;
            Break;
          end;
      end
      else if Y > MaxY then
        MaxY := Y;
      Inc(Y);
    until Y >= Height;
    if Cells[Height - 1][X] <> nil then MaxY := Height - 1;
  end;
  Member1061 := -1; Member1060 := -1; Member1067 := -1; Member1066 := -1;
end;

{ 0x7C2DBC }
function TXGameObjectsGrid.Sub_007C2DBC: Integer;
var
  Mid, Cnt, R, C, K: Integer;
  Found: Boolean;
begin
  if (Member1060 < 0) or (Member1066 < 0) then
  begin
    Mid := (MaxX + MinX + 1) div 2;
    Member1060 := 0;
    Member1066 := 0;
    for R := MaxY downto MinY do
    begin
      C := MaxX;
      Cnt := 0;
      while (C >= MinX) and (Cells[R][C] = nil) do Dec(C);
      while C >= MinX do
      begin
        if Cells[R][C] = nil then
        begin
          Found := False;
          for K := C - 1 downto MinX do
            if Cells[R][K] <> nil then
            begin
              if C - K > Member1060 then Member1060 := C - K;
              C := K;
              Found := True;
              Break;
            end;
          if not Found then Break;
        end;
        if Cells[R][C] <> nil then
          if C >= Mid then Inc(Cnt) else Dec(Cnt);
        Dec(C);
      end;
      if Abs(Cnt) > Member1066 then Member1066 := Abs(Cnt);
    end;
  end;
  Result := Member1060;
end;

{ 0x7C2EBC }
function TXGameObjectsGrid.Sub_007C2EBC: Integer;
var
  Mid, Cnt, R, C, K: Integer;
  Found: Boolean;
begin
  if (Member1061 < 0) or (Member1067 < 0) then
  begin
    Mid := (MaxY + MinY + 1) div 2;
    Member1061 := 0;
    Member1067 := 0;
    for R := MaxX downto MinX do
    begin
      C := MaxY;
      Cnt := 0;
      while (C >= MinY) and (Cells[C][R] = nil) do Dec(C);
      while C >= MinY do
      begin
        if Cells[C][R] = nil then
        begin
          Found := False;
          for K := C - 1 downto MinY do
            if Cells[K][R] <> nil then
            begin
              if C - K > Member1061 then Member1061 := C - K;
              Found := True;
              C := K;
              Break;
            end;
          if not Found then Break;
        end;
        if Cells[C][R] <> nil then
          if C >= Mid then Inc(Cnt) else Dec(Cnt);
        Dec(C);
      end;
      if Abs(Cnt) > Member1067 then Member1067 := Abs(Cnt);
    end;
  end;
  Result := Member1061;
end;

{ 0x7C2FBC }
function TXGameObjectsGrid.Sub_007C2FBC: Integer;
begin
  if Member1066 < 0 then
    Sub_007C2DBC;
  Sub_008CE250(Member1066 >= 0, '');
  Result := Member1066;
end;

{ 0x7C2FE0 }
function TXGameObjectsGrid.Sub_007C2FE0: Integer;
begin
  if Member1067 < 0 then
    Sub_007C2EBC;
  Sub_008CE250(Member1067 >= 0, '');
  Result := Member1067;
end;

{ 0x7C3004 }
procedure TXGameObjectsGrid.Sub_007C3004;
var
  X, Y, NX, NY: Integer;
begin
  if (MinX = 0) and (MinY = 0) and (MaxX + 1 = Columns) and (MaxY + 1 = Height) then
    Exit;
  if (MinX <> 0) or (MinY <> 0) then
  begin
    for X := MinX to MaxX do
      for Y := MinY to MaxY do
        if Cells[Y][X] <> nil then
        begin
          NX := X - MinX;
          NY := Y - MinY;
          Sub_008CE250(NX >= 0, '');
          Sub_008CE250(NY >= 0, '');
          Cells[NY][NX] := Cells[Y][X];
          Cells[Y][X] := nil;
          Cells[NY][NX].Tag := Sub_007C0438(NX, NY);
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

end.
