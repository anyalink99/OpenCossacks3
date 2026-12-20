unit XSoundLibrary;
{$I oc3.inc}

{ Sound libraries of the resource (unit XSoundLibrary, 0x8618DC..0x8622B3): a TXSoundLibrary is a
  TOSWSoundLibrary loaded from a parser (text/binary) file of sample descriptions; TXSoundLibraryCollection holds
  the named libraries of the project. Written from the disassembly of the game image. }

interface

uses Classes, SysUtils, OSWSound;

type
  { VMT 0x8615C0, InstanceSize 0x3C }
  TXSoundLibrary = class(TOSWSoundLibrary)
  public
    FNameLibrary: String;                        { 34 }
    FFileNameLibrary: String;                    { 38 }
    constructor Create(AOwner: TComponent); override;                   { 0x8618E8 }
    destructor Destroy; override;                                       { 0x861930 }
    function Sub_008618DC(Index: Integer): TOSWSoundSample;             { sample by index }
    procedure Sub_00861958;                                             { clear the samples }
    function Sub_00861964: Integer;                                     { sample count }
    procedure Sub_00861970(const FileName: String);                     { load from file }
    procedure Sub_008619D0(Stream: TStream);                            { load from stream }
  published
    property NameLibrary: String read FNameLibrary write FNameLibrary;
    property FileNameLibrary: String read FFileNameLibrary write FFileNameLibrary;
  end;

  { VMT 0x8616E8 }
  TXSoundLibraryItem = class(TCollectionItem)
  public
    FSoundLibrary: TXSoundLibrary;               { 0C }
    function dep_00861E94: String;                                      { GetNameLibrary }
    procedure dep_00861EAC(Value: String);                              { SetNameLibrary }
    procedure dep_00861EC4(Value: TXSoundLibrary);                      { SetSoundLibrary }
    function dep_00861ED0: String;                                      { GetFileNameLibrary }
    procedure dep_00861EE8(Value: String);                              { SetFileNameLibrary }
  public
    constructor Create(Collection: TCollection); override;              { 0x861DAC }
    destructor Destroy; override;                                       { 0x861DF4 }
    procedure Assign(Source: TPersistent); override;                    { 0x861E24 }
  published
    property NameLibrary: String read dep_00861E94 write dep_00861EAC;
    property FileNameLibrary: String read dep_00861ED0 write dep_00861EE8;
    property SoundLibrary: TXSoundLibrary read FSoundLibrary write dep_00861EC4;
  end;

  TXSoundLibraryCollection = class(TCollection)
  public
    constructor Create;                                                 { 0x861F28 }
    destructor Destroy; override;                                       { 0x861F64 }
    procedure Assign(Source: TPersistent); override;                    { 0x861F8C }
    function Sub_00861F00(Index: Integer): TXSoundLibraryItem;          { item by index (range checked) }
    function Sub_00861F94: TXSoundLibraryItem;                          { add a new library }
    function Sub_00862030(const Name: AnsiString): TXSoundLibraryItem;  { library by name }
    procedure Sub_008620C0(const FileName: String);                     { load from file }
    procedure Sub_00862120(Stream: TStream);                            { load from stream }
    procedure Sub_0086224C;                                             { unload the samples of every library }
  end;

implementation

uses OSWApplicationFileIO, OSWSerializer;

{ TXSoundLibrary }

{ 0x8618E8 }
constructor TXSoundLibrary.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FNameLibrary := '';
  FFileNameLibrary := '';
end;

{ 0x861930 }
destructor TXSoundLibrary.Destroy;
begin
  inherited Destroy;
end;

{ 0x8618DC }
function TXSoundLibrary.Sub_008618DC(Index: Integer): TOSWSoundSample;
begin
  Result := Samples.Sub_00514CE0(Index);
end;

{ 0x861958 }
procedure TXSoundLibrary.Sub_00861958;
begin
  Samples.Clear;
end;

{ 0x861964 }
function TXSoundLibrary.Sub_00861964: Integer;
begin
  Result := Samples.Count;
end;

{ 0x861970 }
procedure TXSoundLibrary.Sub_00861970(const FileName: String);
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, fmShareDenyWrite, False);
    try
      Sub_008619D0(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x8619D0 (the parser is not protected by a try/finally in the game) }
