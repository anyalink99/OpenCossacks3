unit XSoundLibrary;
{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}

interface

uses Classes, OSWSound;

type
  TXSoundLibraryItem = class;

  TXSoundLibrary = class(TOSWSoundLibrary) // @size $3C
  public
    FNameLibrary: AnsiString; // @offset $34
    FFileNameLibrary: AnsiString; // @offset $38
    constructor Create(AOwner: TComponent); override; // @addr $8618E8 @slot $2C
    destructor Destroy; override; // @addr $861930
    function GetSoundSample(Index: Integer): TOSWSoundSample; // @addr $8618DC
    procedure Clear; // @addr $861958
    function Count: Integer; // @addr $861964
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @addr $861970
    procedure LoadFromStream(Stream: TStream); // @addr $8619D0
  published
    property NameLibrary: AnsiString read FNameLibrary write FNameLibrary;
    property FileNameLibrary: AnsiString read FFileNameLibrary write FFileNameLibrary;
  end;

  TXSoundLibraryItem = class(TCollectionItem) // @size $10
  public
    FSoundLibrary: TXSoundLibrary; // @offset $0C
    constructor Create(Collection: TCollection); override; // @addr $861DAC @slot $1C
    destructor Destroy; override; // @addr $861DF4
    function GetNameLibrary: AnsiString; // @addr $861E94
    procedure SetNameLibrary(const Value: AnsiString); // @addr $861EAC
    function GetFileNameLibrary: AnsiString; // @addr $861ED0
    procedure SetFileNameLibrary(const Value: AnsiString); // @addr $861EE8
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @addr $861EC4
    procedure Assign(Source: TPersistent); override; // @addr $861E24 @slot $08
  published
    property NameLibrary: AnsiString read GetNameLibrary write SetNameLibrary;
    property FileNameLibrary: AnsiString read GetFileNameLibrary write SetFileNameLibrary;
    property SoundLibrary: TXSoundLibrary read FSoundLibrary write SetSoundLibrary;
  end;

  TXSoundLibraryCollection = class(TCollection) // @size $18
  public
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @addr $8620C0
    constructor Create; // @addr $861F28
    destructor Destroy; override; // @addr $861F64
    procedure Assign(Source: TPersistent); override; // @addr $861F8C @slot $08
    function GetItems(Index: Integer): TXSoundLibraryItem; // @addr $861F00
    procedure SetItems(Index: Integer; Value: TXSoundLibraryItem); // @unbound
    function FindItemID(ID: Integer): TXSoundLibraryItem; // @unbound
    function FindIndex(const Name: AnsiString): Integer; // @unbound
    procedure UnRequest; // @unbound
    function Add: TXSoundLibraryItem; // @addr $861F94
    function FindName(const Name: AnsiString): TXSoundLibraryItem; // @addr $862030
    procedure LoadFromStream(Stream: TStream); // @addr $862120
    procedure Unload; // @addr $86224C
  end;

implementation

uses SysUtils, OSWSerializer, XMisc, OSWApplicationFileIO;

{ @routine $8618DC TXSoundLibrary_GetSoundSample }
function TXSoundLibrary.GetSoundSample(Index: Integer): TOSWSoundSample;
begin
  Result := FSamples.GetItems(Index);
end;
{ @end $8618DC }

{ @routine $8618E8 TXSoundLibrary_Create }
constructor TXSoundLibrary.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FNameLibrary := '';
  FFileNameLibrary := '';
end;
{ @end $8618E8 }

{ @routine $861930 TXSoundLibrary_Destroy }
destructor TXSoundLibrary.Destroy;
begin
  inherited Destroy;
end;
{ @end $861930 }

{ @routine $861958 TXSoundLibrary_Clear }
procedure TXSoundLibrary.Clear;
begin
  FSamples.Clear;
end;
{ @end $861958 }

{ @routine $861964 TXSoundLibrary_Count }
function TXSoundLibrary.Count: Integer;
begin
  Result := FSamples.Count;
