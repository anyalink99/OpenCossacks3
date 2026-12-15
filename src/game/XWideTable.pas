unit XWideTable;

interface

uses Classes, OSWPersistentClasses, OSWSerializer;

type
  TXWideStackItem = record // @size $08
    Name: AnsiString; // @offset $00
    Value: WideString; // @offset $04
  end;

  TXWideStack = class(TObject) // @size $08
  public
    FItems: array of TXWideStackItem; // @offset $04
    procedure Clear; // @addr $5DE980
    constructor Create; virtual; // @addr $5DE91C @slot $00
    destructor Destroy; override; // @addr $5DE954
    function GetCount: Integer; // @addr $5DE994
    property Count: Integer read GetCount;
    function IndexOfName(const Name: AnsiString): Integer; // @addr $5DE9A4
    function GetValueByIndex(Index: Integer): WideString; // @addr $5DE9DC
    function GetValueByName(const Name: AnsiString): WideString; // @addr $5DEA18
    procedure Add(const Name: AnsiString; const Value: WideString); overload; // @addr $5DEA50
    procedure Add(const Line: WideString); overload; // @addr $5DEB28 @identity AddLine
    procedure LoadFromBinStream(Stream: TStream); // @addr $5DEC00
    procedure SaveToBinStream(Stream: TStream); // @unbound
    procedure SaveToCSVStream(Stream: TStream); // @unbound
    procedure LoadFromCSVStream(Stream: TStream; Append: Boolean); // @unbound
    procedure ReplaceFromCSVStream(Stream: TStream); // @unbound
    procedure Assign(Source: TXWideStack); // @unbound
    procedure Swap(Index1, Index2: Integer); // @unbound
    procedure Delete(Index: Integer); // @unbound
    procedure RemoveValue(const Name: WideString); // @unbound
    function GetNameByIndex(Index: Integer): AnsiString; // @unbound
    procedure SetNameByIndex(Index: Integer; const Name: AnsiString); // @unbound
    procedure SetValueByIndex(Index: Integer; const Value: WideString); // @unbound
    procedure SetValueByName(const Name: AnsiString; const Value: WideString); // @unbound
    procedure Replace(const Name: AnsiString; const Value: WideString); // @unbound
    function GetAsWideString(Index: Integer): WideString; // @unbound
  end;


type
  TXWideTable = class(TObject) // @size $18
  public
    FValues: TXWideStack; // @offset $04
    MinCharCode: Integer; // @offset $08
    MaxCharCode: Integer; // @offset $0C
    FileName: AnsiString; // @offset $10
    FID: AnsiString; // @offset $14
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5DED1C
    constructor Create; virtual; // @addr $5DEC7C @slot $00
    function GetValueByKey(const Name: AnsiString): WideString; // @addr $5DED98
    procedure Clear; // @addr $5DED10
    destructor Destroy; override; // @addr $5DECDC
    procedure GetWideCharacterRange; // @addr $5DEDB4
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToCSVFile(const FileName: AnsiString); // @unbound
    procedure LoadFromCSVFile(const FileName: AnsiString; Append: Boolean); // @unbound
    procedure ReplaceFromCSVFile(const FileName: AnsiString); // @unbound
    procedure WrapViaWideTable(Widths: TXWideTable); // @unbound
    function GetCount: Integer; // @unbound
    function IndexOfKey(const Key: AnsiString): Integer; // @unbound
    function GetKeyByIndex(Index: Integer): AnsiString; // @unbound
    procedure SetKeyByIndex(Index: Integer; const Key: AnsiString); // @unbound
    function GetValueByIndex(Index: Integer): WideString; // @unbound
    procedure SetValueByIndex(Index: Integer; const Value: WideString); // @unbound
    procedure SetValueByKey(const Key: AnsiString; const Value: WideString); // @unbound
    procedure Delete(Index: Integer); // @unbound
    procedure Swap(Index1, Index2: Integer); // @unbound
  end;

