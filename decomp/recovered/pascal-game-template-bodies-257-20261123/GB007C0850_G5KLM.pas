unit GB007C0850_G5KLM;

interface

uses
  Classes;

type
  { OSWMisc / OSWScene / XGameObject: the grid cells hold TXGameObject (a TComponent; the grid keeps the
    cell of each object in its Tag) }
  TOSWCadenceAbleComponent = class(TComponent)
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  end;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  end;

  TXGameObject = class(TOSWBaseSceneObject)
  public
    function dep_007C7E80: Integer;                     { grid priority }
  end;

  { XGameObjectsGrid.TXGridGameObjectMap }
  TXGridGameObjectMap = array of array of TXGameObject;

  TSmallCell = packed record
    Col, Row: SmallInt;
  end;

  { XGroup.TXGroup and the player chain whose rules decide whether the grid is rebuilt }
  TXGroup = class;

  TXPlayerRules = class(TObject)
  public
    function dep_00732D8C(AGroup: TXGroup): Boolean;
  end;

  TXPlayerControl = class(TObject)
  private
    F04: array[1..26] of Integer;
  public
    Rules: TXPlayerRules;                               { 6C }
  end;

  TXPlayerState = class(TObject)
  private
    F04: array[1..12] of Integer;
  public
    Control: TXPlayerControl;                           { 34 }
  end;

  TXPlayer = class(TObject)
  public
    State: TXPlayerState;                               { 04 }
  end;

  TXGroup = class(TObject)
  public
    function dep_007B049C: TXPlayer;                    { GetPlayer }
    function dep_007B1D58(Index: Integer): TXGameObject;
    function dep_007B1F4C: Integer;                     { GetCountGameObjects }
  end;

  { OSWPersistentClasses (GLScene PersistentClasses): TPersistentObject / TPersistentObjectList }
  TVirtualWriter = class;
  TVirtualReader = class;
  TVirtualWriterClass = class of TVirtualWriter;
  TVirtualReaderClass = class of TVirtualReader;

  TVirtualWriter = class(TObject)
  end;

  TVirtualReader = class(TObject)
  end;

  TPersistentObject = class(TPersistent)
  private
    FInterface: Pointer;
  public
    constructor Create; virtual; abstract;
    function CreateClone: TPersistentObject; virtual; abstract;
    class function FileSignature: string; virtual; abstract;
    class function FileVirtualWriter: TVirtualWriterClass; virtual; abstract;
    class function FileVirtualReader: TVirtualReaderClass; virtual; abstract;
    procedure WriteToFiler(Writer: TVirtualWriter); virtual; abstract;
    procedure ReadFromFiler(Reader: TVirtualReader); virtual; abstract;
    procedure SaveToStream(Stream: TStream; Writer: TVirtualWriterClass = nil); virtual; abstract;
    procedure LoadFromStream(Stream: TStream; Reader: TVirtualReaderClass = nil); virtual; abstract;
    procedure SaveToFile(const FileName: string; Writer: TVirtualWriterClass = nil); virtual; abstract;
    procedure LoadFromFile(const FileName: string; Reader: TVirtualReaderClass = nil); virtual; abstract;
    function SaveToString(Writer: TVirtualWriterClass = nil): string; virtual; abstract;
    procedure LoadFromString(const Data: string; Reader: TVirtualReaderClass = nil); virtual; abstract;
  end;

  TPointerObjectList = array[0..MaxInt shr 3] of TObject;
  PPointerObjectList = ^TPointerObjectList;

  TPersistentObjectList = class(TPersistentObject)
  private
    FList: PPointerObjectList;                          { 08 }
    FCount: Integer;                                    { 0C }
  protected
    procedure Error; virtual; abstract;
    procedure AfterObjectCreatedByReader(Sender: TObject); virtual; abstract;
  public
    function dep_0089E558(const Item: TObject): Integer; { Add }
    procedure dep_0089DEC0(Index1, Index2: Integer);    { Exchange }
    procedure Clear; virtual; abstract;
    property List: PPointerObjectList read FList;
    property Count: Integer read FCount;
  end;

  TDefragFlag = (dfVerticalHole, dfVerticalBalance, dfHorizontalHole, dfHorizontalBalance);
  TDefragFlags = set of TDefragFlag;

  { XGameObjectsGrid.TXGameObjectsGrid (VMT 007C03E0, 100 bytes) }
  TXGameObjectsGrid = class(TObject)
  private
    FMap: TXGridGameObjectMap;                          { 04 }
    FDirty: Boolean;                                    { 08 }
    FForceUpdate: Boolean;                              { 09 }
    FCount: Integer;                                    { 0C }
    FColumns: Integer;                                  { 10 }
    FColumnBound: Integer;                              { 14 }
    FRows: Integer;                                     { 18 }
    FRequestedMode: Byte;                               { 1C }
    FLayoutMode: Byte;                                  { 1D }
    FOwner: TXGroup;                                    { 20 }
    F24: Integer;
    FOnChange: TNotifyEvent;                            { 28 }
    F30: Integer;
    F34: Integer;
    F38: Boolean;
    FSortByPriority: Boolean;                           { 39 }
    FDefrag: TDefragFlags;                              { 3A }
    FMinColumn: Integer;                                { 3C }
    FMaxColumn: Integer;                                { 40 }
    FMaxRow: Integer;                                   { 44 }
    FMinRow: Integer;                                   { 48 }
    FChangedCol0: Integer;                              { 4C }
    FChangedRow0: Integer;                              { 50 }
    FChangedCol1: Integer;                              { 54 }
    FChangedRow1: Integer;                              { 58 }
    FItems: TPersistentObjectList;                      { 5C }
    function dep_007C21E8(Obj: TXGameObject): TSmallCell;   { FindCell }
    function dep_007C2238(Width: Integer): Integer;     { rows for a width }
    procedure dep_007C2328;
    procedure dep_007C2390;
    procedure dep_007C2430;
    procedure dep_007C2438;
    procedure dep_007C2844;
    procedure dep_007C29AC;
    procedure dep_007C2B00;
    procedure dep_007C2C54;
    procedure dep_007C3004;
  public
    procedure Rebuild(Kind: Byte; Width: Integer);
  end;

