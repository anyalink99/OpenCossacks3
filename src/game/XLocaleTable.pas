unit XLocaleTable;

interface

uses XStateMachine, Classes, OSWPersistentClasses, OSWSerializer;

type

  TXLocaleTable = class(TObject) // @size $10
  public
    FValues: TXStateMachineStack; // @offset $04
    FileName: AnsiString; // @offset $08
    FID: AnsiString; // @offset $0C
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5DDA5C
    constructor Create; virtual; // @addr $5DD9D0 @slot $00
    destructor Destroy; override; // @addr $5DDA1C
    procedure Clear; // @addr $5DDA50
    function GetValueByKey(const Name: AnsiString): AnsiString; // @addr $5DDBE8
    procedure SaveToFile(const FileName: AnsiString); // @addr $5DDAC8
    procedure LoadFromCSVFile(const FileName: AnsiString; Append: Boolean); // @addr $5DDB20
    procedure SaveToCSVFile(const FileName: AnsiString; QuoteValues: Boolean); // @addr $5DDB8C
    procedure LoadFromTXTFile(const Path: AnsiString; Append: Boolean); // @addr $5DDC04
    procedure SaveToTXTFile(const Path: AnsiString); // @addr $5DDDB0
    function GetCount: Integer; // @unbound
    function IndexOfKey(const Key: AnsiString): Integer; // @unbound
    function GetKeyByIndex(Index: Integer): AnsiString; // @unbound
    procedure SetKeyByIndex(Index: Integer; const Key: AnsiString); // @unbound
    function GetValueByIndex(Index: Integer): AnsiString; // @unbound
    procedure SetValueByIndex(Index: Integer; const Value: AnsiString); // @unbound
    procedure SetValueByKey(const Key: AnsiString; const Value: AnsiString); // @unbound
    procedure Delete(Index: Integer); // @unbound
    procedure Swap(Index1, Index2: Integer); // @unbound
    procedure ReplaceFromTXTFile(const Path: AnsiString); // @unbound
    procedure ReplaceFromCSVFile(const FileName: AnsiString); // @unbound
    procedure ConvertToStat; // @unbound
    procedure WrapViaTable(Widths: TXLocaleTable); // @unbound
  end;

  TXLocaleTableList = class(TObject) // @size $14
  public
    FTables: TPersistentObjectList; // @offset $04
    FileName: AnsiString; // @offset $08
    FDefaultTable: TXLocaleTable; // @offset $0C
    FExpandIncludes: Boolean; // @offset $10
    procedure LoadFromTextFile(const FileName: AnsiString); // @addr $5DE590
    constructor Create; // @addr $5DDECC
    destructor Destroy; override; // @addr $5DDF24
    function Add: TXLocaleTable; overload; // @addr $5DDF5C
    procedure Delete(Index: Integer); // @addr $5DE0B0
    function Count: Integer; // @addr $5DE0BC
    procedure Clear; // @addr $5DE0C4
    function Get(Index: Integer): TXLocaleTable; overload; // @addr $5DE178
    function IndexOf(const Name: AnsiString): Integer; overload; // @addr $5DE0D0
    function IndexOfFile(const Name: AnsiString): Integer; // @addr $5DE124
    function ExecTags(const S: AnsiString): AnsiString; // @addr $5DE2D8
    function GetValues(Index: Integer; const Name: AnsiString; Expand: Boolean): AnsiString; overload; // @addr $5DE18C
    function Add(const ID, Path: AnsiString): TXLocaleTable; overload; // @addr $5DDFD0 @identity LoadTable
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $5DE5E8
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToTextFile(const FileName: AnsiString); // @unbound
    function Get(const ID: AnsiString): TXLocaleTable; overload; // @unbound
    function Remove(Table: TXLocaleTable): Integer; // @unbound
    function IndexOf(Table: TXLocaleTable): Integer; overload; // @unbound
    function Insert(Index: Integer): TXLocaleTable; // @unbound
    function IsValueContainsIncludes(const S: AnsiString): Boolean; // @unbound
    function OptimizeTables: Integer; // @unbound
    function GetValues(const ID, Name: AnsiString; Expand: Boolean): AnsiString; overload; // @addr $5DE22C @identity GetTableTextByID
  end;