type
  TXWideTableList = class(TObject) // @size $0C
  public
    FItems: TPersistentObjectList; // @offset $04
    FileName: AnsiString; // @offset $08
    procedure LoadFromTextFile(const FileName: AnsiString); // @addr $5DF068
    constructor Create; // @addr $5DEE54
    function GetValues(Index: Integer; const Name: AnsiString): WideString; overload; // @addr $5DEFC0
    function GetValues(const ID, Name: AnsiString): WideString; overload; // @addr $5DF00C @identity GetTableTextByID
    procedure Clear; // @addr $5DEF4C
    destructor Destroy; override; // @addr $5DEEA0
    function Add: TXWideTable; // @addr $5DEED8
    function IndexOf(const Name: AnsiString): Integer; overload; // @addr $5DEF58
    function Get(Index: Integer): TXWideTable; // @addr $5DEFAC
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $5DF0C8
    procedure SaveToTextFile(const FileName: AnsiString); // @unbound
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    function Count: Integer; // @unbound
    function Insert(Index: Integer): TXWideTable; // @unbound
    procedure Delete(Index: Integer); // @unbound
    function Remove(Table: TXWideTable): Integer; // @unbound
    function IndexOf(Table: TXWideTable): Integer; overload; // @unbound
  end;

implementation

uses SysUtils, XMisc, XWideStrUtils, OSWApplicationFileIO, OSWUtils;

{ @routine $5DE91C TXWideStack_Create }
constructor TXWideStack.Create;
begin
  inherited Create;
end;
{ @end $5DE91C }

{ @routine $5DE954 TXWideStack_Destroy }
destructor TXWideStack.Destroy;
begin
  Clear;
  inherited Destroy;
end;
{ @end $5DE954 }

{ @routine $5DE980 TXWideStack_Clear }
procedure TXWideStack.Clear;
begin
  FItems := nil;
end;
{ @end $5DE980 }

{ @routine $5DE994 TXWideStack_GetCount }
function TXWideStack.GetCount: Integer;
begin
  Result := High(FItems) + 1;
end;
{ @end $5DE994 }