end;
{ @end $861964 }

{ @routine $861970 TXSoundLibrary_LoadFromFile }
procedure TXSoundLibrary.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    if Stream <> nil then
      try
        LoadFromStream(Stream);
      finally
        Stream.Free;
      end;
  end;
end;
{ @end $861970 }

{ @routine $8619D0 TXSoundLibrary_LoadFromStream }
procedure TXSoundLibrary.LoadFromStream(Stream: TStream);
var
  Value: AnsiString;
  Scalar: Single;
  Number: Integer;
  Flag: Boolean;
  I: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Sample: TOSWSoundSample;
  Name: AnsiString;
begin
  Clear;
  if Stream = nil then Exit;
  Value := '';
  Scalar := 0;
  Number := 0;
  Flag := False;
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
    begin
      Node := Parser.GetSection(I);
      if Node = nil then Continue;
      Sample := FSamples.Add;
      Name := '';
      if Node.DoAsString(Value, 'Name') then Name := Value;
      if Node.DoAsString(Value, 'Path') then
      begin
        Sample.FPath := Value;
        if FileStreamExists(Sample.FPath) then Sample.SetFileName(Sample.FPath);
      end;
      if Node.DoAsInteger(Number, 'DefSoundGroup') then Sample.FDefSoundGroup := Number;
      if Node.DoAsInteger(Number, 'DefPriority') then Sample.FDefPriority := Number;
      if Node.DoAsSingle(Scalar, 'DefVolume') then Sample.FDefVolume := Scalar;
      if Node.DoAsSingle(Scalar, 'DefMinDistance') then Sample.FDefMinDistance := Scalar;
      if Node.DoAsSingle(Scalar, 'DefMaxDistance') then Sample.FDefMaxDistance := Scalar;
      if Node.DoAsSingle(Scalar, 'DefInsideConeAngle') then Sample.FDefInsideConeAngle := Scalar;
      if Node.DoAsSingle(Scalar, 'DefOutsideConeAngle') then Sample.FDefOutsideConeAngle := Scalar;
      if Node.DoAsSingle(Scalar, 'DefConeOutsideVolume') then Sample.FDefConeOutsideVolume := Scalar;
      if Node.DoAsInteger(Number, 'DefNbLoops') then Sample.FDefNbLoops := Number;
      if Node.DoAsInteger(Number, 'DefFrequency') then Sample.FDefFrequency := Number;
      if Node.DoAsInteger(Number, 'DefRandomOffset') then Sample.SetDefRandomOffset(Number);
      if Node.DoAsBoolean(Flag, 'DefKillSndOutOfRad') then Sample.FDefKillSndOutOfRad := Flag;
      Sample.VolumeGroup := TOSWSoundVolumeGroup(GetEnumByName(cTOSWSoundVolumeGroup, Node.ReadAsString('VolumeGroup', ''), 0));
      Sample.FName := Name;
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $8619D0 }

procedure TXSoundLibrary.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    if Stream <> nil then
      try
        SaveToStream(Stream);
      finally
        Stream.Free;
      end;
  end;
end;

