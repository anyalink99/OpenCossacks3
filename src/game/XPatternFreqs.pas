unit XPatternFreqs;

interface

uses OSWSerializer, OSWPersistentClasses;

type
  TXPatternFreq = class(TObject) // @size $14
  public
    PatternName: AnsiString; // @offset $04
    ResolvedPattern: TObject; // @offset $08
    Frequency: Single; // @offset $0C
    AccumulatedFrequency: Integer; // @offset $10
    constructor Create; virtual; // @addr $57767C @slot $00
    procedure LoadFromStruct(Node: TOSWParserStruct); virtual; // @addr $5776C0 @slot $04
    procedure SaveToStruct(Node: TOSWParserStruct); virtual; // @addr $577754 @slot $08
  end;

  TXPatternFreqs = class(TPersistentObjectList) // @size $1C
  public
    destructor Destroy; override; // @addr $5777A4
    function GetRandomPatternFreq: TXPatternFreq; // @unbound
    function GetPatternFreq(Index: Integer): TXPatternFreq; // @addr $5777D0
    function AddPatternFreq: TXPatternFreq; // @addr $5777F4
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $577814
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXBridgePatternFreq = class(TXPatternFreq) // @size $18
  public
    Size: Single; // @offset $14
    constructor Create; override; // @addr $577864 @slot $00
    destructor Destroy; override; // @addr $5778A0
    procedure LoadFromStruct(Node: TOSWParserStruct); override; // @addr $5778C8 @slot $04
    procedure SaveToStruct(Node: TOSWParserStruct); override; // @addr $577904 @slot $08
  end;

  TXBridgePatternFreqs = class(TPersistentObjectList) // @size $1C
  public
    function GetBridgePatternFreq(Index: Integer): TXBridgePatternFreq; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    destructor Destroy; override; // @addr $57793C
    function AddBridgePatternFreq: TXBridgePatternFreq; // @addr $577968
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $577988
  end;

implementation

{ @routine $57767C TXPatternFreq_Create }
constructor TXPatternFreq.Create;
begin
  PatternName := '';
  ResolvedPattern := nil;
  Frequency := 0;
  AccumulatedFrequency := 0;
end;
{ @end $57767C }

{ @routine $5776C0 TXPatternFreq_LoadFromStruct }
procedure TXPatternFreq.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    PatternName := Node.ReadAsString('Pattern', PatternName);
    Frequency := Node.ReadAsSingle('Frequency', Frequency);
  end;
end;
{ @end $5776C0 }

{ @routine $577754 TXPatternFreq_SaveToStruct }
procedure TXPatternFreq.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('Pattern', PatternName);
  Node.WriteAsSingle('Frequency', Frequency);
end;
{ @end $577754 }

{ @routine $5777A4 TXPatternFreqs_Destroy }
destructor TXPatternFreqs.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $5777A4 }

{ @routine $5777D0 TXPatternFreqs_GetPatternFreq }
function TXPatternFreqs.GetPatternFreq(Index: Integer): TXPatternFreq;
begin
  if (Index > -1) and (Index < Count) then Result := TXPatternFreq(Get(Index))
  else Result := nil;
end;
{ @end $5777D0 }

{ @routine $5777F4 TXPatternFreqs_AddPatternFreq }
function TXPatternFreqs.AddPatternFreq: TXPatternFreq;
begin
  Result := TXPatternFreq.Create;
  Add(Result);
end;
{ @end $5777F4 }

function TXPatternFreqs.GetRandomPatternFreq: TXPatternFreq;
var
  I, SelectedIdx: Integer;
  Selected, Total: Single;
begin
  if Count = 0 then
  begin
    Result := nil;
    Exit;
  end;
  Total := 0;
  for I := 0 to Count - 1 do Total := Total + GetPatternFreq(I).Frequency;
  if Total = 0 then
  begin
    Result := GetPatternFreq(0);
    Exit;
  end;
  Selected := Random * Total;
  Total := 0;
  SelectedIdx := Count - 1;
  for I := 0 to Count - 1 do
  begin
    Total := Total + GetPatternFreq(I).Frequency;
    if Total > Selected then
    begin
      SelectedIdx := I;
      Break;
    end;
  end;
  Result := GetPatternFreq(SelectedIdx);
end;


{ @routine $577814 TXPatternFreqs_LoadFromStruct }
procedure TXPatternFreqs.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXPatternFreq;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddPatternFreq;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;
{ @end $577814 }

procedure TXPatternFreqs.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetPatternFreq(I).SaveToStruct(Child);
    end;
end;

{ @routine $577864 TXBridgePatternFreq_Create }
constructor TXBridgePatternFreq.Create;
begin
  inherited Create;
  Size := 0;
end;
{ @end $577864 }

{ @routine $5778A0 TXBridgePatternFreq_Destroy }
destructor TXBridgePatternFreq.Destroy;
begin
  inherited Destroy;
end;
{ @end $5778A0 }

{ @routine $5778C8 TXBridgePatternFreq_LoadFromStruct }
procedure TXBridgePatternFreq.LoadFromStruct(Node: TOSWParserStruct);
begin
  inherited LoadFromStruct(Node);
  if Assigned(Node) then Size := Node.ReadAsSingle('Size', Size);
end;
{ @end $5778C8 }

{ @routine $577904 TXBridgePatternFreq_SaveToStruct }
procedure TXBridgePatternFreq.SaveToStruct(Node: TOSWParserStruct);
begin
  inherited SaveToStruct(Node);
  if Assigned(Node) then Node.WriteAsSingle('Size', Size);
end;
{ @end $577904 }

{ @routine $57793C TXBridgePatternFreqs_Destroy }
destructor TXBridgePatternFreqs.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $57793C }

function TXBridgePatternFreqs.GetBridgePatternFreq(Index: Integer): TXBridgePatternFreq;
begin
  if (Index > -1) and (Index < Count) then Result := TXBridgePatternFreq(Get(Index))
  else Result := nil;
end;

{ @routine $577968 TXBridgePatternFreqs_AddBridgePatternFreq }
function TXBridgePatternFreqs.AddBridgePatternFreq: TXBridgePatternFreq;
begin
  Result := TXBridgePatternFreq.Create;
  Add(Result);
end;
{ @end $577968 }

{ @routine $577988 TXBridgePatternFreqs_LoadFromStruct }
procedure TXBridgePatternFreqs.LoadFromStruct(Node: TOSWParserStruct);
var
  Item: TXBridgePatternFreq;
  I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddBridgePatternFreq;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;
{ @end $577988 }

procedure TXBridgePatternFreqs.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node <> nil then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetBridgePatternFreq(I).SaveToStruct(Child);
    end;
end;

// @unit-initialization $577A08
// @unit-finalization $5779D8
initialization
end.
