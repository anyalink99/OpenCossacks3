unit XLocaleTable;
{$I oc3.inc}

{ Port of the native unit XLocaleTable (0x005DD9D0..0x005DE714): the locale string tables of the game. A table keeps
  its key/value pairs in a TXStateMachineStack and reads/writes them in the stack's binary format, as 'key;value'
  CSV lines or as a text file of "@KEY" lines followed by the value lines. The table list loads several tables
  from a parser file (FileName/ID nodes) and expands %include(id;key,...)% tags. Translated from the game
  disassembly. All strings stay AnsiStrings with the bytes of the files: the text format is split exactly like the
  Delphi 7 TStrings.SetTextStr of the game (CR, LF or CRLF; a #0 byte ends the text) and written back with CRLF,
  without any code page or BOM handling. }

interface

uses
  Classes, SysUtils, OSWPersistentClasses, OSWSerializer, OSWApplicationFileIO, OSWRegExpr, XStateMachine,
  ValueReader;

type
  { native VMT 0x5DD8D8, InstanceSize $10 }
  TXLocaleTable = class(TObject)
  public
    FStateMachineStack: TXStateMachineStack;     { 04 key/value store }
    FFileName: AnsiString;                       { 08 }
    FID: AnsiString;                             { 0C }
    constructor Create;                                                    { 0x005DD9D0 }
    destructor Destroy; override;                                          { 0x005DDA1C }
    procedure Sub_005DDA50;                                                { 0x005DDA50 clear }
    procedure Sub_005DDA5C(const FileName: AnsiString);                    { 0x005DDA5C load binary }
    procedure Sub_005DDAC8(const FileName: AnsiString);                    { 0x005DDAC8 save binary }
    procedure Sub_005DDB20(const FileName: AnsiString; Append: Boolean);   { 0x005DDB20 load csv }
    procedure Sub_005DDB8C(const FileName: AnsiString; Quote: Boolean);    { 0x005DDB8C save csv }
    function Sub_005DDBE8(const Key: AnsiString): AnsiString;              { 0x005DDBE8 value of a key }
    procedure Sub_005DDC04(const FileName: AnsiString; Append: Boolean);   { 0x005DDC04 load text }
    procedure Sub_005DDDB0(const FileName: AnsiString);                    { 0x005DDDB0 save text }
  end;

  { native VMT 0x5DD97C, InstanceSize $14 }
  TXLocaleTableList = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 TXLocaleTable }
    FFileName: AnsiString;                       { 08 }
    FLocaleTable: TXLocaleTable;                 { 0C the main table (%include% without an ID) }
    FField10: Boolean;                           { 10 use tags }
    constructor Create;                                                    { 0x005DDECC }
    destructor Destroy; override;                                          { 0x005DDF24 }
    function Sub_005DDF5C: TXLocaleTable;                                  { 0x005DDF5C add an empty table }
    function Sub_005DDFD0(const ID, FileName: AnsiString): TXLocaleTable;  { 0x005DDFD0 add and load }
    procedure Sub_005DE0B0(Index: Integer);                                { 0x005DE0B0 delete }
    function Sub_005DE0BC: Integer;                                        { 0x005DE0BC count }
    procedure Sub_005DE0C4;                                                { 0x005DE0C4 clear }
    function Sub_005DE0D0(const ID: AnsiString): Integer;                  { 0x005DE0D0 index of an ID }
    function Sub_005DE124(const FileName: AnsiString): Integer;            { 0x005DE124 index of a file }
    function Sub_005DE178(Index: Integer): TXLocaleTable;                  { 0x005DE178 }
    function Sub_005DE18C(Index: Integer; const Key: AnsiString; UseTags: Boolean): AnsiString; { 0x005DE18C }
    function Sub_005DE22C(const ID, Key: AnsiString; UseTags: Boolean): AnsiString; { 0x005DE22C }
    function Sub_005DE2D8(const S: AnsiString): AnsiString;                { 0x005DE2D8 expand %include% }
    procedure Sub_005DE590(const FileName: AnsiString);                    { 0x005DE590 load list file }
    procedure Sub_005DE5E8(Node: TOSWParserStruct);                        { 0x005DE5E8 load list node }
    property Field10: Boolean read FField10 write FField10;
  end;