implementation

uses XMisc, SysUtils, OSWRegExpr, OSWApplicationFileIO;

{ @routine $5DD9D0 TXLocaleTable_Create }
constructor TXLocaleTable.Create;
begin
  FValues := TXStateMachineStack.Create;
  FileName := '';
  FID := '';
end;
{ @end $5DD9D0 }

{ @routine $5DDA1C TXLocaleTable_Destroy }
destructor TXLocaleTable.Destroy;
begin
  Clear;
  FValues.Free;
  inherited Destroy;
end;
{ @end $5DDA1C }

{ @routine $5DDA50 TXLocaleTable_Clear }
procedure TXLocaleTable.Clear;
begin
  FValues.Clear;
end;
{ @end $5DDA50 }

{ @routine $5DDA5C TXLocaleTable_LoadFromFile }
procedure TXLocaleTable.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Clear;
  if FileStreamExists(FileName) then
  begin
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      FValues.LoadFromBinStream(Stream, nil);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $5DDA5C }

{ @routine $5DDAC8 TXLocaleTable_SaveToFile }
procedure TXLocaleTable.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := nil;
  try
    Stream := CreateFileStream(FileName, fmCreate, False);
    FValues.SaveToBinStream(Stream, nil);
  finally
    Stream.Free;
  end;
end;
{ @end $5DDAC8 }

procedure TXLocaleTable.ReplaceFromCSVFile(const FileName: AnsiString);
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

{ @routine $5DDB20 TXLocaleTable_LoadFromCSVFile }
procedure TXLocaleTable.LoadFromCSVFile(const FileName: AnsiString; Append: Boolean);
var
  Stream: TStream;
begin
  Stream := nil;
  if not Append then Clear;
  try
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    FValues.LoadFromCSVStream(Stream, Append);
  finally
    Stream.Free;
  end;
end;
{ @end $5DDB20 }

{ @routine $5DDB8C TXLocaleTable_SaveToCSVFile }
procedure TXLocaleTable.SaveToCSVFile(const FileName: AnsiString; QuoteValues: Boolean);
var
  Stream: TStream;
begin
  Stream := nil;
  try
    Stream := CreateFileStream(FileName, fmCreate, False);
    FValues.SaveToCSVStream(Stream, QuoteValues);
  finally
    Stream.Free;
  end;
end;
{ @end $5DDB8C }

function TXLocaleTable.GetCount: Integer;
begin
  Result := FValues.GetCount;
end;

{ @routine $5DDBE8 TXLocaleTable_GetValueByKey }
function TXLocaleTable.GetValueByKey(const Name: AnsiString): AnsiString;
begin
  Result := FValues.GetValueByName(Name);
end;
{ @end $5DDBE8 }

procedure TXLocaleTable.SetValueByKey(const Key: AnsiString; const Value: AnsiString);
begin
  FValues.SetValueByName(Key, Value);
end;

function TXLocaleTable.GetKeyByIndex(Index: Integer): AnsiString;
begin
  Result := FValues.GetNameByIndex(Index);
end;

procedure TXLocaleTable.SetKeyByIndex(Index: Integer; const Key: AnsiString);
begin
  FValues.SetNameByIndex(Index, Key);
end;

function TXLocaleTable.GetValueByIndex(Index: Integer): AnsiString;
begin
  Result := FValues.GetValueByIndex(Index);
end;

procedure TXLocaleTable.SetValueByIndex(Index: Integer; const Value: AnsiString);
begin
  FValues.SetValueByIndex(Index, Value);
end;

function TXLocaleTable.IndexOfKey(const Key: AnsiString): Integer;
begin
  Result := FValues.IndexOfName(Key);
end;

procedure TXLocaleTable.Delete(Index: Integer);
begin
  FValues.Delete(Index);
end;

procedure TXLocaleTable.Swap(Index1, Index2: Integer);
begin
  FValues.Swap(Index1, Index2);
end;

procedure TXLocaleTable.ReplaceFromTXTFile(const Path: AnsiString);
var
  Stream: TStream;
  Lines: TStringList;
  I, First, Index: Integer;
  Line, Trimmed, Name, Value: AnsiString;