var
  dep_008FA5CC: Integer;                                { InvalidGridTag (-1) }
  dep_008FA5D0: Integer;                                { VisitedGridTag (-65538) }

function dep_007C0438(Col, Row: SmallInt): TSmallCell;  { GridCellPair }
procedure dep_008CE250(Condition: Boolean; const Msg: string);   { debug assertion }

implementation

function dep_007C0438(Col, Row: SmallInt): TSmallCell;
begin
  Result.Col := Col;
  Result.Row := Row;
end;

procedure dep_008CE250(Condition: Boolean; const Msg: string);
begin
end;

function TXGameObject.dep_007C7E80: Integer; begin Result := 0; end;
function TXPlayerRules.dep_00732D8C(AGroup: TXGroup): Boolean; begin Result := False; end;
function TXGroup.dep_007B049C: TXPlayer; begin Result := nil; end;
function TXGroup.dep_007B1D58(Index: Integer): TXGameObject; begin Result := nil; end;
function TXGroup.dep_007B1F4C: Integer; begin Result := 0; end;
function TPersistentObjectList.dep_0089E558(const Item: TObject): Integer; begin Result := 0; end;
procedure TPersistentObjectList.dep_0089DEC0(Index1, Index2: Integer); begin end;
function TXGameObjectsGrid.dep_007C21E8(Obj: TXGameObject): TSmallCell; begin Result.Col := 0; Result.Row := 0; end;
function TXGameObjectsGrid.dep_007C2238(Width: Integer): Integer; begin Result := 0; end;
procedure TXGameObjectsGrid.dep_007C2328; begin end;
procedure TXGameObjectsGrid.dep_007C2390; begin end;
procedure TXGameObjectsGrid.dep_007C2430; begin end;
procedure TXGameObjectsGrid.dep_007C2438; begin end;
procedure TXGameObjectsGrid.dep_007C2844; begin end;
procedure TXGameObjectsGrid.dep_007C29AC; begin end;
procedure TXGameObjectsGrid.dep_007C2B00; begin end;
procedure TXGameObjectsGrid.dep_007C2C54; begin end;
procedure TXGameObjectsGrid.dep_007C3004; begin end;