{ @routine $5DE9A4 TXWideStack_IndexOfName }
function TXWideStack.IndexOfName(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  for I := High(FItems) downto 0 do
    if SameText(FItems[I].Name, Name) then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;
{ @end $5DE9A4 }

procedure TXWideStack.Swap(Index1, Index2: Integer);
var
  Item: TXWideStackItem;
begin
  if (Index1 >= 0) and (Index1 < Count) and (Index2 >= 0) and (Index2 < Count) then
  begin
    Item := FItems[Index1];
    FItems[Index1] := FItems[Index2];
    FItems[Index2] := Item;
  end;
end;

function TXWideStack.GetNameByIndex(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < Count) then Result := FItems[Index].Name
  else Result := EmptyStr;
end;

{ @routine $5DE9DC TXWideStack_GetValueByIndex }
function TXWideStack.GetValueByIndex(Index: Integer): WideString;
begin
  if (Index >= 0) and (Index < Count) then Result := FItems[Index].Value
  else Result := EmptyWideStr;
end;
{ @end $5DE9DC }

{ @routine $5DEA18 TXWideStack_GetValueByName }
function TXWideStack.GetValueByName(const Name: AnsiString): WideString;
var
  Index: Integer;
begin
  Index := IndexOfName(Name);
  if Index >= 0 then Result := FItems[Index].Value
  else Result := EmptyWideStr;
end;
{ @end $5DEA18 }

procedure TXWideStack.RemoveValue(const Name: WideString);
var
  Index, I: Integer;
begin
  Index := IndexOfName(Name);
  if Index >= 0 then
  begin
    for I := Index to Count - 2 do
      FItems[I] := FItems[I + 1];
    SetLength(FItems, High(FItems));
  end;
end;

procedure TXWideStack.SetValueByIndex(Index: Integer; const Value: WideString);
begin
  if (Index >= 0) and (Index < Count) then FItems[Index].Value := Value;
end;

procedure TXWideStack.SetValueByName(const Name: AnsiString; const Value: WideString);
var
  Index: Integer;
begin
  Index := IndexOfName(Name);
  if Index >= 0 then FItems[Index].Value := Value
  else
  begin
    SetLength(FItems, High(FItems) + 2);
    FItems[High(FItems)].Name := Name;
    FItems[High(FItems)].Value := Value;
  end;
end;

procedure TXWideStack.SetNameByIndex(Index: Integer; const Name: AnsiString);
begin
  if (Index >= 0) and (Index < Count) then FItems[Index].Name := Name;
end;

procedure TXWideStack.Replace(const Name: AnsiString; const Value: WideString);
var
  Index: Integer;
begin
  if Length(Name) > 0 then
  begin
    Index := IndexOfName(Name);
    if Index >= 0 then FItems[Index].Value := Value;
  end;
end;

{ @routine $5DEA50 TXWideStack_Add }
procedure TXWideStack.Add(const Name: AnsiString; const Value: WideString);
var
  Index: Integer;
begin
  if Length(Name) > 0 then
  begin
    Index := IndexOfName(Name);
    if Index >= 0 then
    begin
      FItems[Index].Value := Value;
    end
    else
    begin
      SetLength(FItems, High(FItems) + 2);
      FItems[High(FItems)].Name := Name;
      FItems[High(FItems)].Value := Value;
    end;
  end
  else
  begin
    SetLength(FItems, High(FItems) + 2);
    FItems[High(FItems)].Name := Name;
    FItems[High(FItems)].Value := Value;
  end;
end;
{ @end $5DEA50 }

{ @routine $5DEB28 TXWideStack_AddLine }
procedure TXWideStack.Add(const Line: WideString); // @identity AddLine
var
  I: Integer;
begin
  I := WPos('=', Line);
  if I > 0 then Add(WCopy(Line, 1, I - 1), WCopy(Line, I + 1, Length(Line)))
  else Add(Line, EmptyWideStr);
end;
{ @end $5DEB28 }

procedure TXWideStack.Assign(Source: TXWideStack);
begin
  FItems := Source.FItems;
end;

procedure TXWideStack.Delete(Index: Integer);
var
  I: Integer;
begin
  if (Index >= 0) and (Index < Count) then
  begin
    for I := Index to Count - 2 do
      FItems[I] := FItems[I + 1];
    SetLength(FItems, High(FItems));
  end;
end;

function TXWideStack.GetAsWideString(Index: Integer): WideString;
begin
  if (Index >= 0) and (Index < Count) then
    Result := WideString(FItems[Index].Name) + '=' + FItems[Index].Value
  else Result := EmptyWideStr;
end;

procedure TXWideStack.SaveToBinStream(Stream: TStream);
var
  ItemCount, I: Integer;
  Line: WideString;
begin
  ItemCount := Count;
  Stream.Write(ItemCount, SizeOf(ItemCount));
  for I := 0 to Count - 1 do
  begin
    Line := GetAsWideString(I);
    SaveWStrStream(Stream, Line);
  end;
end;

{ @routine $5DEC00 TXWideStack_LoadFromBinStream }
procedure TXWideStack.LoadFromBinStream(Stream: TStream);
var
  ItemCount, I: Integer;
  Value: WideString;
begin
  Clear;
  Stream.Read(ItemCount, SizeOf(ItemCount));
  for I := 0 to ItemCount - 1 do
  begin
    Value := LoadWStrStream(Stream);
    Add(Value);
  end;
end;
{ @end $5DEC00 }

procedure TXWideStack.SaveToCSVStream(Stream: TStream);
var
  I: Integer;
  Key, Value, Line: WideString;
begin
  for I := 0 to Count - 1 do
  begin
    Value := WStringReplace(FItems[I].Value, #10#13, '@', [rfReplaceAll], False);
    Value := WStringReplace(Value, #13#10, '@', [rfReplaceAll], False);
    Value := WStringReplace(Value, '"', '""', [rfReplaceAll], False);
    Key := FItems[I].Name;
    Line := Key + ';"' + Value + '"';
    WriteCRLFWideString(Stream, Line);
  end;
end;

procedure TXWideStack.LoadFromCSVStream(Stream: TStream; Append: Boolean);
var
  Key, Value, Line: WideString;
  Start, Separator: Integer;
begin
  if not Append then Clear;
  while Stream.Position < Stream.Size do
  begin
    Line := ReadCRLFWideString(Stream);
    Key := EmptyWideStr;
    Value := EmptyWideStr;
    Start := 1;
    if (Length(Line) > 0) and (Line[1] = '"') then Start := 2;
    Separator := WPosEx(';', Line, Start);
    if Separator <= 0 then Continue;
    if (Separator > 1) and (Line[Separator - 1] = '"') then
      Key := WCopy(Line, Start, Separator - Start - 1)
    else
      Key := WCopy(Line, Start, Separator - Start);
    if Separator + 1 <= Length(Line) then
      Value := WCopy(Line, Separator + 1, Length(Line));
    if (Length(Key) >= 2) and (Key[1] = '"') then
    begin
      Key := WStringReplace(Key, '""', '"', [rfReplaceAll], False);
      Key := WCopy(Key, 2, Length(Key) - 2);
    end;
    if (Length(Value) >= 2) and (Value[1] = '"') then
    begin
      Value := WStringReplace(Value, '""', '"', [rfReplaceAll], False);
      Value := WCopy(Value, 2, Length(Value) - 2);
    end;
    Value := WStringReplace(Value, '@', #13#10, [rfReplaceAll], False);
    Add(AnsiString(Key), Value);
  end;
end;

procedure TXWideStack.ReplaceFromCSVStream(Stream: TStream);
var
  Key, Value, Line: WideString;
  Start, Separator: Integer;
begin
  while Stream.Position < Stream.Size do
  begin
    Line := ReadCRLFWideString(Stream);
    Key := EmptyWideStr;
    Value := EmptyWideStr;
    Start := 1;
    if (Length(Line) > 0) and (Line[1] = '"') then Start := 2;
    Separator := WPosEx(';', Line, Start);
    if Separator <= 0 then Continue;
    if (Separator > 1) and (Line[Separator - 1] = '"') then
      Key := WCopy(Line, Start, Separator - Start - 1)
    else
      Key := WCopy(Line, Start, Separator - Start);
    if Separator + 1 <= Length(Line) then
      Value := WCopy(Line, Separator + 1, Length(Line));
    if (Length(Key) >= 2) and (Key[1] = '"') then
    begin
      Key := WStringReplace(Key, '""', '"', [rfReplaceAll], False);
      Key := WCopy(Key, 2, Length(Key) - 2);
    end;
    if (Length(Value) >= 2) and (Value[1] = '"') then
    begin
      Value := WStringReplace(Value, '""', '"', [rfReplaceAll], False);
      Value := WCopy(Value, 2, Length(Value) - 2);
    end;
    Value := WStringReplace(Value, '@', #13#10, [rfReplaceAll], False);
    Replace(AnsiString(Key), Value);
  end;
end;

{ @routine $5DEC7C TXWideTable_Create }
constructor TXWideTable.Create;
begin
  inherited Create;
  FValues := TXWideStack.Create;
  MinCharCode := 0;
  MaxCharCode := 255;
  FileName := '';
  FID := '';
end;
{ @end $5DEC7C }

{ @routine $5DECDC TXWideTable_Destroy }
destructor TXWideTable.Destroy;
begin
  Clear;
  FValues.Free;
  inherited Destroy;
end;
{ @end $5DECDC }

{ @routine $5DED10 TXWideTable_Clear }
procedure TXWideTable.Clear;
begin
  FValues.Clear;
end;
{ @end $5DED10 }

{ @routine $5DED1C TXWideTable_LoadFromFile }
procedure TXWideTable.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := nil;
  Clear;
  if FileStreamExists(FileName) then
  begin
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      FValues.LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
  GetWideCharacterRange;
end;
{ @end $5DED1C }

procedure TXWideTable.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := nil;
  try
    Stream := CreateFileStream(FileName, fmCreate, False);
    FValues.SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXWideTable.ReplaceFromCSVFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := nil;
  try
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    FValues.ReplaceFromCSVStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXWideTable.LoadFromCSVFile(const FileName: AnsiString; Append: Boolean);
var
  Stream: TStream;
begin
  Stream := nil;
  if not Append then Clear;
  if FileStreamExists(FileName) then
  begin
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      FValues.LoadFromCSVStream(Stream, Append);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXWideTable.SaveToCSVFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := nil;
  try
    Stream := CreateFileStream(FileName, fmCreate, False);
    FValues.SaveToCSVStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXWideTable.WrapViaWideTable(Widths: TXWideTable);
var
  I, Width: Integer;
  Key, Value: WideString;
  UnreferencedWrapLocal: array[0..3] of Byte;
begin
  for I := GetCount downto 0 do
  begin
    Key := GetKeyByIndex(I);
    Value := GetValueByIndex(I);
    Width := StrToIntDef(AnsiString(Widths.GetValueByKey(AnsiString(Key))), -1);
    if Width > -1 then
    begin
      Value := WStringReplace(Value, ' '#13#10' ', ' ', [rfReplaceAll], False);
      Value := WStringReplace(Value, ' '#13#10, ' ', [rfReplaceAll], False);
      Value := WStringReplace(Value, #13#10' ', ' ', [rfReplaceAll], False);
      Value := WStringReplace(Value, #13#10, ' ', [rfReplaceAll], False);
      while WPosEx('  ', Value, 1) <> 0 do
        Value := WStringReplace(Value, '  ', ' ', [rfReplaceAll], False);
      if (Width > 0) and (Length(Value) > Width) then
        Value := WrapWideString(Value, Width);
      SetValueByIndex(I, Value);
    end;
  end;
end;

function TXWideTable.GetCount: Integer;
begin
  Result := FValues.Count;
end;

{ @routine $5DED98 TXWideTable_GetValueByKey }
function TXWideTable.GetValueByKey(const Name: AnsiString): WideString;
begin
  Result := FValues.GetValueByName(Name);
end;
{ @end $5DED98 }

procedure TXWideTable.SetValueByKey(const Key: AnsiString; const Value: WideString);
begin
  FValues.SetValueByName(Key, Value);
end;

function TXWideTable.GetKeyByIndex(Index: Integer): AnsiString;
begin
  Result := FValues.GetNameByIndex(Index);
end;

procedure TXWideTable.SetKeyByIndex(Index: Integer; const Key: AnsiString);
begin
  FValues.SetNameByIndex(Index, Key);
end;

function TXWideTable.GetValueByIndex(Index: Integer): WideString;
begin
  Result := FValues.GetValueByIndex(Index);
end;

procedure TXWideTable.SetValueByIndex(Index: Integer; const Value: WideString);
begin
  FValues.SetValueByIndex(Index, Value);
end;

function TXWideTable.IndexOfKey(const Key: AnsiString): Integer;
begin
  Result := FValues.IndexOfName(Key);
end;

procedure TXWideTable.Delete(Index: Integer);
begin
  FValues.Delete(Index);
end;

procedure TXWideTable.Swap(Index1, Index2: Integer);
begin
  FValues.Swap(Index1, Index2);
end;

{ @routine $5DEDB4 TXWideTable_GetWideCharacterRange }
procedure TXWideTable.GetWideCharacterRange;
var
  I, MinCode, MaxCode: Integer;
begin
  MinCharCode := MaxInt;
  MaxCharCode := -MaxInt;
  for I := 0 to FValues.Count - 1 do
  begin
    OSWUtils.GetWideCharacterRange(FValues.GetValueByIndex(I), MinCode, MaxCode);
    if MinCode < MinCharCode then MinCharCode := MinCode;
    if MaxCode > MaxCharCode then MaxCharCode := MaxCode;
  end;
end;
{ @end $5DEDB4 }

{ @routine $5DEE54 TXWideTableList_Create }
constructor TXWideTableList.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FileName := '';
end;
{ @end $5DEE54 }

{ @routine $5DEEA0 TXWideTableList_Destroy }
destructor TXWideTableList.Destroy;
begin
  Clear;
  FItems.Destroy;
  inherited Destroy;
end;
{ @end $5DEEA0 }

{ @routine $5DEED8 TXWideTableList_Add }
function TXWideTableList.Add: TXWideTable;
begin
  Result := TXWideTable.Create;
  Result.FID := IntToStr(FItems.Count);
  Result.FileName := '';
  FItems.Add(Result);
end;
{ @end $5DEED8 }

procedure TXWideTableList.Delete(Index: Integer);
begin
  FItems.DeleteAndFree(Index);
end;

function TXWideTableList.Insert(Index: Integer): TXWideTable;
begin
  Result := TXWideTable.Create;
  Result.FID := IntToStr(FItems.Count);
  Result.FileName := '';
  FItems.Insert(Index, Result);
end;

function TXWideTableList.Remove(Table: TXWideTable): Integer;
begin
  Result := FItems.RemoveAndFree(Table);
end;

function TXWideTableList.Count: Integer;
begin
  Result := FItems.Count;
end;

{ @routine $5DEF4C TXWideTableList_Clear }
procedure TXWideTableList.Clear;
begin
  FItems.Clean;
end;
{ @end $5DEF4C }

function TXWideTableList.IndexOf(Table: TXWideTable): Integer;
begin
  Result := FItems.IndexOf(Table);
end;

{ @routine $5DEF58 TXWideTableList_IndexOf }
function TXWideTableList.IndexOf(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    with Get(I) do
      if SameText(Name, FID) then
      begin
        Result := I;
        Break;
      end;
end;
{ @end $5DEF58 }

{ @routine $5DEFAC TXWideTableList_Get }
function TXWideTableList.Get(Index: Integer): TXWideTable;
begin
  Result := TXWideTable(FItems[Index]);
end;
{ @end $5DEFAC }

{ @routine $5DEFC0 TXWideTableList_GetValues }
function TXWideTableList.GetValues(Index: Integer; const Name: AnsiString): WideString;
begin
  if (Index >= 0) and (Index < FItems.Count) then Result := TXWideTable(FItems[Index]).GetValueByKey(Name)
  else Result := EmptyWideStr;
end;
{ @end $5DEFC0 }

{ @routine $5DF00C TXWideTableList_GetTableTextByID }
function TXWideTableList.GetValues(const ID, Name: AnsiString): WideString; // @identity GetTableTextByID
var
  Index: Integer;
begin
  Index := IndexOf(ID);
  if (Index >= 0) and (Index < FItems.Count) then Result := TXWideTable(FItems[Index]).GetValueByKey(Name)
  else Result := EmptyWideStr;
end;
{ @end $5DF00C }

procedure TXWideTableList.SaveToTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(FileName);
    Parser.Destroy;
    Self.FileName := FileName;
  end;
end;

{ @routine $5DF068 TXWideTableList_LoadFromTextFile }
procedure TXWideTableList.LoadFromTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(FileName);
    if Parser.GetSection(0) <> nil then FromParserStruct(Parser.GetSection(0));
    Parser.Destroy;
    Self.FileName := FileName;
  end;
end;
{ @end $5DF068 }

{ @routine $5DF0C8 TXWideTableList_FromParserStruct }
procedure TXWideTableList.FromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
  Table: TXWideTable;
begin
  Clear;
  for I := 0 to Node.GetCount - 1 do
  begin
    Child := Node.GetChildByIndex(I);
    Table := Add;
    Table.FileName := Child.ReadAsString('FileName', '');
    Table.FID := Child.ReadAsString('ID', '');
    Table.LoadFromFile(Table.FileName);
  end;
end;
{ @end $5DF0C8 }

procedure TXWideTableList.ToParserStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  Table: TXWideTable;
  I: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    Table := Get(I);
    Child.WriteAsString('FileName', Table.FileName);
    Child.WriteAsString('ID', Table.FID);
  end;
end;

// @unit-initialization $5DF1E8
// @unit-finalization $5DF1B8
initialization
finalization
end.