begin
  try
    Stream := CreateFileStream(Path, fmOpenRead, False);
    Lines := TStringList.Create;
    Lines.LoadFromStream(Stream);
    I := 0;
    while I < Lines.Count do
    begin
      Line := Lines[I];
      Trimmed := Trim(Line);
      if (Length(Trimmed) = 0) or (Trimmed[1] <> '@') then Exit;
      Name := Copy(Trimmed, 2, Length(Trimmed));
      Inc(I);
      Value := '';
      First := I;
      while I < Lines.Count do
      begin
        Line := Lines[I];
        Trimmed := TrimLeft(Line);
        if (Length(Trimmed) > 0) and (Trimmed[1] = '@') then Break;
        if First = I then Value := Line
        else Value := Value + #13#10 + Line;
        Inc(I);
      end;
      Index := FValues.IndexOfName(Name);
      if Index >= 0 then FValues.SetValueByIndex(Index, Value);
    end;
  finally
    Stream.Free;
    Lines.Free;
  end;
end;

{ @routine $5DDC04 TXLocaleTable_LoadFromTXTFile }
procedure TXLocaleTable.LoadFromTXTFile(const Path: AnsiString; Append: Boolean);
var
  Stream: TStream;
  Lines: TStringList;
  I, First: Integer;
  Line, Trimmed, Name, Value: AnsiString;
begin
  if not Append then Clear;
  try
    Stream := CreateFileStream(Path, fmOpenRead, False);
    Lines := TStringList.Create;
    Lines.LoadFromStream(Stream);
    I := 0;
    while I < Lines.Count do
    begin
      Line := Lines[I];
      Trimmed := Trim(Line);
      if (Length(Trimmed) = 0) or (Trimmed[1] <> '@') then Exit;
      Name := Copy(Trimmed, 2, Length(Trimmed));
      Inc(I);
      Value := '';
      First := I;
      while I < Lines.Count do
      begin
        Line := Lines[I];
        Trimmed := TrimLeft(Line);
        if (Length(Trimmed) > 0) and (Trimmed[1] = '@') then Break;
        if First = I then Value := Line
        else Value := Value + #13#10 + Line;
        Inc(I);
      end;
      FValues.SetValueByName(Name, Value);
    end;
  finally
    Stream.Free;
    Lines.Free;
  end;
end;
{ @end $5DDC04 }

{ @routine $5DDDB0 TXLocaleTable_SaveToTXTFile }
procedure TXLocaleTable.SaveToTXTFile(const Path: AnsiString);
var
  Stream: TStream;
  Lines: TStringList;
  I: Integer;