procedure TXGameObjectsGrid.Rebuild(Kind: Byte; Width: Integer);
var
  I, N, Count, Row, OldMaxCol: Integer;
  OldMap: TXGridGameObjectMap;
  Cell: TSmallCell;
  RowA, RowB: Integer;
  J, K, OldMaxRow, Priority: Integer;
  Obj: TXGameObject;
  Control: TXPlayerControl;

  { places Obj in the first free or lower-priority cell from Row on (accepted as
    _Unit317.sub_007C0574, GridPlacement91.Place) }
  procedure Place(var Row: Integer; Obj: TXGameObject; BothSides: Boolean);
  var
    Col: Integer;
    Other: TXGameObject;
    Priority: Integer;
    Saved: TSmallCell;
  begin
    dep_008CE250(True, '');
    if Obj.Tag <> dep_008FA5D0 then
    begin
      Priority := Obj.dep_007C7E80;
      Obj.Tag := dep_008FA5D0;
      Saved := dep_007C21E8(Obj);
      while True do
      begin
        if (Row < 0) or (Row >= FRows) then Exit;
        if (Row = 0) or BothSides then
        begin
          for Col := FColumnBound div 2 downto 0 do
          begin
            Other := FMap[Row][Col];
            if Other = Obj then Exit;
            if Other <> nil then
            begin
              if Other.dep_007C7E80 < Priority then
              begin
                FMap[Saved.Row][Saved.Col] := Other;
                Other.Tag := dep_008FA5CC;
                FMap[Row][Col] := Obj;
                Exit;
              end;
              if Other.dep_007C7E80 = Priority then Other.Tag := dep_008FA5D0;
            end;
            Other := FMap[Row][FColumnBound - 1 - Col];
            if Other = Obj then Exit;
            if Other <> nil then
            begin
              if Other.dep_007C7E80 < Priority then
              begin
                FMap[Saved.Row][Saved.Col] := Other;
                Other.Tag := dep_008FA5CC;
                FMap[Row][FColumnBound - 1 - Col] := Obj;
                Exit;
              end;
              if Other.dep_007C7E80 = Priority then Other.Tag := dep_008FA5D0;
            end;
          end;
        end
        else
        begin
          for Col := 0 to FColumnBound div 2 do
          begin
            Other := FMap[Row][Col];
            if Other = Obj then Exit;
            if Other <> nil then
            begin
              if Other.dep_007C7E80 < Priority then
              begin
                FMap[Saved.Row][Saved.Col] := Other;
                Other.Tag := dep_008FA5CC;
                FMap[Row][Col] := Obj;
                Exit;
              end;
              if Other.dep_007C7E80 = Priority then Other.Tag := dep_008FA5D0;
            end;
            Other := FMap[Row][FColumnBound - 1 - Col];
            if Other = Obj then Exit;
            if Other <> nil then
            begin
              if Other.dep_007C7E80 < Priority then
              begin
                FMap[Saved.Row][Saved.Col] := Other;
                Other.Tag := dep_008FA5CC;
                FMap[Row][FColumnBound - 1 - Col] := Obj;
                Exit;
              end;
              if Other.dep_007C7E80 = Priority then Other.Tag := dep_008FA5D0;
            end;
          end;
        end;
        Inc(Row);
      end;
    end;
  end;

