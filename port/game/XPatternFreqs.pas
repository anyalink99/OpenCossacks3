unit XPatternFreqs;
{$I oc3.inc}

{ Pattern frequency lists of the map/castle generators (native unit XPatternFreqs, code 0x57767C..0x577A0F).
  TXPatternFreq (VMT 0x577420, InstanceSize $14), TXBridgePatternFreq (VMT 0x577574, $18), TXPatternFreqs
  (VMT 0x577498) and TXBridgePatternFreqs (VMT 0x5775E0) add no fields to TPersistentObjectList.
  Bodies from the game disassembly. }

interface

uses
  OSWPersistentClasses, OSWSerializer;

type
  TXPatternFreq = class(TObject)
  public
    FPattern: AnsiString;                       { 04 'Pattern' }
    FField08: Pointer;                          { 08 cleared in Create, not used in this unit }
    FFrequency: Single;                         { 0C 'Frequency' }
    FField10: Integer;                          { 10 cleared in Create, not used in this unit }
    constructor Create; virtual;                                  { slot 0, 0x57767C }
    procedure Sub_005776C0(Node: TOSWParserStruct); virtual;      { slot 1, load }
    procedure Sub_00577754(Node: TOSWParserStruct); virtual;      { slot 2, save }
    property FField0C: Single read FFrequency write FFrequency;   { s10c: alias used by XMapGenerator }
    property Pattern: AnsiString read FPattern write FPattern;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXBridgePatternFreq = class(TXPatternFreq)
  public
    FSize: Single;                              { 14 'Size' }
    constructor Create; override;                                 { 0x577864 }
    destructor Destroy; override;                                 { 0x5778A0 }
    procedure Sub_005776C0(Node: TOSWParserStruct); override;     { 0x5778C8 }
    procedure Sub_00577754(Node: TOSWParserStruct); override;     { 0x577904 }
    property Size: Single read FSize write FSize;
  end;

  TXPatternFreqs = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                 { 0x5777A4 }
    function Sub_005777D0(Index: Integer): TXPatternFreq;         { item or nil when out of range }
    function Sub_005777F4: TXPatternFreq;                         { add a new item }
    procedure Sub_00577814(Node: TOSWParserStruct);               { load: one item per child node }
  end;

  TXBridgePatternFreqs = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                 { 0x57793C }
    function Sub_00577968: TXBridgePatternFreq;                   { add a new item }
    procedure Sub_00577988(Node: TOSWParserStruct);               { load: one item per child node }
  end;

implementation

{ 0x57767C }
constructor TXPatternFreq.Create;
begin
  FPattern := '';
  FField08 := nil;
  FFrequency := 0;
  FField10 := 0;
end;

{ 0x5776C0 }
procedure TXPatternFreq.Sub_005776C0(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FPattern := Node.Sub_00896BAC('Pattern', FPattern);
    FFrequency := Node.Sub_00896B1C('Frequency', FFrequency);
  end;
end;

{ 0x577754 }
procedure TXPatternFreq.Sub_00577754(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('Pattern', FPattern);
    Node.Sub_0089713C('Frequency', FFrequency);
  end;
end;

{ 0x577864 }
constructor TXBridgePatternFreq.Create;
begin
  inherited Create;
  FSize := 0;
end;

{ 0x5778A0 }
destructor TXBridgePatternFreq.Destroy;
begin
  inherited Destroy;
end;

{ 0x5778C8 }
procedure TXBridgePatternFreq.Sub_005776C0(Node: TOSWParserStruct);
begin
  inherited Sub_005776C0(Node);
  if Node <> nil then
    FSize := Node.Sub_00896B1C('Size', FSize);
end;

{ 0x577904 }
procedure TXBridgePatternFreq.Sub_00577754(Node: TOSWParserStruct);
begin
  inherited Sub_00577754(Node);
  if Node <> nil then
    Node.Sub_0089713C('Size', FSize);
end;

{ 0x5777A4 }
destructor TXPatternFreqs.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x5777D0 }
function TXPatternFreqs.Sub_005777D0(Index: Integer): TXPatternFreq;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXPatternFreq(Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x5777F4 }
function TXPatternFreqs.Sub_005777F4: TXPatternFreq;
begin
  Result := TXPatternFreq.Create;
  Sub_0089DD90(Result);
end;

{ 0x577814 }
procedure TXPatternFreqs.Sub_00577814(Node: TOSWParserStruct);
var
  I, N: Integer;
begin
  if Node = nil then Exit;
  Clean;
  N := Node.Sub_008959B0;
  for I := 0 to N - 1 do
    Sub_005777F4.Sub_005776C0(Node.Sub_00895D5C(I));
end;

{ 0x57793C }
destructor TXBridgePatternFreqs.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x577968 }
function TXBridgePatternFreqs.Sub_00577968: TXBridgePatternFreq;
begin
  Result := TXBridgePatternFreq.Create;
  Sub_0089DD90(Result);
end;

{ 0x577988 }
procedure TXBridgePatternFreqs.Sub_00577988(Node: TOSWParserStruct);
var
  I, N: Integer;
begin
  if Node = nil then Exit;
  Clean;
  N := Node.Sub_008959B0;
  for I := 0 to N - 1 do
    Sub_00577968.Sub_005776C0(Node.Sub_00895D5C(I));
end;

end.