begin
  Stream := nil;
  Lines := nil;
  try
    Stream := CreateFileStream(Path, fmCreate, False);
    Lines := TStringList.Create;
    for I := 0 to FValues.GetCount - 1 do
    begin
      Lines.Add(#9'@' + FValues.GetNameByIndex(I));
      Lines.Add(FValues.GetValueByIndex(I));
    end;
    Lines.SaveToStream(Stream);
  finally
    Stream.Free;
    Lines.Free;
  end;
end;
{ @end $5DDDB0 }

procedure TXLocaleTable.ConvertToStat;
begin
  FValues.ConvertToStat;
end;

procedure TXLocaleTable.WrapViaTable(Widths: TXLocaleTable);
begin
  FValues.WrapViaTable(Widths.FValues);
end;

{ @routine $5DDECC TXLocaleTableList_Create }
constructor TXLocaleTableList.Create;
begin
  inherited Create;
  FTables := TPersistentObjectList.Create;
  FileName := '';
  FDefaultTable := nil;
  FExpandIncludes := False;
end;
{ @end $5DDECC }

{ @routine $5DDF24 TXLocaleTableList_Destroy }
destructor TXLocaleTableList.Destroy;
begin
  Clear;
  FTables.Destroy;
  inherited Destroy;
end;
{ @end $5DDF24 }

{ @routine $5DDF5C TXLocaleTableList_Add }
function TXLocaleTableList.Add: TXLocaleTable;
begin
  Result := TXLocaleTable.Create;
  Result.FID := IntToStr(FTables.Count);
  Result.FileName := '';
  FTables.Add(Result);
end;
{ @end $5DDF5C }

{ @routine $5DDFD0 TXLocaleTableList_LoadTable }
function TXLocaleTableList.Add(const ID, Path: AnsiString): TXLocaleTable; // @identity LoadTable
begin
  Result := Add;
  Result.FID := ID;
  Result.FileName := Path;
  if FileStreamExists(Path) then
  begin
    if SameText(ExtFromFileName(Path), 'txt') then Result.LoadFromTXTFile(Path, False)
    else if SameText(ExtFromFileName(Path), 'csv') then Result.LoadFromCSVFile(Path, False)
    else Result.LoadFromFile(Path);
  end;
end;
{ @end $5DDFD0 }

{ @routine $5DE0B0 TXLocaleTableList_Delete }
procedure TXLocaleTableList.Delete(Index: Integer);
begin
  FTables.DeleteAndFree(Index);
end;
{ @end $5DE0B0 }

function TXLocaleTableList.Insert(Index: Integer): TXLocaleTable;
begin
  Result := TXLocaleTable.Create;
  Result.FID := IntToStr(FTables.Count);
  Result.FileName := '';
  FTables.Insert(Index, Result);
end;

function TXLocaleTableList.Remove(Table: TXLocaleTable): Integer;
begin
  Result := FTables.RemoveAndFree(Table);
end;

{ @routine $5DE0BC TXLocaleTableList_Count }
function TXLocaleTableList.Count: Integer;
begin
  Result := FTables.Count;
end;
{ @end $5DE0BC }

{ @routine $5DE0C4 TXLocaleTableList_Clear }
procedure TXLocaleTableList.Clear;
begin
  FTables.Clean;
end;
{ @end $5DE0C4 }

function TXLocaleTableList.IndexOf(Table: TXLocaleTable): Integer;
begin
  Result := FTables.IndexOf(Table);
end;

{ @routine $5DE0D0 TXLocaleTableList_IndexOf }
function TXLocaleTableList.IndexOf(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FTables.Count - 1 do
    with Get(I) do
      if SameText(Name, FID) then
      begin
        Result := I;
        Break;
      end;
end;
{ @end $5DE0D0 }

{ @routine $5DE124 TXLocaleTableList_IndexOfFile }
function TXLocaleTableList.IndexOfFile(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FTables.Count - 1 do
    with Get(I) do
      if SameText(Name, FileName) then
      begin
        Result := I;
        Break;
      end;
end;
{ @end $5DE124 }

{ @routine $5DE178 TXLocaleTableList_Get }
function TXLocaleTableList.Get(Index: Integer): TXLocaleTable;
begin
  Result := TXLocaleTable(FTables[Index]);
end;
{ @end $5DE178 }

function TXLocaleTableList.Get(const ID: AnsiString): TXLocaleTable;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FTables.Count - 1 do
    if SameText(ID, Get(I).FID) then
    begin
      Result := Get(I);
      Break;
    end;
end;

{ @routine $5DE18C TXLocaleTableList_GetValues }
function TXLocaleTableList.GetValues(Index: Integer; const Name: AnsiString; Expand: Boolean): AnsiString;
begin
  if (Index >= 0) and (Index < FTables.Count) then
  begin
    if Expand then Result := ExecTags(TXLocaleTable(FTables[Index]).GetValueByKey(Name))
    else Result := TXLocaleTable(FTables[Index]).GetValueByKey(Name);
  end
  else Result := '';
end;
{ @end $5DE18C }

{ @routine $5DE22C TXLocaleTableList_GetTableTextByID }
function TXLocaleTableList.GetValues(const ID, Name: AnsiString; Expand: Boolean): AnsiString; // @identity GetTableTextByID
var
  Index: Integer;
begin
  Index := IndexOf(ID);
  if (Index >= 0) and (Index < FTables.Count) then
  begin
    if Expand then Result := ExecTags(TXLocaleTable(FTables[Index]).GetValueByKey(Name))
    else Result := TXLocaleTable(FTables[Index]).GetValueByKey(Name);
  end
  else Result := '';
end;
{ @end $5DE22C }

function TXLocaleTableList.IsValueContainsIncludes(const S: AnsiString): Boolean;
var
  Includes: TRegExpr;
begin
  Includes := TRegExpr.Create;
  Includes.Expression := '%include\((.*?)\)%';
  Result := Includes.Exec(S);
  Includes.Free;
end;

{ @routine $5DE2D8 TXLocaleTableList_ExecTags }
function TXLocaleTableList.ExecTags(const S: AnsiString): AnsiString;
var
  Includes, Entries, Parts: TRegExpr;
  TableID, Name, Value, Replacement: AnsiString;
begin
  Result := S;
  if Result <> '' then
  begin
    Includes := TRegExpr.Create;
    Includes.Expression := '%include\((.*?)\)%';
    if Includes.Exec(Result) then
    begin
      Entries := TRegExpr.Create;
      Parts := TRegExpr.Create;
      repeat
        Replacement := '';
        Entries.Expression := '(.*?)(\,|$)';
        if Entries.Exec(Includes.Match[1]) then
          repeat
            Parts.Expression := '(.*?)(\;|$)';
            if Parts.Exec(Entries.Match[1]) then
            begin
              TableID := Parts.Match[1];
              if Parts.ExecNext then Name := Parts.Match[1]
              else
              begin
                Name := TableID;
                TableID := '';
              end;
              TableID := StringReplace(TableID, '"', '', [rfReplaceAll]);
              Name := StringReplace(Name, '"', '', [rfReplaceAll]);
              if (TableID = '') and Assigned(FDefaultTable) then Value := FDefaultTable.GetValueByKey(Name)
              else Value := GetValues(TableID, Name, False);
              Replacement := Replacement + Value;
            end;
          until not Entries.ExecNext;
        Replacement := ExecTags(Replacement);
        if Replacement <> '' then
          Result := StringReplace(Result, Includes.Match[0], Replacement, [rfReplaceAll]);
      until not Includes.ExecNext;
      Parts.Free;
      Entries.Free;
    end;
    Includes.Free;
  end;
end;
{ @end $5DE2D8 }

function TXLocaleTableList.OptimizeTables: Integer;
var
  I, J, K, N, First: Integer;
  Source, Target: TXLocaleTable;
  Key, Value, OtherValue, Include: AnsiString;
begin
  Result := 0;
  for I := 0 to FTables.Count - 1 do
  begin
    Source := Get(I);
    for J := 0 to Source.GetCount - 1 do
    begin
      Key := Source.GetKeyByIndex(J);
      Value := Source.GetValueByIndex(J);
      if (Key <> '') and (Value <> '') and not IsValueContainsIncludes(Value) then
      begin
        First := J + 1;
        for K := I to FTables.Count - 1 do
        begin
          Target := Get(K);
          for N := First to Target.GetCount - 1 do
          begin
            OtherValue := Target.GetValueByIndex(N);
            if SameText(OtherValue, Value) then
            begin
              Include := '%include(' + Source.FID + ';' + Key + ')%';
              Target.SetValueByIndex(N, Include);
              Result := Result + 1;
            end;
          end;
          First := 0;
        end;
      end;
    end;
  end;
end;

procedure TXLocaleTableList.SaveToTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(FileName);
    Parser.Destroy;
  end;
end;

{ @routine $5DE590 TXLocaleTableList_LoadFromTextFile }
procedure TXLocaleTableList.LoadFromTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(FileName);
    if Parser.GetSection(0) <> nil then FromParserStruct(Parser.GetSection(0));
    Parser.Destroy;
  end;
end;
{ @end $5DE590 }

{ @routine $5DE5E8 TXLocaleTableList_FromParserStruct }
procedure TXLocaleTableList.FromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
  Table: TXLocaleTable;
begin
  Clear;
  for I := 0 to Node.GetCount - 1 do
  begin
    Child := Node.GetChildByIndex(I);
    Table := Add;
    Table.FileName := Child.ReadAsString('FileName', '');
    Table.FID := Child.ReadAsString('ID', '');
    if FileStreamExists(Table.FileName) then Table.LoadFromFile(Table.FileName);
  end;
end;
{ @end $5DE5E8 }

procedure TXLocaleTableList.ToParserStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  Table: TXLocaleTable;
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

// @unit-initialization $5DE714
// @unit-finalization $5DE6E4
initialization
finalization
end.