begin
  Control := FOwner.dep_007B049C.State.Control;
  if not Control.Rules.dep_00732D8C(FOwner) then
    Exit;
  if FDefrag <> [] then
  begin
    if dfVerticalBalance in FDefrag then
      dep_007C2B00
    else if dfVerticalHole in FDefrag then
      dep_007C2C54;
    if dfHorizontalBalance in FDefrag then
      dep_007C29AC
    else if dfHorizontalHole in FDefrag then
      dep_007C2844;
    FDefrag := [];
    FForceUpdate := True;
    dep_007C3004;
    Exit;
  end;
  FForceUpdate := False;
  OldMap := FMap;
  OldMaxCol := FColumnBound - 1;
  OldMaxRow := FRows - 1;
  FMap := nil;
  FLayoutMode := Kind;
  if Width > FOwner.dep_007B1F4C then
    Width := FOwner.dep_007B1F4C;
  FColumnBound := Width;
  FRows := dep_007C2238(Width);
  SetLength(FMap, FRows, FColumnBound);
  FColumns := FColumnBound;
  FRequestedMode := FLayoutMode;
  FMinColumn := 0;
  FMinRow := 0;
  FMaxRow := FRows - 1;
  FMaxColumn := FColumnBound - 1;
  FChangedCol0 := -1;
  FChangedRow0 := -1;
  FChangedCol1 := -1;
  FChangedRow1 := -1;
  if FColumnBound <= 0 then
    Exit;
  case FLayoutMode of
    0: dep_007C2430;
    2: dep_007C2390;
    3: dep_007C2328;
    1: dep_007C2438;
    4: ;
  else
    dep_008CE250(False, '');
  end;
  FItems.Clear;
  { collect the objects that take part in the layout }
  for N := 0 to FOwner.dep_007B1F4C - 1 do
  begin
    Obj := FOwner.dep_007B1D58(N);
    Obj.Tag := dep_008FA5CC;
    if Obj.dep_007C7E80 > 0 then
      FItems.dep_0089E558(Obj);
  end;
  { remember the compacted cell each object had in the old map }
  Row := 0;
  for I := 0 to OldMaxRow do
  begin
    Count := 0;
    for J := 0 to OldMaxCol do
    begin
      if OldMap[I][J] = nil then
        Continue;
      OldMap[I][J].Tag := Integer(dep_007C0438(Count, Row));
      Inc(Count);
    end;
    if Count > 0 then
      Inc(Row);
  end;
  dep_008CE250(True, '');
  { move every object back to the cell it had before }
  Row := 0;
  for I := 0 to FRows - 1 do
  begin
    Count := 0;
    for J := 0 to FColumnBound - 1 do
    begin
      Obj := FMap[I][J];
      if (Obj = nil) or (Obj.Tag = dep_008FA5D0) then
        Continue;
      Cell := dep_007C0438(Count, Row);
      if Obj.Tag <> Integer(Cell) then
        for N := 0 to FOwner.dep_007B1F4C - 1 do
          if (FOwner.dep_007B1D58(N).Tag <> dep_008FA5D0) and (FOwner.dep_007B1D58(N).Tag = Integer(Cell)) then
          begin
            Obj := FOwner.dep_007B1D58(N);
            Break;
          end;
      if Obj <> FMap[I][J] then
      begin
        Cell := dep_007C21E8(Obj);
        FMap[Cell.Row][Cell.Col] := FMap[I][J];
        FMap[I][J] := Obj;
      end;
      Obj.Tag := dep_008FA5D0;
      Inc(Count);
    end;
    if Count > 0 then
      Inc(Row);
  end;
  if FSortByPriority then
  begin
    { sort the items by descending priority }
    for N := 0 to FItems.Count - 2 do
    begin
      Priority := TXGameObject(FItems.List^[N]).dep_007C7E80;
      for K := N + 1 to FItems.Count - 1 do
        if Priority < TXGameObject(FItems.List^[K]).dep_007C7E80 then
        begin
          Priority := TXGameObject(FItems.List^[K]).dep_007C7E80;
          FItems.dep_0089DEC0(N, K);
        end;
    end;
    RowA := 0;
    RowB := FRows div 2;
    for N := 0 to FItems.Count - 1 do
      TXGameObject(FItems.List^[N]).Tag := dep_008FA5CC;
    for N := 0 to FItems.Count - 1 do
    begin
      Obj := TXGameObject(FItems.List^[N]);
      if Obj.dep_007C7E80 >= 500 then
        Place(RowB, Obj, True)
      else
        Place(RowA, Obj, False);
    end;
  end;
  OldMap := nil;
  for I := 0 to FRows - 1 do
    for J := 0 to FColumnBound - 1 do
    begin
      Obj := FMap[I][J];
      if Obj = nil then
        Continue;
      Obj.Tag := Integer(dep_007C0438(J, I));
    end;
  FDirty := False;
  if Assigned(FOnChange) then
    FOnChange(Self);
  FItems.Clear;
end;

end.