{ standalone forms used by the script units }
function Sub_005DDBE8(Table: TXLocaleTable; const Key: AnsiString): AnsiString;
function Sub_005DDFD0(List: TXLocaleTableList; const ID, FileName: AnsiString): TXLocaleTable;
procedure Sub_005DE0B0(List: TXLocaleTableList; Index: Integer);
function Sub_005DE0BC(List: TXLocaleTableList): Integer;
function Sub_005DE0D0(List: TXLocaleTableList; const ID: AnsiString): Integer;
function Sub_005DE124(List: TXLocaleTableList; const FileName: AnsiString): Integer;

implementation

{ Delphi 7 TStrings.SetTextStr: lines end at CR, LF or CRLF; a #0 byte ends the text }
procedure SplitText(const S: AnsiString; L: TStrings);
var
  P, Start, Stop: Integer;
begin
  L.Clear;
  P := 1;
  Stop := Length(S);
  while (P <= Stop) and (S[P] <> #0) do
  begin
    Start := P;
    while (P <= Stop) and not (S[P] in [#0, #10, #13]) do Inc(P);
    L.Add(Copy(S, Start, P - Start));
    if (P <= Stop) and (S[P] = #13) then Inc(P);
    if (P <= Stop) and (S[P] = #10) then Inc(P);
  end;
end;

{ Delphi 7 TStrings.LoadFromStream: the rest of the stream as raw bytes }
procedure LoadLines(Stream: TStream; L: TStrings);
var
  S: AnsiString;
  Size: Integer;
begin
  Size := Stream.Size - Stream.Position;
  SetLength(S, Size);
  if Size > 0 then Stream.Read(S[1], Size);
  SplitText(S, L);
end;

{ Delphi 7 TStrings.SaveToStream: every line followed by CRLF, raw bytes }
procedure SaveLines(Stream: TStream; L: TStrings);
var
  S: AnsiString;
  I: Integer;
begin
  S := '';
  for I := 0 to L.Count - 1 do
    S := S + AnsiString(L[I]) + #13#10;
  if S <> '' then Stream.WriteBuffer(S[1], Length(S));
end;

{ ---------------------------------------------------------------- TXLocaleTable }

constructor TXLocaleTable.Create;
begin
  inherited Create;
  FStateMachineStack := TXStateMachineStack.Create;
  FFileName := '';
  FID := '';
end;

destructor TXLocaleTable.Destroy;
begin
  Sub_005DDA50;
  FStateMachineStack.Free;
  inherited Destroy;
end;

procedure TXLocaleTable.Sub_005DDA50;
begin
  FStateMachineStack.Sub_00865314;
end;

procedure TXLocaleTable.Sub_005DDA5C(const FileName: AnsiString);
var
  S: TStream;
begin
  Sub_005DDA50;
  if not Sub_004C3618(FileName) then Exit;
  S := Sub_004C32FC(FileName, $20, False);
  try
    FStateMachineStack.Sub_00865A2C(S, nil);
  finally
    S.Free;
  end;
end;

procedure TXLocaleTable.Sub_005DDAC8(const FileName: AnsiString);
var
  S: TStream;
begin
  S := nil;
  try
    S := Sub_004C32FC(FileName, $FFFF, False);
    FStateMachineStack.Sub_008658DC(S, nil);
  finally
    S.Free;
  end;
end;

procedure TXLocaleTable.Sub_005DDB20(const FileName: AnsiString; Append: Boolean);
var
  S: TStream;
begin
  S := nil;
  if not Append then Sub_005DDA50;
  try
    S := Sub_004C32FC(FileName, $20, False);
    FStateMachineStack.Sub_00865CD8(S, Append);
  finally
    S.Free;
  end;
end;

procedure TXLocaleTable.Sub_005DDB8C(const FileName: AnsiString; Quote: Boolean);
var
  S: TStream;
begin
  S := nil;
  try
    S := Sub_004C32FC(FileName, $FFFF, False);
    FStateMachineStack.Sub_00865B5C(S, Quote);
  finally
    S.Free;
  end;
end;

function TXLocaleTable.Sub_005DDBE8(const Key: AnsiString): AnsiString;
begin
  Result := FStateMachineStack.Sub_008653E4(Key);
end;

procedure TXLocaleTable.Sub_005DDC04(const FileName: AnsiString; Append: Boolean);
var
  S: TStream;
  L: TStringList;
  I, First: Integer;
  Line, T, Key, Value: AnsiString;
begin
  if not Append then Sub_005DDA50;
  S := Sub_004C32FC(FileName, 0, False);
  L := TStringList.Create;
  try
    LoadLines(S, L);
    I := 0;
    while I < L.Count do
    begin
      Line := L[I];
      T := Trim(Line);
      if (Length(T) = 0) or (T[1] <> '@') then Exit;
      Key := Copy(T, 2, Length(T));
      Inc(I);
      Value := '';
      First := I;
      while I < L.Count do
      begin
        Line := L[I];
        T := TrimLeft(Line);
        if (Length(T) > 0) and (T[1] = '@') then Break;
        if I = First then
          Value := Line
        else
          Value := Value + #13#10 + Line;
        Inc(I);
      end;
      FStateMachineStack.Sub_00865458(Key, Value);
    end;
  finally
    S.Free;
    L.Free;
  end;
end;

procedure TXLocaleTable.Sub_005DDDB0(const FileName: AnsiString);
var
  S: TStream;
  L: TStringList;
  I: Integer;
begin
  S := nil;
  L := nil;
  try
    S := Sub_004C32FC(FileName, $FFFF, False);
    L := TStringList.Create;
    for I := 0 to FStateMachineStack.Sub_00865328 - 1 do
    begin
      L.Add(#9'@' + FStateMachineStack.Sub_00865374(I));
      L.Add(FStateMachineStack.Sub_008653AC(I));
    end;
    SaveLines(S, L);
  finally
    S.Free;
    L.Free;
  end;
end;

{ ---------------------------------------------------------------- TXLocaleTableList }

constructor TXLocaleTableList.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FFileName := '';
  FLocaleTable := nil;
  FField10 := False;
end;

destructor TXLocaleTableList.Destroy;
begin
  Sub_005DE0C4;
  FItems.Free;
  inherited Destroy;
end;

function TXLocaleTableList.Sub_005DDF5C: TXLocaleTable;
begin
  Result := TXLocaleTable.Create;
  Result.FID := IntToStr(FItems.FCount);
  Result.FFileName := '';
  FItems.Sub_0089DD90(Result);
end;

function TXLocaleTableList.Sub_005DDFD0(const ID, FileName: AnsiString): TXLocaleTable;
begin
  Result := Sub_005DDF5C;
  Result.FID := ID;
  Result.FFileName := FileName;
  if Sub_004C3618(FileName) then
  begin
    if SameText(Sub_008467EC(FileName), 'txt') then
      Result.Sub_005DDC04(FileName, False)
    else if SameText(Sub_008467EC(FileName), 'csv') then
      Result.Sub_005DDB20(FileName, False)
    else
      Result.Sub_005DDA5C(FileName);
  end;
end;

procedure TXLocaleTableList.Sub_005DE0B0(Index: Integer);
begin
  FItems.Sub_0089E128(Index);
end;

function TXLocaleTableList.Sub_005DE0BC: Integer;
begin
  Result := FItems.FCount;
end;

procedure TXLocaleTableList.Sub_005DE0C4;
begin
  FItems.Clean;
end;

function TXLocaleTableList.Sub_005DE0D0(const ID: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.FCount - 1 do
    if SameText(ID, Sub_005DE178(I).FID) then
    begin
      Result := I;
      Break;
    end;
end;

function TXLocaleTableList.Sub_005DE124(const FileName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.FCount - 1 do
    if SameText(FileName, Sub_005DE178(I).FFileName) then
    begin
      Result := I;
      Break;
    end;
end;

function TXLocaleTableList.Sub_005DE178(Index: Integer): TXLocaleTable;
begin
  Result := TXLocaleTable(FItems.Sub_0089DF30(Index));
end;

function TXLocaleTableList.Sub_005DE18C(Index: Integer; const Key: AnsiString; UseTags: Boolean): AnsiString;
begin
  if (Index >= 0) and (Index < FItems.FCount) then
  begin
    if UseTags then
      Result := Sub_005DE2D8(TXLocaleTable(FItems.Sub_0089DF30(Index)).Sub_005DDBE8(Key))
    else
      Result := TXLocaleTable(FItems.Sub_0089DF30(Index)).Sub_005DDBE8(Key);
  end
  else
    Result := '';
end;

function TXLocaleTableList.Sub_005DE22C(const ID, Key: AnsiString; UseTags: Boolean): AnsiString;
var
  I: Integer;
begin
  I := Sub_005DE0D0(ID);
  if (I >= 0) and (I < FItems.FCount) then
  begin
    if UseTags then
      Result := Sub_005DE2D8(TXLocaleTable(FItems.Sub_0089DF30(I)).Sub_005DDBE8(Key))
    else
      Result := TXLocaleTable(FItems.Sub_0089DF30(I)).Sub_005DDBE8(Key);
  end
  else
    Result := '';
end;

function TXLocaleTableList.Sub_005DE2D8(const S: AnsiString): AnsiString;
var
  R0, R1, R2: TRegExpr;
  A, B, T, Acc: AnsiString;
begin
  Result := S;
  if Result = '' then Exit;
  R0 := TRegExpr.Create;
  R0.Expression := '%include\((.*?)\)%';
  if R0.Exec(Result) then
  begin
    R1 := TRegExpr.Create;
    R2 := TRegExpr.Create;
    repeat
      Acc := '';
      R1.Expression := '(.*?)(\,|$)';
      if R1.Exec(R0.Match[1]) then
        repeat
          R2.Expression := '(.*?)(\;|$)';
          if R2.Exec(R1.Match[1]) then
          begin
            A := R2.Match[1];
            if R2.ExecNext then
              B := R2.Match[1]
            else
            begin
              B := A;
              A := '';
            end;
            A := StringReplace(A, '"', '', [rfReplaceAll]);
            B := StringReplace(B, '"', '', [rfReplaceAll]);
            if (A = '') and (FLocaleTable <> nil) then
              T := FLocaleTable.Sub_005DDBE8(B)
            else
              T := Sub_005DE22C(A, B, False);
            Acc := Acc + T;
          end;
        until not R1.ExecNext;
      Acc := Sub_005DE2D8(Acc);
      if Acc <> '' then
        Result := StringReplace(Result, R0.Match[0], Acc, [rfReplaceAll]);
    until not R0.ExecNext;
    R2.Free;
    R1.Free;
  end;
  R0.Free;
end;

procedure TXLocaleTableList.Sub_005DE590(const FileName: AnsiString);
var
  P: TOSWParserEx;
begin
  if not Sub_004C3618(FileName) then Exit;
  P := TOSWParserEx.Create;
  P.Sub_008990CC(FileName);
  if P.Sub_008990A4(0) <> nil then Sub_005DE5E8(P.Sub_008990A4(0));
  P.Free;
end;

procedure TXLocaleTableList.Sub_005DE5E8(Node: TOSWParserStruct);
var
  I: Integer;
  N: TOSWParserStruct;
  T: TXLocaleTable;
begin
  Sub_005DE0C4;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    N := Node.Sub_00895D5C(I);
    T := Sub_005DDF5C;
    T.FFileName := N.Sub_00896BAC('FileName', '');
    T.FID := N.Sub_00896BAC('ID', '');
    if Sub_004C3618(T.FFileName) then T.Sub_005DDA5C(T.FFileName);
  end;
end;

{ ---------------------------------------------------------------- standalone forms }

function Sub_005DDBE8(Table: TXLocaleTable; const Key: AnsiString): AnsiString;
begin
  Result := Table.Sub_005DDBE8(Key);
end;

function Sub_005DDFD0(List: TXLocaleTableList; const ID, FileName: AnsiString): TXLocaleTable;
begin
  Result := List.Sub_005DDFD0(ID, FileName);
end;

procedure Sub_005DE0B0(List: TXLocaleTableList; Index: Integer);
begin
  List.Sub_005DE0B0(Index);
end;

function Sub_005DE0BC(List: TXLocaleTableList): Integer;
begin
  Result := List.Sub_005DE0BC;
end;

function Sub_005DE0D0(List: TXLocaleTableList; const ID: AnsiString): Integer;
begin
  Result := List.Sub_005DE0D0(ID);
end;

function Sub_005DE124(List: TXLocaleTableList; const FileName: AnsiString): Integer;
begin
  Result := List.Sub_005DE124(FileName);
end;

end.