procedure TXSoundLibrary.SaveToStream(Stream: TStream);
var
  Value: AnsiString;
  Scalar: Single;
  Flag: Boolean;
  I, Number: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Sample: TOSWSoundSample;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  try
    for I := 0 to Count - 1 do
    begin
      Sample := GetSoundSample(I);
      Node := Parser.AddSection(nil, '', '', '');
      Value := Sample.FName;
      Node.DoAsString(Value, 'Name');
      Value := Sample.FPath;
      Node.DoAsString(Value, 'Path');
      Number := Sample.FDefSoundGroup;
      Node.DoAsInteger(Number, 'DefSoundGroup');
      Number := Sample.FDefPriority;
      Node.DoAsInteger(Number, 'DefPriority');
      Scalar := Sample.FDefVolume;
      Node.DoAsSingle(Scalar, 'DefVolume');
      Scalar := Sample.FDefMinDistance;
      Node.DoAsSingle(Scalar, 'DefMinDistance');
      Scalar := Sample.FDefMaxDistance;
      Node.DoAsSingle(Scalar, 'DefMaxDistance');
      Scalar := Sample.FDefInsideConeAngle;
      Node.DoAsSingle(Scalar, 'DefInsideConeAngle');
      Scalar := Sample.FDefOutsideConeAngle;
      Node.DoAsSingle(Scalar, 'DefOutsideConeAngle');
      Scalar := Sample.FDefConeOutsideVolume;
      Node.DoAsSingle(Scalar, 'DefConeOutsideVolume');
      Number := Sample.FDefNbLoops;
      Node.DoAsInteger(Number, 'DefNbLoops');
      Number := Sample.FDefFrequency;
      Node.DoAsInteger(Number, 'DefFrequency');
      Number := Sample.FDefRandomOffset;
      Node.DoAsInteger(Number, 'DefRandomOffset');
      Flag := Sample.FDefKillSndOutOfRad;
      Node.DoAsBoolean(Flag, 'DefKillSndOutOfRad');
      Node.WriteAsString('VolumeGroup', cTOSWSoundVolumeGroup[Sample.VolumeGroup]);
    end;
    Parser.SaveToStream(Stream);
  finally
    Parser.Free;
  end;
end;

{ @routine $861DAC TXSoundLibraryItem_Create }
constructor TXSoundLibraryItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FSoundLibrary := TXSoundLibrary.Create(nil);
end;
{ @end $861DAC }

{ @routine $861DF4 TXSoundLibraryItem_Destroy }
destructor TXSoundLibraryItem.Destroy;
begin
  FreeAndNil(FSoundLibrary);
  inherited Destroy;
end;
{ @end $861DF4 }

{ @routine $861E24 TXSoundLibraryItem_Assign }
procedure TXSoundLibraryItem.Assign(Source: TPersistent);
begin
  if Source is TXSoundLibraryItem then
  begin
    SetSoundLibrary(TXSoundLibraryItem(Source).FSoundLibrary);
    SetNameLibrary(TXSoundLibraryItem(Source).GetNameLibrary);
  end;
end;
{ @end $861E24 }

{ @routine $861E94 TXSoundLibraryItem_GetNameLibrary }
function TXSoundLibraryItem.GetNameLibrary: AnsiString;
begin
  Result := FSoundLibrary.FNameLibrary;
end;
{ @end $861E94 }

{ @routine $861EAC TXSoundLibraryItem_SetNameLibrary }
procedure TXSoundLibraryItem.SetNameLibrary(const Value: AnsiString);
begin
  FSoundLibrary.FNameLibrary := Value;
end;
{ @end $861EAC }

{ @routine $861EC4 TXSoundLibraryItem_SetSoundLibrary }
procedure TXSoundLibraryItem.SetSoundLibrary(Value: TXSoundLibrary);
begin
  FSoundLibrary.Assign(Value);
end;
{ @end $861EC4 }

{ @routine $861ED0 TXSoundLibraryItem_GetFileNameLibrary }
function TXSoundLibraryItem.GetFileNameLibrary: AnsiString;
begin
  Result := FSoundLibrary.FFileNameLibrary;
end;
{ @end $861ED0 }

{ @routine $861EE8 TXSoundLibraryItem_SetFileNameLibrary }
procedure TXSoundLibraryItem.SetFileNameLibrary(const Value: AnsiString);
begin
  FSoundLibrary.FFileNameLibrary := Value;
end;
{ @end $861EE8 }

procedure TXSoundLibraryCollection.SetItems(Index: Integer; Value: TXSoundLibraryItem);
begin
  if (Index >= 0) and (Index < Count) then inherited SetItem(Index, Value);
end;

{ @routine $861F00 TXSoundLibraryCollection_GetItems }
function TXSoundLibraryCollection.GetItems(Index: Integer): TXSoundLibraryItem;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXSoundLibraryItem(Items[Index])
  else
    Result := nil;