procedure TXSoundLibrary.Sub_008619D0(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Sample: TOSWSoundSample;
  I: Integer;
  S, SampleName: String;
  IntValue: Integer;
  SingleValue: Single;
  BoolValue: Boolean;
begin
  IntValue := 0;
  SingleValue := 0;
  BoolValue := False;
  Sub_00861958;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  for I := 0 to Parser.Sub_0089909C - 1 do
  begin
    Node := Parser.Sub_008990A4(I);
    Sample := Samples.Sub_00514CF4;
    SampleName := '';
    if Node.Sub_00895F6C(S, 'Name') then
      SampleName := S;
    if Node.Sub_00895F6C(S, 'Path') then
    begin
      Sample.FPath := S;
      if Sub_004C3618(Sample.FPath) then
        Sample.Sub_00514ADC(Sample.FPath);
    end;
    if Node.Sub_00895E58(IntValue, 'DefSoundGroup') then
      Sample.FDefSoundGroup := IntValue;
    if Node.Sub_00895E58(IntValue, 'DefPriority') then
      Sample.FDefPriority := IntValue;
    if Node.Sub_00895F10(SingleValue, 'DefVolume') then
      Sample.FDefVolume := SingleValue;
    if Node.Sub_00895F10(SingleValue, 'DefMinDistance') then
      Sample.FDefMinDistance := SingleValue;
    if Node.Sub_00895F10(SingleValue, 'DefMaxDistance') then
      Sample.FDefMaxDistance := SingleValue;
    if Node.Sub_00895F10(SingleValue, 'DefInsideConeAngle') then
      Sample.FDefInsideConeAngle := SingleValue;
    if Node.Sub_00895F10(SingleValue, 'DefOutsideConeAngle') then
      Sample.FDefOutsideConeAngle := SingleValue;
    if Node.Sub_00895F10(SingleValue, 'DefConeOutsideVolume') then
      Sample.FDefConeOutsideVolume := SingleValue;
    if Node.Sub_00895E58(IntValue, 'DefNbLoops') then
      Sample.FDefNbLoops := IntValue;
    if Node.Sub_00895E58(IntValue, 'DefFrequency') then
      Sample.FDefFrequency := IntValue;
    if Node.Sub_00895E58(IntValue, 'DefRandomOffset') then
      Sample.dep_00514C24(IntValue);
    if Node.Sub_00895DFC(BoolValue, 'DefKillSndOutOfRad') then
      Sample.FDefKillSndOutOfRad := BoolValue;
    Sample.FVolumeGroup := TOSWSoundVolumeGroup(Sub_00895358(cOSWSoundVolumeGroupNames,
      Node.Sub_00896BAC('VolumeGroup', ''), 0));
    Sample.FName := SampleName;
  end;
  Parser.Free;
end;

{ TXSoundLibraryItem }

{ 0x861DAC }
constructor TXSoundLibraryItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FSoundLibrary := TXSoundLibrary.Create(nil);
end;

{ 0x861DF4 }
destructor TXSoundLibraryItem.Destroy;
begin
  FSoundLibrary.Free;
  inherited Destroy;
end;

{ 0x861E24 }
procedure TXSoundLibraryItem.Assign(Source: TPersistent);
begin
  if Source is TXSoundLibraryItem then
  begin
    dep_00861EC4(TXSoundLibraryItem(Source).FSoundLibrary);
    dep_00861EAC(TXSoundLibraryItem(Source).dep_00861E94);
  end;
end;

{ 0x861E94 }
function TXSoundLibraryItem.dep_00861E94: String;
begin
  Result := FSoundLibrary.FNameLibrary;
end;

{ 0x861EAC }
procedure TXSoundLibraryItem.dep_00861EAC(Value: String);
begin
  FSoundLibrary.FNameLibrary := Value;
end;

{ 0x861EC4 }
procedure TXSoundLibraryItem.dep_00861EC4(Value: TXSoundLibrary);
begin
  FSoundLibrary.Assign(Value);
end;

{ 0x861ED0 }
function TXSoundLibraryItem.dep_00861ED0: String;
begin
  Result := FSoundLibrary.FFileNameLibrary;
end;

{ 0x861EE8 }
procedure TXSoundLibraryItem.dep_00861EE8(Value: String);
begin
  FSoundLibrary.FFileNameLibrary := Value;
end;

{ TXSoundLibraryCollection }

{ 0x861F28 }
constructor TXSoundLibraryCollection.Create;
begin
  inherited Create(TXSoundLibraryItem);
end;

{ 0x861F64 }
destructor TXSoundLibraryCollection.Destroy;
begin
  inherited Destroy;
end;

{ 0x861F8C }
procedure TXSoundLibraryCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;

{ 0x861F00. PORT: out of range the game returns an uninitialised register; the port returns nil. }
function TXSoundLibraryCollection.Sub_00861F00(Index: Integer): TXSoundLibraryItem;
begin
  Result := nil;
  if (Index >= 0) and (Index < Count) then
    Result := TXSoundLibraryItem(Items[Index]);
end;

{ 0x861F94 }
function TXSoundLibraryCollection.Sub_00861F94: TXSoundLibraryItem;
begin
  Result := Add as TXSoundLibraryItem;
  Result.dep_00861EAC('SoundLibrary' + IntToStr(Count - 1));
end;

{ 0x862030 }
function TXSoundLibraryCollection.Sub_00862030(const Name: AnsiString): TXSoundLibraryItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_00861F00(I).dep_00861E94, Name) then
    begin
      Result := Sub_00861F00(I);
      Break;
    end;
end;

{ 0x8620C0 }
procedure TXSoundLibraryCollection.Sub_008620C0(const FileName: String);
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, fmShareDenyWrite, False);
    try
      Sub_00862120(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x862120 }
procedure TXSoundLibraryCollection.Sub_00862120(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Item: TXSoundLibraryItem;
  I: Integer;
  S: String;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  for I := 0 to Parser.Sub_0089909C - 1 do
  begin
    Node := Parser.Sub_008990A4(I);
    Item := Sub_00861F94;
    if Node.Sub_00895F6C(S, 'NameLibrary') then
      Item.dep_00861EAC(S);
    if Node.Sub_00895F6C(S, 'FileNameLibrary') then
    begin
      Item.dep_00861EE8(S);
      Item.FSoundLibrary.Sub_00861970(Item.dep_00861ED0);
    end;
  end;
  Parser.Free;
end;

{ 0x86224C }
procedure TXSoundLibraryCollection.Sub_0086224C;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    Sub_00861F00(I).FSoundLibrary.Samples.Sub_00514D60;
end;

end.