end;
{ @end $861F00 }

{ @routine $861F28 TXSoundLibraryCollection_Create }
constructor TXSoundLibraryCollection.Create;
begin
  inherited Create(TXSoundLibraryItem);
end;
{ @end $861F28 }

{ @routine $861F64 TXSoundLibraryCollection_Destroy }
destructor TXSoundLibraryCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $861F64 }

{ @routine $861F8C TXSoundLibraryCollection_Assign }
procedure TXSoundLibraryCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;
{ @end $861F8C }

{ @routine $861F94 TXSoundLibraryCollection_Add }
function TXSoundLibraryCollection.Add: TXSoundLibraryItem;
begin
  Result := inherited Add as TXSoundLibraryItem;
  Result.SetNameLibrary('SoundLibrary' + IntToStr(Count - 1));
end;
{ @end $861F94 }

function TXSoundLibraryCollection.FindItemID(ID: Integer): TXSoundLibraryItem;
begin
  Result := inherited FindItemID(ID) as TXSoundLibraryItem;
end;

{ @routine $862030 TXSoundLibraryCollection_FindName }
function TXSoundLibraryCollection.FindName(const Name: AnsiString): TXSoundLibraryItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).GetNameLibrary, Name) then
    begin
      Result := GetItems(I);
      Break;
    end;
end;
{ @end $862030 }

function TXSoundLibraryCollection.FindIndex(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).GetNameLibrary, Name) then
    begin
      Result := I;
      Break;
    end;
end;

{ @routine $8620C0 TXSoundLibraryCollection_LoadFromFile }
procedure TXSoundLibraryCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    if Stream <> nil then
      try
        LoadFromStream(Stream);
      finally
        Stream.Free;
      end;
  end;
end;
{ @end $8620C0 }

{ @routine $862120 TXSoundLibraryCollection_LoadFromStream }
procedure TXSoundLibraryCollection.LoadFromStream(Stream: TStream);
var
  Value: AnsiString;
  I: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Item: TXSoundLibraryItem;
begin
  Clear;
  if Stream = nil then Exit;
  Value := '';
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
    begin
      Node := Parser.GetSection(I);
      if Node = nil then Continue;
      Item := Add;
      if Node.DoAsString(Value, 'NameLibrary') then Item.SetNameLibrary(Value);
      if Node.DoAsString(Value, 'FileNameLibrary') then
      begin
        Item.SetFileNameLibrary(Value);
        Item.FSoundLibrary.LoadFromFile(Item.GetFileNameLibrary);
      end;
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $862120 }

procedure TXSoundLibraryCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    if Stream <> nil then
      try
        SaveToStream(Stream);
      finally
        Stream.Free;
      end;
  end;
end;

procedure TXSoundLibraryCollection.SaveToStream(Stream: TStream);
var
  Value: AnsiString;
  I: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  LibraryItem: TXSoundLibrary;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  try
    for I := 0 to Count - 1 do
    begin
      LibraryItem := GetItems(I).FSoundLibrary;
      Node := Parser.AddSection(nil, '', '', '');
      Value := LibraryItem.FNameLibrary;
      Node.DoAsString(Value, 'NameLibrary');
      Value := LibraryItem.FFileNameLibrary;
      Node.DoAsString(Value, 'FileNameLibrary');
    end;
    Parser.SaveToStream(Stream);
  finally
    Parser.Free;
  end;
end;

procedure TXSoundLibraryCollection.UnRequest;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do GetItems(I).FSoundLibrary.FSamples.UnRequest;
end;

{ @routine $86224C TXSoundLibraryCollection_Unload }
procedure TXSoundLibraryCollection.Unload;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do GetItems(I).FSoundLibrary.FSamples.ReloadSoundSamples;
end;
{ @end $86224C }

// @unit-initialization $8622AC
// @unit-finalization $86227C
initialization
end.
