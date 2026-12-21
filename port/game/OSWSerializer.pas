unit OSWSerializer;
{$I oc3.inc}

{ The OSW text/binary parser (native unit OSWSerializer, IDR _Unit93): parser structs (a tree of name/value
  nodes), the parser document, reference parsers and the .osw text format reader/writer. Ported from this
  repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe.

  Native layouts (32-bit):
    TOSWParserRef     04 FileName  08 Key
    TOSWParserStruct  04 Parent  08 Parser  0C Children  10 Value  14 Name  18 Reference   (VMT 0x894E08)
    TOSWParserEx      04 Nodes  08 Compact (Boolean)  09 Writing (Boolean)  0C ErrorLine   (VMT 0x894EB4)
    TReferParser      04 Parser  08 URL
  The objects are never streamed as memory images; the binary format (magic 14 15 16 17, then per node
  LongInt length + bytes of name and value, LongInt child count) is written field by field.

  A node value of #0 (a one-character string holding NUL, the native constant) means "no value"; the key
  parameters of the Read*/Write* routines compare against that constant, as the game does. }

interface

uses
  Classes, SysUtils, StrUtils, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWConversions;

const
  cOSWNoValue = #0;

type
  TOSWParserEx = class;
  TOSWParserStruct = class;

  TVector2f = array[0..1] of Single;
  PAffineVector = ^TAffineVector;

  TOSWToken = record
    Name: AnsiString;
    Value: AnsiString;
    ReferenceFile: AnsiString;
    ReferenceName: AnsiString;
    Kind: Byte;               { 0 assignment, 2 empty/comment, 3 plain, 4 keyword, 5 reference }
  end;

  TOSWParserRef = class(TObject)
  public
    FFileName: AnsiString;                     { 04 }
    FKey: AnsiString;                          { 08 }
  end;

  TOSWParserStruct = class(TObject)
  public
    FParent: TOSWParserStruct;                 { 04 }
    FParser: TOSWParserEx;                     { 08 }
    FChildren: TPersistentObjectList;          { 0C }
    FValue: AnsiString;                        { 10 }
    FName: AnsiString;                         { 14 }
    FReference: TOSWParserRef;                 { 18 }
    constructor Create(AParent: TOSWParserStruct);
    destructor Destroy; override;
    function Sub_00895430(const Key: AnsiString): TOSWParserStruct;        { find or create a path }
    function Sub_0089554C: Boolean;                                         { value is '1' or 'true' }
    function Sub_00895594: Integer;                                         { value as integer (-1) }
    function Sub_008955A0: Single;                                          { value as real (-1) }
    function Sub_008955EC: WideString;                                      { value as hex-coded wide string }
    procedure Sub_008956F0(const Value: WideString);
    procedure Sub_00895774(Value: Boolean);
    procedure Sub_008957BC(Value: Integer);
    procedure Sub_0089580C(Value: Single);
    procedure Sub_00895878;                                                 { clear children and value }
    function Sub_008959B0: Integer;                                         { child count }
    procedure Sub_008959B8(Node: TOSWParserStruct);                         { attach child }
    procedure Sub_008959D8(Node: TOSWParserStruct);                         { detach child }
    function Sub_008959F8(const Key: AnsiString): TOSWParserStruct;        { find a dotted path }
    function Sub_00895B5C(const Key: AnsiString): TOSWParserStruct;        { find with [index] syntax }
    function Sub_00895D5C(Index: Integer): TOSWParserStruct;               { child by index }
    function Sub_00895D70: AnsiString;                                      { full dotted key }
    function Sub_00895DFC(var Output; const Key: AnsiString): Boolean;     { serialize Boolean }
    function Sub_00895E58(var Output; const Key: AnsiString): Boolean;     { serialize Integer }
    function Sub_00895EB4(var Output; const Key: AnsiString): Boolean;     { serialize Word }
    function Sub_00895F10(var Output; const Key: AnsiString): Boolean;     { serialize Single }
    function Sub_00895F6C(var Output; const Key: AnsiString): Boolean;     { serialize string }
    function Sub_00895FC8(var Output; const Key: AnsiString): Boolean;     { serialize Byte }
    function Sub_00896024(var Output; const Key: AnsiString; Convertor: TOSWConvertorClass): Boolean;
    function Sub_008960F4(Lines: TStrings; const Name: AnsiString; Prefix: Boolean): Boolean;
    function Sub_0089630C(var Value: AnsiString; const Name: AnsiString; Prefix: Boolean): Boolean;
    function Sub_00896550(var Value: TVector; const Name: AnsiString; Components: Byte): Boolean;
    function Sub_0089667C(var Value: TVector; const Name: AnsiString; Components: Byte): Boolean;
    function Sub_008967B4(const Name: AnsiString; Default: Boolean): Boolean;
    function Sub_00896844(const Name: AnsiString; Default: Byte): Byte;
    function Sub_008968D4(const Name: AnsiString; const Default: TVector; Components: Byte): TVector;
    function Sub_008969F8(const Name: AnsiString; Default: Double): Double;
    function Sub_00896A8C(const Name: AnsiString; Default: Integer): Integer;
    function Sub_00896B1C(const Name: AnsiString; Default: Single): Single;
    function Sub_00896BAC(const Name: AnsiString; const Default: AnsiString): AnsiString;
    function Sub_00896C48(const Name: AnsiString; const Default: WideString): WideString;
    function Sub_00896CD4(const Name: AnsiString; Default: PVector; Components: Byte): TVector overload;
    { same routine, the default passed as a value (Delphi passes const TVector by reference) }
    function Sub_00896CD4(const Name: AnsiString; const Default: TVector; Components: Byte): TVector; overload;
    function Sub_00896E00(const Name: AnsiString; Default: Word): Word;
    procedure Sub_00896E90(const Name: AnsiString; Value: Boolean);
    procedure Sub_00896F1C(const Name: AnsiString; const Value: TVector; Components: Byte);
    procedure Sub_00897028(const Name: AnsiString; Value: Double);
    procedure Sub_008970B0(const Name: AnsiString; Value: Integer);
    procedure Sub_0089713C(const Name: AnsiString; Value: Single);
    procedure Sub_008971C4(const Name, Value: AnsiString);
    procedure Sub_00897250(const Name: AnsiString; const Value: WideString);
    procedure Sub_008972DC(const Name: AnsiString; const Value: TVector; Components: Byte);
    procedure Sub_008973DC(const Name: AnsiString; Value: Word);
    procedure Sub_00897468(const Name: AnsiString; Value: LongWord);
    function Sub_008974F4(const Name: AnsiString; const Default: TAffineVector; Components: Byte): TAffineVector;
    procedure Sub_00897600(const Name: AnsiString; const Value: TAffineVector; Components: Byte);
    function Sub_008976E0(const Name: AnsiString; const Default: TVector2f): TVector2f;
    function Sub_008977B8(Value: PAffineVector; const Name: AnsiString; Components: Byte): Boolean;
    function Sub_008978C0(const Name: AnsiString; Lines: TStrings; StripPrefix: Boolean): Boolean;
    procedure Sub_008979F4(const Name: AnsiString; Values: TIntegerList);
    function Sub_00897A90(const Name: AnsiString; const Default: AnsiString; StripPrefix: Boolean): AnsiString;
    procedure Sub_00897B0C(const Name: AnsiString; Lines: TStrings; Prefix: Boolean);
    procedure Sub_00897C50(const Name, Value: AnsiString; Prefix: Boolean);
    procedure Sub_00897CC8(const Name: AnsiString; Values: TIntegerList);
    procedure Sub_00897D88;                                                 { detach from parent/parser }
    procedure Sub_00897DB8(const Name: AnsiString; Value, Default: Integer);
    procedure Sub_00897E44(const Name, Value: AnsiString; const Default: AnsiString);
    procedure Sub_00897EE8(const Name: AnsiString; Value, Default: Single);
    procedure Sub_00897F78(const Name: AnsiString; Value, Default: Boolean);
    procedure Sub_00898004(const Name: AnsiString; const Names: array of AnsiString; Value: Pointer; Size: Integer);
    procedure Sub_00898178(const Name: AnsiString; const Names: array of AnsiString; const Value; Size: Integer);
    procedure Sub_00898270(Source: TOSWParserStruct; ChildrenOnly: Boolean);   { copy from }
    function Sub_008982D4(Stream: TStream): Boolean;                         { write binary }
    function Sub_008983A4(Stream: TStream): Boolean;                         { read binary }
    function Sub_00898470: Integer;                                          { children capacity }
    function Sub_0089847C(const Key: AnsiString): Boolean;                  { path exists }
    function Sub_008984F0(const A: AnsiString; B: Integer): Integer;        { index of the child with value A }
    function Sub_0089857C: Boolean;                                          { has reference }
    function Sub_008985A0: AnsiString;                                       { reference key }
    procedure Sub_008985C8(const Text: AnsiString);
    function Sub_0089861C: AnsiString;                                       { reference file }
    procedure Sub_00898644(const Text: AnsiString);
    property Parent: TOSWParserStruct read FParent;
    property Parser: TOSWParserEx read FParser;
    property Children: TPersistentObjectList read FChildren;
    property Value: AnsiString read FValue write FValue;
    property Name: AnsiString read FName write FName;
    property Count: Integer read Sub_008959B0;
    property Items[Index: Integer]: TOSWParserStruct read Sub_00895D5C; default;
  end;

  TOSWParserEx = class(TObject)
  public
    FNodes: TPersistentObjectList;             { 04 }
    FCompact: Boolean;                         { 08 compact key encoding when writing text }
    FWriting: Boolean;                         { 09 }
    FPadding: Word;                            { 0A }
    FErrorLine: Integer;                       { 0C }
    constructor Create;
    destructor Destroy; override;
    procedure Sub_00898698;                                                  { clear }
    function Sub_0089909C: Integer;                                          { root count }
    function Sub_008990A4(Index: Integer): TOSWParserStruct;               { root by index (nil if out of range) }
    function Sub_008990CC(const FileName: AnsiString): Boolean;             { load file }
    function Sub_0089917C(Stream: TStream): Boolean;                         { load binary or text }
    function Sub_0089940C(const FileName: AnsiString): Boolean;             { save as text file }
    procedure Sub_00899740(Node: TOSWParserStruct; Stream: TStream; const Indent: AnsiString);
    function Sub_00899ADC(Stream: TStream): Boolean;                         { write text }
    procedure Sub_00899DAC(Node: TOSWParserStruct);                          { remove root }
    function Sub_00899DBC(Node: TOSWParserStruct; const Name, FileName, Key: AnsiString): TOSWParserStruct;
    function Sub_00899E8C(Stream: TStream): Boolean;                         { write binary }
    function Sub_00899EFC(Stream: TStream): Boolean;                         { read binary }
    function Sub_00899F88(const Key: AnsiString): TOSWParserStruct;        { find a path over the roots }
    property Count: Integer read Sub_0089909C;
    property Items[Index: Integer]: TOSWParserStruct read Sub_008990A4; default;
    property Writing: Boolean read FWriting write FWriting;
    property ErrorLine: Integer read FErrorLine;
  end;

  TReferParser = class(TObject)
  public
    FParser: TOSWParserEx;                     { 04 }
    FURL: AnsiString;                          { 08 }
    constructor Create(const AURL: AnsiString);
    destructor Destroy; override;
  end;

var
  ReferenceParsers: TPersistentObjectList;     { 0x8FB300 }
  ReferenceUsers: Integer;                     { 0x8FB304 }
  MultilineBuffer: TStringList;                { 0x905320 }

function Sub_00894FE8(const URL: AnsiString): TOSWParserEx;                { reference parser for a file }
procedure Sub_0089509C;                                                      { clear references }
procedure Sub_008950A8;                                                      { begin references }
procedure Sub_008950B0;                                                      { end references }
function Sub_008950D0(const Text: AnsiString; var Key, Value: AnsiString): Boolean;
function Sub_008951C4(const Text: AnsiString; var FileName, Key: AnsiString): Boolean;
function Sub_00895358(const Names: array of AnsiString; const Key: AnsiString; Default: Integer): Integer;
function Sub_00895398(const Names: array of AnsiString; Node: TOSWParserStruct; var Index: Integer): Boolean;
function Sub_008953E8(const Value: AnsiString): Boolean;
function Sub_008955C4(Value: AnsiChar): Byte;
procedure Sub_00895864(Node: TOSWParserStruct);
function Sub_00898788(Node: TOSWParserStruct): Boolean;                     { resolve references }
procedure Sub_00898844(const Line: AnsiString; var Token: TOSWToken);
function Sub_00898C28(const Name: AnsiString; Node: TOSWParserStruct; const FileName, Key: AnsiString): TOSWParserStruct;
function Sub_00898D6C(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean;
function Sub_00898F04(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean;
function Sub_008994D0(Node: TOSWParserStruct): AnsiString;
function Sub_008995F8(Node: TOSWParserStruct): AnsiString;

implementation

uses
  D7StrFloat,
  OSWApplicationFileIO, OSWUtils, OSWRegExpr, debug, D7FloatStr;

const
  BinaryMagic: array[0..3] of Byte = ($14, $15, $16, $17);   { 0x8FB2FC }

{ TPersistentObjectList access (OSWPersistentClasses): Add 0x89DD90, Get 0x89DF30, Remove 0x89E038,
  Clear = VMT slot $48, Clean = VMT slot $4C, FCount at +0C, FOwnsItems at +18. }

function ListCount(L: TPersistentObjectList): Integer; inline;
begin
  Result := L.Count;
end;

function ListGet(L: TPersistentObjectList; Index: Integer): Pointer; inline;
begin
  Result := L.Sub_0089DF30(Index);
end;

procedure ListAdd(L: TPersistentObjectList; Item: Pointer); inline;
begin
  L.Sub_0089DD90(Item);
end;

function ListRemove(L: TPersistentObjectList; Item: Pointer): Integer; inline;
begin
  Result := L.Sub_0089E038(Item);
end;

{ ---------------------------------------------------------------- references }

{ 0x894F34 }
constructor TReferParser.Create(const AURL: AnsiString);
begin
  inherited Create;
  FParser := TOSWParserEx.Create;
  FURL := AURL;
end;

{ 0x894FB8 }
destructor TReferParser.Destroy;
begin
  FParser.Free;
  inherited Destroy;
end;

{ 0x894FE8 }
function Sub_00894FE8(const URL: AnsiString): TOSWParserEx;
var
  I: Integer;
  Entry: TReferParser;
begin
  Result := nil;
  for I := 0 to ListCount(ReferenceParsers) - 1 do
    if SameText(TReferParser(ListGet(ReferenceParsers, I)).FURL, URL) then
    begin
      Result := TReferParser(ListGet(ReferenceParsers, I)).FParser;
      Break;
    end;
  if Result = nil then
  begin
    Entry := TReferParser.Create(URL);
    Entry.FParser.Sub_008990CC(URL);
    ListAdd(ReferenceParsers, Entry);
    Result := Entry.FParser;
  end;
end;

{ 0x89509C }
procedure Sub_0089509C;
begin
  ReferenceParsers.Clean;
end;

{ 0x8950A8 }
procedure Sub_008950A8;
begin
  Inc(ReferenceUsers);
end;

{ 0x8950B0 }
procedure Sub_008950B0;
begin
  if ReferenceUsers > 0 then
  begin
    Dec(ReferenceUsers);
    if ReferenceUsers = 0 then
      Sub_0089509C;
  end;
end;

{ 0x8950D0 }
function Sub_008950D0(const Text: AnsiString; var Key, Value: AnsiString): Boolean;
var
  N, I: Integer;
  T: AnsiString;
begin
  T := Trim(Text);
  N := Length(T);
  I := Pos('=', T);
  if I <> 0 then
  begin
    Value := Trim(Copy(T, I + 1, N - I));
    Key := Trim(Copy(T, 1, I - 1));
    Result := True;
  end
  else
    Result := False;
end;

{ 0x8951C4: refurl=...; refkey=... }
function Sub_008951C4(const Text: AnsiString; var FileName, Key: AnsiString): Boolean;
var
  RE: TRegExpr;
  A, B: AnsiString;
begin
  FileName := '';
  Key := '';
  Result := False;
  RE := TRegExpr.Create;
  RE.Expression := '(\w*)(\s|)=(\s|)([^;]*)';
  if RE.Exec(Text) then
    repeat
      if SameText(RE.Match[1], 'refurl') then
      begin
        if Sub_008950D0(RE.Match[0], A, B) then
        begin
          FileName := B;
          Result := True;
        end;
      end
      else if SameText(RE.Match[1], 'refkey') then
      begin
        if Sub_008950D0(RE.Match[0], A, B) then
        begin
          Key := B;
          Result := True;
        end;
      end;
    until not RE.ExecNext;
  RE.Free;
end;

{ 0x895358 }
function Sub_00895358(const Names: array of AnsiString; const Key: AnsiString; Default: Integer): Integer;
var
  I: Integer;
begin
  for I := High(Names) downto 0 do
    if SameText(Key, Names[I]) then
    begin
      Result := I;
      Exit;
    end;
  Result := Default;
end;

{ 0x895398 }
function Sub_00895398(const Names: array of AnsiString; Node: TOSWParserStruct; var Index: Integer): Boolean;
begin
  Result := False;
  if Node <> nil then
    if Node.Sub_0089554C then
    begin
      Index := -1;
      Index := Sub_00895358(Names, Node.FName, Index);
      if Index >= 0 then
        Result := True;
    end;
end;

{ 0x8953E8: '*' or digits only }
function Sub_008953E8(const Value: AnsiString): Boolean;
var
  I, N: Integer;
  P: PByte;
  Ch: Byte;
begin
  Result := False;
  N := Length(Value);
  if N <> 0 then
  begin
    I := 0;
    P := PByte(PAnsiChar(Value));
    if P^ = Ord('*') then
      Result := True
    else
    begin
      if I < N then
        repeat
          Ch := P^;
          if Ch > Ord('9') then Exit;
          if Ch < Ord('0') then Exit;
          Inc(P);
          Inc(I);
        until I >= N;
      Result := True;
    end;
  end;
end;

{ 0x8955C4 }
function Sub_008955C4(Value: AnsiChar): Byte;
begin
  case Value of
    '0'..'9': Result := Ord(Value) - Ord('0');
    'A'..'F': Result := Ord(Value) - (Ord('A') - 10);
    'a'..'f': Result := Ord(Value) - (Ord('a') - 10);
  else
    Result := 255;
  end;
end;

{ 0x895864 }
procedure Sub_00895864(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Node.FParent := nil;
    Node.FParser := nil;
    Node.Free;
  end;
end;

{ ---------------------------------------------------------------- TOSWParserStruct }

{ 0x8958C4 }
constructor TOSWParserStruct.Create(AParent: TOSWParserStruct);
begin
  inherited Create;
  FParent := AParent;
  FParser := nil;
  FReference := nil;
  if AParent <> nil then
    AParent.Sub_008959B8(Self);
  FName := '';
  FChildren := TPersistentObjectList.Create;
  FChildren.OwnsItems := False;
  FValue := cOSWNoValue;
end;

{ 0x895944 }
destructor TOSWParserStruct.Destroy;
begin
  if FParent <> nil then
    FParent.Sub_008959D8(Self)
  else if FParser <> nil then
    FParser.Sub_00899DAC(Self);
  FParent := nil;
  FParser := nil;
  Sub_00895878;
  FChildren.Free;
  if FReference <> nil then
    FreeAndNil(FReference);
  inherited Destroy;
end;

{ 0x895430 }
function TOSWParserStruct.Sub_00895430(const Key: AnsiString): TOSWParserStruct;
var
  Dot: Integer;
  Current: TOSWParserStruct;
  Part, Text: AnsiString;
begin
  Text := Trim(Key);
  if Text <> '*' then
  begin
    Current := Self;
    repeat
      Dot := Pos('.', Text);
      if Dot > 0 then
      begin
        Part := Copy(Text, 1, Dot - 1);
        Delete(Text, 1, Dot);
      end
      else
        Part := Text;
      Result := Current.Sub_008959F8(Part);
      if Result = nil then
      begin
        Result := TOSWParserStruct.Create(Current);
        Result.FName := Part;
      end;
      Current := Result;
    until Dot = 0;
  end
  else
  begin
    Result := TOSWParserStruct.Create(Self);
    Result.FName := '*';
  end;
end;

{ 0x89554C }
function TOSWParserStruct.Sub_0089554C: Boolean;
begin
  Result := (FValue = '1') or SameText(FValue, 'true');
end;

{ 0x895594 }
function TOSWParserStruct.Sub_00895594: Integer;
begin
  Result := D7StrToIntDef(FValue, -1);
end;

{ 0x8955A0 }
function TOSWParserStruct.Sub_008955A0: Single;
begin
  Result := OSWUtils.Sub_0089A5D4(FValue, -1);
end;

{ 0x8955EC }
function TOSWParserStruct.Sub_008955EC: WideString;
var
  I, A, B, C, D: Integer;
begin
  SetLength(Result, Length(FValue) div 4);
  for I := 1 to Length(Result) do
  begin
    A := Sub_008955C4(FValue[(I - 1) * 4 + 1]);
    B := Sub_008955C4(FValue[(I - 1) * 4 + 2]);
    C := Sub_008955C4(FValue[(I - 1) * 4 + 3]);
    D := Sub_008955C4(FValue[(I - 1) * 4 + 4]);
    if (A = 255) or (B = 255) or (C = 255) or (D = 255) then
    begin
      Result := WideString(FValue);
      Exit;
    end;
    Result[I] := WideChar((Word(C) shl 4) or Word(D) or (Word(B) shl 8) or (Word(A) shl 12));
  end;
end;

{ 0x8956F0 }
procedure TOSWParserStruct.Sub_008956F0(const Value: WideString);
var
  I: Integer;
begin
  FValue := '';
  for I := 1 to Length(Value) do
    FValue := FValue + IntToHex(Ord(Value[I]), 4);
end;

{ 0x895774 }
procedure TOSWParserStruct.Sub_00895774(Value: Boolean);
begin
  if Value then
    FValue := 'true'
  else
    FValue := 'false';
end;

{ 0x8957BC }
procedure TOSWParserStruct.Sub_008957BC(Value: Integer);
begin
  FValue := IntToStr(Value);
end;

{ 0x89580C }
procedure TOSWParserStruct.Sub_0089580C(Value: Single);
begin
  FValue := D7FloatToStr(Value);   { the original widens to Extended (FPC's Single overload prints 9 digits) }
end;

{ 0x895878: children are freed detached (the list is cleared afterwards) }
procedure TOSWParserStruct.Sub_00895878;
var
  I, N: Integer;
begin
  N := ListCount(FChildren);
  for I := 0 to N - 1 do
    Sub_00895864(Sub_00895D5C(I));
  FChildren.Clear;
  FValue := cOSWNoValue;
end;

{ 0x8959B0 }
function TOSWParserStruct.Sub_008959B0: Integer;
begin
  Result := ListCount(FChildren);
end;

{ 0x8959B8 }
procedure TOSWParserStruct.Sub_008959B8(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    ListAdd(FChildren, Node);
    Node.FParser := FParser;
  end;
end;

{ 0x8959D8 }
procedure TOSWParserStruct.Sub_008959D8(Node: TOSWParserStruct);
begin
  if Node <> nil then
    if ListRemove(FChildren, Node) >= 0 then
      Node.FParent := nil;
end;

{ 0x8959F8 }
function TOSWParserStruct.Sub_008959F8(const Key: AnsiString): TOSWParserStruct;
var
  I, Dot, N: Integer;
  Head, Text: AnsiString;
begin
  Text := Key;
  N := Length(Text);
  if (N > 1) and ((Text[1] in [#9, ' ']) or (Text[N] in [#9, ' '])) then
  begin
    Text := Trim(Text);
    N := Length(Text);
  end;
  Dot := Pos('.', Text);
  if Dot > 0 then
    Head := Copy(Text, 1, Dot - 1)
  else
    Head := Text;
  for I := 0 to ListCount(FChildren) - 1 do
  begin
    Result := TOSWParserStruct(ListGet(FChildren, I));
    if SameText(Result.FName, Head) then
    begin
      if Dot <> 0 then
        Result := Result.Sub_008959F8(Copy(Text, Dot + 1, N));
      Exit;
    end;
  end;
  Result := nil;
end;

{ 0x895B5C }
function TOSWParserStruct.Sub_00895B5C(const Key: AnsiString): TOSWParserStruct;
var
  Dot, N, Bracket, I: Integer;
  Head, Text, Base, Extra: AnsiString;
begin
  Result := nil;
  Text := Key;
  N := Length(Text);
  if (N > 1) and ((Text[1] in [#9, ' ']) or (Text[N] in [#9, ' '])) then
  begin
    Text := Trim(Text);
    N := Length(Text);
  end;
  Dot := Pos('.', Text);
  if Dot > 0 then
    Head := Copy(Text, 1, Dot - 1)
  else
    Head := Text;
  if OSWUtils.Sub_0089AF80(Head, '[') and OSWUtils.Sub_0089AF80(Head, ']') then
  begin
    Bracket := OSWUtils.Sub_0089B208(Head, Base, Extra);
    Head := Base;
    if (Head = '') and (Bracket >= 0) and (Bracket < ListCount(FChildren)) then
      Result := TOSWParserStruct(ListGet(FChildren, Bracket));
  end
  else
    Bracket := -1;
  if Result = nil then
    for I := 0 to ListCount(FChildren) - 1 do
      if SameText(TOSWParserStruct(ListGet(FChildren, I)).FName, Head) then
      begin
        Result := TOSWParserStruct(ListGet(FChildren, I));
        if (Bracket >= 0) and (Bracket < ListCount(Result.FChildren)) then
          Result := TOSWParserStruct(ListGet(Result.FChildren, Bracket));
        if Dot <> 0 then
          Result := Result.Sub_00895B5C(Copy(Text, Dot + 1, N));
        Break;
      end;
end;

{ 0x895D5C }
function TOSWParserStruct.Sub_00895D5C(Index: Integer): TOSWParserStruct;
begin
  Result := TOSWParserStruct(ListGet(FChildren, Index));
end;

{ 0x895D70 }
function TOSWParserStruct.Sub_00895D70: AnsiString;
begin
  Result := '';
  if FParent <> nil then
  begin
    if FParent.FParent <> nil then
      Result := FParent.Sub_00895D70 + '.' + FName
    else
      Result := FName;
  end;
end;

{ 0x895DFC }
function TOSWParserStruct.Sub_00895DFC(var Output; const Key: AnsiString): Boolean;
begin
  Result := Sub_00896024(Output, Key, TOSWDC_Boolean);
end;

{ 0x895E58 }
function TOSWParserStruct.Sub_00895E58(var Output; const Key: AnsiString): Boolean;
begin
  Result := Sub_00896024(Output, Key, TOSWDC_Integer);
end;

{ 0x895EB4 }
function TOSWParserStruct.Sub_00895EB4(var Output; const Key: AnsiString): Boolean;
begin
  Result := Sub_00896024(Output, Key, TOSWDC_Word);
end;

{ 0x895F10 }
function TOSWParserStruct.Sub_00895F10(var Output; const Key: AnsiString): Boolean;
begin
  Result := Sub_00896024(Output, Key, TOSWDC_Single);
end;

{ 0x895F6C }
function TOSWParserStruct.Sub_00895F6C(var Output; const Key: AnsiString): Boolean;
begin
  Result := Sub_00896024(Output, Key, TOSWDC_String);
end;

{ 0x895FC8 }
function TOSWParserStruct.Sub_00895FC8(var Output; const Key: AnsiString): Boolean;
begin
  Result := Sub_00896024(Output, Key, TOSWDC_Byte);
end;

{ 0x896024: encode into / decode from the node value depending on the parser direction }
function TOSWParserStruct.Sub_00896024(var Output; const Key: AnsiString; Convertor: TOSWConvertorClass): Boolean;
var
  Node: TOSWParserStruct;
begin
  Result := False;
  Node := Self;
  if Convertor <> nil then
    if Node.FParser.FWriting = True then
    begin
      if Key <> cOSWNoValue then
        Node := Node.Sub_00895430(Key);
      Result := Convertor.Encode(Output, Node.FValue);
    end
    else
    begin
      if Key <> cOSWNoValue then
        Node := Node.Sub_008959F8(Key);
      Result := Node <> nil;
      if Result then
        Result := Convertor.Decode(Node.FValue, Output);
    end;
end;

{ 0x8960F4 }
function TOSWParserStruct.Sub_008960F4(Lines: TStrings; const Name: AnsiString; Prefix: Boolean): Boolean;
var
  Node: TOSWParserStruct;
  Line: AnsiString;
  I: Integer;
begin
  Result := False;
  if Lines <> nil then
  begin
    if FParser.FWriting = True then
    begin
      if Name <> '' then
      begin
        Node := Sub_00895430(Name);
        if Prefix then
          for I := 0 to Lines.Count - 1 do
          begin
            Line := ';' + Lines[I];
            Node.Sub_00895F6C(Line, '*');
          end
        else
          for I := 0 to Lines.Count - 1 do
          begin
            Line := Lines[I];
            Node.Sub_00895F6C(Line, '*');
          end;
      end;
    end
    else if Name <> '' then
    begin
      Node := Sub_008959F8(Name);
      Result := Node <> nil;
      Lines.Clear;
      if Result then
        if Prefix then
          for I := 0 to Node.Sub_008959B0 - 1 do
          begin
            Line := Node.Sub_00895D5C(I).FValue;
            if (Length(Line) > 0) and (Line[1] = ';') then
              Line := Copy(Line, 2, Length(Line) - 1);
            Lines.Add(Line);
          end
        else
          for I := 0 to Node.Sub_008959B0 - 1 do
          begin
            Line := Node.Sub_00895D5C(I).FValue;
            Lines.Add(Line);
          end;
    end;
  end;
end;

{ 0x89630C }
function TOSWParserStruct.Sub_0089630C(var Value: AnsiString; const Name: AnsiString; Prefix: Boolean): Boolean;
var
  Node: TOSWParserStruct;
  Line: AnsiString;
  I: Integer;
begin
  Result := False;
  MultilineBuffer.Text := Value;
  if FParser.FWriting = True then
  begin
    if Name = '' then Exit;
    Node := Sub_00895430(Name);
    if Prefix then
      for I := 0 to MultilineBuffer.Count - 1 do
      begin
        Line := ';' + MultilineBuffer[I];
        Node.Sub_00895F6C(Line, '*');
      end
    else
      for I := 0 to MultilineBuffer.Count - 1 do
      begin
        Line := MultilineBuffer[I];
        Node.Sub_00895F6C(Line, '*');
      end;
  end
  else
  begin
    if Name = '' then Exit;
    Node := Sub_008959F8(Name);
    Result := Node <> nil;
    MultilineBuffer.Clear;
    if Result then
      if Prefix then
        for I := 0 to Node.Sub_008959B0 - 1 do
        begin
          Line := Node.Sub_00895D5C(I).FValue;
          if (Length(Line) > 0) and (Line[1] = ';') then
            Line := Copy(Line, 2, Length(Line) - 1);
          MultilineBuffer.Add(Line);
        end
      else
        for I := 0 to Node.Sub_008959B0 - 1 do
        begin
          Line := Node.Sub_00895D5C(I).FValue;
          MultilineBuffer.Add(Line);
        end;
    Value := MultilineBuffer.Text;
  end;
end;

{ 0x896550 }
function TOSWParserStruct.Sub_00896550(var Value: TVector; const Name: AnsiString; Components: Byte): Boolean;
var
  Node: TOSWParserStruct;
begin
  Result := False;
  Node := Self;
  if not Node.FParser.FWriting then
  begin
    if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  end
  else if Name <> cOSWNoValue then
    Node := Node.Sub_00895430(Name);
  if Node <> nil then
  begin
    if Components > 0 then Node.Sub_00895F10(Value[0], 'X');
    if Components > 1 then Node.Sub_00895F10(Value[1], 'Y');
    if Components > 2 then Node.Sub_00895F10(Value[2], 'Z');
    if Components > 3 then Node.Sub_00895F10(Value[3], 'W');
    Result := True;
  end;
end;

{ 0x89667C }
function TOSWParserStruct.Sub_0089667C(var Value: TVector; const Name: AnsiString; Components: Byte): Boolean;
var
  Node: TOSWParserStruct;
begin
  Result := False;
  Node := Self;
  if not Node.FParser.FWriting then
  begin
    if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  end
  else if Name <> cOSWNoValue then
    Node := Node.Sub_00895430(Name);
  if Node <> nil then
  begin
    if Components > 0 then Node.Sub_00895F10(Value[0], 'Red');
    if Components > 1 then Node.Sub_00895F10(Value[1], 'Green');
    if Components > 2 then Node.Sub_00895F10(Value[2], 'Blue');
    if Components > 3 then Node.Sub_00895F10(Value[3], 'Alpha');
    Result := True;
  end;
end;

{ 0x8967B4 }
function TOSWParserStruct.Sub_008967B4(const Name: AnsiString; Default: Boolean): Boolean;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if (Node = nil) or not TOSWDC_Boolean.Decode(Node.FValue, Result) then
    Result := Default;
end;

{ 0x896844 }
function TOSWParserStruct.Sub_00896844(const Name: AnsiString; Default: Byte): Byte;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if (Node = nil) or not TOSWDC_Byte.Decode(Node.FValue, Result) then
    Result := Default;
end;

{ 0x8968D4 }
function TOSWParserStruct.Sub_008968D4(const Name: AnsiString; const Default: TVector; Components: Byte): TVector;
var
  Node: TOSWParserStruct;
begin
  Result := Default;
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if Node <> nil then
  begin
    if Components > 0 then Result[0] := Node.Sub_00896B1C('Red', 0);
    if Components > 1 then Result[1] := Node.Sub_00896B1C('Green', 0);
    if Components > 2 then Result[2] := Node.Sub_00896B1C('Blue', 0);
    if Components > 3 then Result[3] := Node.Sub_00896B1C('Alpha', 0);
  end;
end;

{ 0x8969F8 }
function TOSWParserStruct.Sub_008969F8(const Name: AnsiString; Default: Double): Double;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if (Node = nil) or not TOSWDC_Double.Decode(Node.FValue, Result) then
    Result := Default;
end;

{ 0x896A8C }
function TOSWParserStruct.Sub_00896A8C(const Name: AnsiString; Default: Integer): Integer;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if (Node = nil) or not TOSWDC_Integer.Decode(Node.FValue, Result) then
    Result := Default;
end;

{ 0x896B1C }
function TOSWParserStruct.Sub_00896B1C(const Name: AnsiString; Default: Single): Single;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if (Node = nil) or not TOSWDC_Single.Decode(Node.FValue, Result) then
    Result := Default;
end;

{ 0x896BAC }
function TOSWParserStruct.Sub_00896BAC(const Name: AnsiString; const Default: AnsiString): AnsiString;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if (Node = nil) or not TOSWDC_String.Decode(Node.FValue, Result) then
    Result := Default;
end;

{ 0x896C48 }
function TOSWParserStruct.Sub_00896C48(const Name: AnsiString; const Default: WideString): WideString;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if Node <> nil then
    Result := Node.Sub_008955EC
  else
    Result := Default;
end;

{ 0x896CD4 }
function TOSWParserStruct.Sub_00896CD4(const Name: AnsiString; const Default: TVector; Components: Byte): TVector;
begin
  Result := Sub_00896CD4(Name, @Default, Components);
end;

function TOSWParserStruct.Sub_00896CD4(const Name: AnsiString; Default: PVector; Components: Byte): TVector;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node.Sub_008959F8(Name);   { result unused, as in the game }
  Result := Default^;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if Node <> nil then
  begin
    if Components > 0 then Result[0] := Node.Sub_00896B1C('X', 0);
    if Components > 1 then Result[1] := Node.Sub_00896B1C('Y', 0);
    if Components > 2 then Result[2] := Node.Sub_00896B1C('Z', 0);
    if Components > 3 then Result[3] := Node.Sub_00896B1C('W', 0);
  end;
end;

{ 0x896E00 }
function TOSWParserStruct.Sub_00896E00(const Name: AnsiString; Default: Word): Word;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if (Node = nil) or not TOSWDC_Word.Decode(Node.FValue, Result) then
    Result := Default;
end;

{ 0x896E90 }
procedure TOSWParserStruct.Sub_00896E90(const Name: AnsiString; Value: Boolean);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
    TOSWDC_Boolean.Encode(Value, Node.FValue);
end;

{ 0x896F1C }
procedure TOSWParserStruct.Sub_00896F1C(const Name: AnsiString; const Value: TVector; Components: Byte);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
  begin
    if Components > 0 then Node.Sub_0089713C('Red', Value[0]);
    if Components > 1 then Node.Sub_0089713C('Green', Value[1]);
    if Components > 2 then Node.Sub_0089713C('Blue', Value[2]);
    if Components > 3 then Node.Sub_0089713C('Alpha', Value[3]);
  end;
end;

{ 0x897028 }
procedure TOSWParserStruct.Sub_00897028(const Name: AnsiString; Value: Double);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
    TOSWDC_Double.Encode(Value, Node.FValue);
end;

{ 0x8970B0 }
procedure TOSWParserStruct.Sub_008970B0(const Name: AnsiString; Value: Integer);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
    TOSWDC_Integer.Encode(Value, Node.FValue);
end;

{ 0x89713C }
procedure TOSWParserStruct.Sub_0089713C(const Name: AnsiString; Value: Single);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
    TOSWDC_Single.Encode(Value, Node.FValue);
end;

{ 0x8971C4 }
procedure TOSWParserStruct.Sub_008971C4(const Name, Value: AnsiString);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
    Node.FValue := Value;
end;

{ 0x897250 }
procedure TOSWParserStruct.Sub_00897250(const Name: AnsiString; const Value: WideString);
var
  Node: TOSWParserStruct;
begin
  if Name = cOSWNoValue then
    Node := Self
  else
    Node := Sub_00895430(Name);
  if Node <> nil then
    Node.Sub_008956F0(Value);
end;

{ 0x8972DC }
procedure TOSWParserStruct.Sub_008972DC(const Name: AnsiString; const Value: TVector; Components: Byte);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
  begin
    if Components > 0 then Node.Sub_0089713C('X', Value[0]);
    if Components > 1 then Node.Sub_0089713C('Y', Value[1]);
    if Components > 2 then Node.Sub_0089713C('Z', Value[2]);
    if Components > 3 then Node.Sub_0089713C('W', Value[3]);
  end;
end;

{ 0x8973DC }
procedure TOSWParserStruct.Sub_008973DC(const Name: AnsiString; Value: Word);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
    TOSWDC_Word.Encode(Value, Node.FValue);
end;

{ 0x897468 }
procedure TOSWParserStruct.Sub_00897468(const Name: AnsiString; Value: LongWord);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
    TOSWDC_LongWord.Encode(Value, Node.FValue);
end;

{ 0x8974F4 }
function TOSWParserStruct.Sub_008974F4(const Name: AnsiString; const Default: TAffineVector;
  Components: Byte): TAffineVector;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node.Sub_008959F8(Name);   { result unused, as in the game }
  Result := Default;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if Node <> nil then
  begin
    if Components > 0 then Result[0] := Node.Sub_00896B1C('X', 0);
    if Components > 1 then Result[1] := Node.Sub_00896B1C('Y', 0);
    if Components > 2 then Result[2] := Node.Sub_00896B1C('Z', 0);
  end;
end;

{ 0x897600 }
procedure TOSWParserStruct.Sub_00897600(const Name: AnsiString; const Value: TAffineVector; Components: Byte);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node := Node.Sub_00895430(Name);
  if Node <> nil then
  begin
    if Components > 0 then Node.Sub_0089713C('X', Value[0]);
    if Components > 1 then Node.Sub_0089713C('Y', Value[1]);
    if Components > 2 then Node.Sub_0089713C('Z', Value[2]);
  end;
end;

{ 0x8976E0 }
function TOSWParserStruct.Sub_008976E0(const Name: AnsiString; const Default: TVector2f): TVector2f;
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> cOSWNoValue then Node.Sub_008959F8(Name);   { result unused, as in the game }
  Result := Default;
  if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  if Node <> nil then
  begin
    Result[0] := Node.Sub_00896B1C('X', 0);
    Result[1] := Node.Sub_00896B1C('Y', 0);
  end;
end;

{ 0x8977B8 }
function TOSWParserStruct.Sub_008977B8(Value: PAffineVector; const Name: AnsiString; Components: Byte): Boolean;
var
  Node: TOSWParserStruct;
begin
  Result := False;
  Node := Self;
  if not Node.FParser.FWriting then
  begin
    if Name <> cOSWNoValue then Node := Node.Sub_008959F8(Name);
  end
  else if Name <> cOSWNoValue then
    Node := Node.Sub_00895430(Name);
  if Node <> nil then
  begin
    if Components > 0 then Node.Sub_00895F10(Value^[0], 'X');
    if Components > 1 then Node.Sub_00895F10(Value^[1], 'Y');
    if Components > 2 then Node.Sub_00895F10(Value^[2], 'Z');
    Result := True;
  end;
end;

{ 0x8978C0 }
function TOSWParserStruct.Sub_008978C0(const Name: AnsiString; Lines: TStrings; StripPrefix: Boolean): Boolean;
var
  Node: TOSWParserStruct;
  Value: AnsiString;
  I: Integer;
begin
  Result := False;
  if (Lines = nil) or (Name = '') then Exit;
  Node := Sub_008959F8(Name);
  Lines.Clear;
  if Node = nil then Exit;
  if StripPrefix then
    for I := 0 to Node.Sub_008959B0 - 1 do
    begin
      Value := Node.Sub_00895D5C(I).FValue;
      if (Length(Value) > 0) and (Value[1] = ';') then
        Value := Copy(Value, 2, Length(Value) - 1);
      Lines.Add(Value);
    end
  else
    for I := 0 to Node.Sub_008959B0 - 1 do
    begin
      Value := Node.Sub_00895D5C(I).FValue;
      Lines.Add(Value);
    end;
  Result := True;
end;

{ 0x8979F4 }
procedure TOSWParserStruct.Sub_008979F4(const Name: AnsiString; Values: TIntegerList);
var
  Node: TOSWParserStruct;
  I: Integer;
begin
  if (Values <> nil) and (Name <> '') then
  begin
    Node := Sub_008959F8(Name);
    Values.Sub_004A96C4;
    if Node <> nil then
      for I := 0 to Node.Sub_008959B0 - 1 do
        Values.Sub_004AA56C(Node.Sub_00895D5C(I).Sub_00895594);
  end;
end;

{ 0x897A90 }
function TOSWParserStruct.Sub_00897A90(const Name: AnsiString; const Default: AnsiString;
  StripPrefix: Boolean): AnsiString;
begin
  if Sub_008978C0(Name, MultilineBuffer, StripPrefix) then
    Result := MultilineBuffer.Text
  else
    Result := Default;
end;

{ 0x897B0C }
procedure TOSWParserStruct.Sub_00897B0C(const Name: AnsiString; Lines: TStrings; Prefix: Boolean);
var
  Node: TOSWParserStruct;
  Value: AnsiString;
  I: Integer;
begin
  if (Lines <> nil) and (Name <> '') then
  begin
    if Name = cOSWNoValue then
      Node := Self
    else
      Node := Sub_00895430(Name);
    Node.Sub_00895878;
    if Prefix then
      for I := 0 to Lines.Count - 1 do
      begin
        Value := ';' + Lines[I];
        Node.Sub_008971C4('*', Value);
      end
    else
      for I := 0 to Lines.Count - 1 do
      begin
        Value := Lines[I];
        Node.Sub_008971C4('*', Value);
      end;
  end;
end;

{ 0x897C50 }
procedure TOSWParserStruct.Sub_00897C50(const Name, Value: AnsiString; Prefix: Boolean);
begin
  MultilineBuffer.Text := Value;
  Sub_00897B0C(Name, MultilineBuffer, Prefix);
end;

{ 0x897CC8 }
procedure TOSWParserStruct.Sub_00897CC8(const Name: AnsiString; Values: TIntegerList);
var
  Node: TOSWParserStruct;
  I: Integer;
begin
  if (Values <> nil) and (Name <> '') then
  begin
    if Name = cOSWNoValue then
      Node := Self
    else
      Node := Sub_00895430(Name);
    Node.Sub_00895878;
    for I := 0 to Values.Count - 1 do
      Node.Sub_008970B0('*', Values.Sub_004AA618(I));
  end;
end;

{ 0x897D88 }
procedure TOSWParserStruct.Sub_00897D88;
begin
  if FParent <> nil then
    FParent.Sub_008959D8(Self)
  else if FParser <> nil then
    FParser.Sub_00899DAC(Self);
  FParent := nil;
  FParser := nil;
end;

{ 0x897DB8 }
procedure TOSWParserStruct.Sub_00897DB8(const Name: AnsiString; Value, Default: Integer);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Name = cOSWNoValue) then
    Sub_008970B0(Name, Value)
  else
  begin
    Node := Sub_008959F8(Name);
    if Node <> nil then
      Node.Free;
  end;
end;

{ 0x897E44 }
procedure TOSWParserStruct.Sub_00897E44(const Name, Value: AnsiString; const Default: AnsiString);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Name = cOSWNoValue) then
    Sub_008971C4(Name, Value)
  else
  begin
    Node := Sub_008959F8(Name);
    if Node <> nil then
      Node.Free;
  end;
end;

{ 0x897EE8 }
procedure TOSWParserStruct.Sub_00897EE8(const Name: AnsiString; Value, Default: Single);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Name = cOSWNoValue) then
    Sub_0089713C(Name, Value)
  else
  begin
    Node := Sub_008959F8(Name);
    if Node <> nil then
      Node.Free;
  end;
end;

{ 0x897F78 }
procedure TOSWParserStruct.Sub_00897F78(const Name: AnsiString; Value, Default: Boolean);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Name = cOSWNoValue) then
    Sub_00896E90(Name, Value)
  else
  begin
    Node := Sub_008959F8(Name);
    if Node <> nil then
      Node.Free;
  end;
end;

{ 0x898004: a set of up to 64 flags stored as named Boolean children }
procedure TOSWParserStruct.Sub_00898004(const Name: AnsiString; const Names: array of AnsiString;
  Value: Pointer; Size: Integer);
var
  Node: TOSWParserStruct;
  Key: AnsiString;
  I, J: Integer;
  P: PByte;
begin
  Node := Sub_008959F8(Name);
  if (Node <> nil) and (Size <= 8) and (Size * 8 >= Length(Names)) then
    for I := Node.Sub_008959B0 - 1 downto 0 do
    begin
      Key := Node.Sub_00895D5C(I).FName;
      for J := High(Names) downto 0 do
        if SameText(Key, Names[J]) then
        begin
          P := PByte(Value);
          Inc(P, J div 8);
          if Node.Sub_00895D5C(I).Sub_0089554C then
            P^ := P^ or (1 shl (J mod 8))
          else
            P^ := P^ and not (1 shl (J mod 8));
          Break;
        end;
    end;
end;

{ 0x898178 }
procedure TOSWParserStruct.Sub_00898178(const Name: AnsiString; const Names: array of AnsiString;
  const Value; Size: Integer);
var
  Section: TOSWParserStruct;
  I: Integer;
begin
  if (Size <= 8) and (Size * 8 >= Length(Names)) then
  begin
    Section := Sub_00895430(Name);
    for I := High(Names) downto 0 do
      Section.Sub_00896E90(Names[I], ((1 shl (I mod 8)) and PByte(PAnsiChar(@Value) + I div 8)^) <> 0);
  end;
end;

{ 0x898270 }
procedure TOSWParserStruct.Sub_00898270(Source: TOSWParserStruct; ChildrenOnly: Boolean);
var
  Target: TOSWParserStruct;
  I: Integer;
begin
  if Source = nil then Exit;
  if ChildrenOnly then
    Target := Self
  else
  begin
    if Source.FName = '' then
      Target := Self
    else
      Target := Sub_00895430(Source.FName);
    Target.FValue := Source.FValue;
  end;
  for I := 0 to Source.Sub_008959B0 - 1 do
    Target.Sub_00898270(Source.Sub_00895D5C(I), False);
end;

{ 0x8982D4 }
function TOSWParserStruct.Sub_008982D4(Stream: TStream): Boolean;
var
  N: LongInt;
  I: Integer;
begin
  Result := True;
  N := Length(FName);
  Stream.Write(N, 4);
  if N > 0 then
  begin
    UniqueString(FName);
    Stream.Write(PAnsiChar(FName)^, Length(FName));
  end;
  N := Length(FValue);
  Stream.Write(N, 4);
  if N > 0 then
  begin
    UniqueString(FValue);
    Stream.Write(PAnsiChar(FValue)^, Length(FValue));
  end;
  N := Sub_008959B0;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
    Sub_00895D5C(I).Sub_008982D4(Stream);
end;

{ 0x8983A4 }
function TOSWParserStruct.Sub_008983A4(Stream: TStream): Boolean;
var
  N: LongInt;
  I: Integer;
begin
  Sub_00895878;
  Result := True;
  N := 0;
  Stream.Read(N, 4);
  SetLength(FName, N);
  if N > 0 then
    Stream.Read(FName[1], N);
  N := 0;
  Stream.Read(N, 4);
  SetLength(FValue, N);
  if N > 0 then
    Stream.Read(FValue[1], N);
  N := 0;
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
  begin
    Result := TOSWParserStruct.Create(Self).Sub_008983A4(Stream);
    if not Result then Exit;
  end;
end;

{ 0x898470 }
function TOSWParserStruct.Sub_00898470: Integer;
begin
  Result := FChildren.Capacity;
end;

{ 0x89847C }
function TOSWParserStruct.Sub_0089847C(const Key: AnsiString): Boolean;
var
  Node: TOSWParserStruct;
begin
  if Key = cOSWNoValue then
    Node := Self
  else
    Node := Sub_008959F8(Key);
  Result := Node <> nil;
end;

{ 0x8984F0 }
function TOSWParserStruct.Sub_008984F0(const A: AnsiString; B: Integer): Integer;
var
  N, I: Integer;
begin
  Result := -1;
  N := Sub_008959B0;
  for I := 0 to N - 1 do
    if SameText(A, Sub_00895D5C(I).FValue) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x89857C }
function TOSWParserStruct.Sub_0089857C: Boolean;
begin
  Result := (FReference <> nil) and ((FReference.FFileName <> '') or (FReference.FKey <> ''));
end;

{ 0x8985A0 }
function TOSWParserStruct.Sub_008985A0: AnsiString;
begin
  if FReference <> nil then
    Result := FReference.FKey
  else
    Result := '';
end;

{ 0x8985C8 }
procedure TOSWParserStruct.Sub_008985C8(const Text: AnsiString);
begin
  if FReference <> nil then
  begin
    FReference.FKey := Text;
    if (FReference.FKey = '') and (FReference.FFileName = '') then
      FreeAndNil(FReference);
  end
  else if Text <> '' then
  begin
    FReference := TOSWParserRef.Create;
    FReference.FKey := Text;
  end;
end;

{ 0x89861C }
function TOSWParserStruct.Sub_0089861C: AnsiString;
begin
  if FReference <> nil then
    Result := FReference.FFileName
  else
    Result := '';
end;

{ 0x898644 }
procedure TOSWParserStruct.Sub_00898644(const Text: AnsiString);
begin
  if FReference <> nil then
  begin
    FReference.FFileName := Text;
    if (FReference.FKey = '') and (FReference.FFileName = '') then
      FreeAndNil(FReference);
  end
  else if Text <> '' then
  begin
    FReference := TOSWParserRef.Create;
    FReference.FFileName := Text;
  end;
end;

{ ---------------------------------------------------------------- text format }

{ 0x898788 }
function Sub_00898788(Node: TOSWParserStruct): Boolean;
var
  P: TOSWParserEx;
  Source: TOSWParserStruct;
begin
  if (Node <> nil) and Node.Sub_0089857C then
  begin
    Sub_008950A8;
    if Node.Sub_0089861C = '' then
      P := Node.FParser
    else
      P := Sub_00894FE8(Node.Sub_0089861C);
    if P <> nil then
    begin
      Source := P.Sub_00899F88(Node.Sub_008985A0);
      if Source <> nil then
      begin
        Node.Sub_00898270(Source, True);
        Result := True;
      end
      else
        Result := False;
    end
    else
      Result := False;
    Sub_008950B0;
  end
  else
    Result := False;
end;

{ 0x898844: one line of the text format }
procedure Sub_00898844(const Line: AnsiString; var Token: TOSWToken);
var
  N, I, J: Integer;
  Text, Reference: AnsiString;
begin
  Token.Name := '';
  Token.Value := '';
  Token.ReferenceFile := '';
  Token.ReferenceName := '';
  Token.Kind := 2;
  Text := Trim(Line);
  N := Length(Text);
  if (N <> 0) and (Text[1] <> '/') then
  begin
    Token.Kind := 3;
    I := Pos('{', Text);
    if I <> 0 then
    begin
      J := Pos('}', Text);
      if J <> 0 then
      begin
        Reference := Trim(Copy(Text, I + 1, J - I - 1));
        if Sub_008951C4(Reference, Token.ReferenceFile, Token.ReferenceName) then
        begin
          Text := Trim(Copy(Text, 1, I - 1)) + Trim(Copy(Text, J + 1, N - J));
          N := Length(Text);
          Token.Kind := 5;
        end;
      end;
    end;
    I := Pos('=', Text);
    if I <> 0 then
    begin
      Token.Value := Trim(Copy(Text, I + 1, N - I));
      Token.Name := Trim(Copy(Text, 1, I - 1));
      Token.Name := StringReplace(Token.Name, '[', '.', [rfReplaceAll]);
      Token.Name := StringReplace(Token.Name, ']', '.', [rfReplaceAll]);
      Token.Kind := 0;
    end
    else
    begin
      I := Pos(':', Text);
      if I <> 0 then
      begin
        Token.Name := Trim(Copy(Text, I + 1, N - I));
        Token.Value := Trim(Copy(Text, 1, I - 1));
        Token.Value := StringReplace(Token.Value, '[', '.', [rfReplaceAll]);
        Token.Value := StringReplace(Token.Value, ']', '.', [rfReplaceAll]);
        Token.Kind := 4;
      end
      else if SameText(Text, 'section.begin') or SameText(Text, 'section.end') or
        SameText(Text, 'struct.begin') or SameText(Text, 'struct.end') then
      begin
        Token.Name := Text;
        Token.Kind := 4;
      end
      else
        Token.Name := Text;
    end;
  end;
end;

{ 0x898C28: create the dotted path below Node and attach a reference }
function Sub_00898C28(const Name: AnsiString; Node: TOSWParserStruct; const FileName, Key: AnsiString): TOSWParserStruct;
var
  I, J: Integer;
  Part, Text: AnsiString;
begin
  Result := Node;
  Text := Trim(Name);
  if Text = '' then
  begin
    Result := nil;
    Exit;
  end;
  I := 1;
  J := PosEx('.', Text, I);
  while J <> 0 do
  begin
    Part := Copy(Text, I, J - I);
    if Part <> '' then
      Result := Result.Sub_00895430(Part);
    I := J + 1;
    J := PosEx('.', Text, I);
  end;
  if I = 1 then
    Result := Result.Sub_00895430(Text)
  else
  begin
    Part := Copy(Text, I, Length(Text));
    if Part <> '' then
      Result := Result.Sub_00895430(Part);
  end;
  Result.Sub_00898644(FileName);
  Result.Sub_008985C8(Key);
  if Result.Sub_0089857C then
    Sub_00898788(Result);
end;

{ 0x898D6C }
function Sub_00898D6C(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean;
var
  I: Integer;
  Child: TOSWParserStruct;
  Kind: Byte;
  Token: TOSWToken;
begin
  Result := False;
  if (Node <> nil) and (Lines <> nil) then
  begin
    Last := Lines.Count - 1;
    I := Index;
    while I < Lines.Count do
    begin
      Sub_00898844(Lines[I], Token);
      Kind := Token.Kind;
      if Kind = 2 then
      begin
        Inc(I);
        Continue;
      end;
      if Kind = 4 then
      begin
        Result := False;
        if SameText(Token.Name, 'struct.end') then
        begin
          Result := True;
          Last := I;
          Exit;
        end;
        if SameText(Token.Name, 'struct.begin') then
        begin
          Child := Sub_00898C28(Token.Value, Node, Token.ReferenceFile, Token.ReferenceName);
          Result := Sub_00898D6C(Child, Lines, I + 1, Last);
          if Result then
            I := Last;
        end;
        if not Result then Exit;
      end;
      if Kind = 0 then
      begin
        Child := Sub_00898C28(Token.Name, Node, Token.ReferenceFile, Token.ReferenceName);
        if Child <> nil then
          Child.FValue := Token.Value;
      end;
      Inc(I);
    end;
    Result := False;
  end;
end;

{ 0x898F04 }
function Sub_00898F04(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean;
var
  I: Integer;
  Child: TOSWParserStruct;
  Kind: Byte;
  Token: TOSWToken;
begin
  Result := False;
  if (Node <> nil) and (Lines <> nil) then
  begin
    Last := Lines.Count - 1;
    I := Index;
    while I < Lines.Count do
    begin
      Sub_00898844(Lines[I], Token);
      Kind := Token.Kind;
      if Kind = 2 then
      begin
        Inc(I);
        Continue;
      end;
      if Kind = 4 then
      begin
        Result := False;
        if SameText(Token.Name, 'section.end') then
        begin
          Result := True;
          Last := I;
          Exit;
        end;
        if SameText(Token.Name, 'struct.begin') then
        begin
          Child := Sub_00898C28(Token.Value, Node, Token.ReferenceFile, Token.ReferenceName);
          Result := Sub_00898D6C(Child, Lines, I + 1, Last);
          if Result then
            I := Last;
        end;
        if not Result then Exit;
      end;
      if Kind = 0 then
      begin
        Child := Sub_00898C28(Token.Name, Node, Token.ReferenceFile, Token.ReferenceName);
        if Child <> nil then
          Child.FValue := Token.Value;
      end;
      Inc(I);
    end;
    Result := False;
  end;
end;

{ 0x8994D0: compact key (single-child chains joined); nested routine of 0x899740 in the game }
function Sub_008994D0(Node: TOSWParserStruct): AnsiString;
begin
  Result := Node.FName;
  if Sub_008953E8(Result) then
  begin
    Result := '[' + Result + ']';
    if (Node.FParent <> nil) and (Node.FParent.Sub_008959B0 = 1) then
      Result := Sub_008994D0(Node.FParent) + Result;
  end
  else if (Node.FParent <> nil) and (Node.FParent.Sub_008959B0 = 1) then
  begin
    if Node.FParent.FParent <> nil then
      Result := Sub_008994D0(Node.FParent) + '.' + Result
    else
      Result := Sub_008994D0(Node.FParent) + Result;
  end;
end;

{ 0x8995F8: expanded key (full path); nested routine of 0x899740 in the game }
function Sub_008995F8(Node: TOSWParserStruct): AnsiString;
begin
  Result := Node.FName;
  if Sub_008953E8(Result) then
  begin
    Result := '[' + Result + ']';
    if Node.FParent <> nil then
      Result := Sub_008995F8(Node.FParent) + Result;
  end
  else if Node.FParent <> nil then
  begin
    if Node.FParent.FParent <> nil then
      Result := Sub_008995F8(Node.FParent) + '.' + Result
    else
      Result := Sub_008995F8(Node.FParent) + Result;
  end;
end;

function ReferenceSuffix(Node: TOSWParserStruct): AnsiString;
begin
  Result := ' {';
  if (Node.Sub_0089861C <> '') and (Node.Sub_008985A0 <> '') then
    Result := Result + 'refurl=' + Node.Sub_0089861C + '; ' + 'refkey=' + Node.Sub_008985A0
  else if Node.Sub_0089861C <> '' then
    Result := Result + 'refurl=' + Node.Sub_0089861C
  else if Node.Sub_008985A0 <> '' then
    Result := Result + 'refkey=' + Node.Sub_008985A0;
  Result := Result + '}';
end;

{ ---------------------------------------------------------------- TOSWParserEx }

{ 0x8986C0 }
constructor TOSWParserEx.Create;
begin
  inherited Create;
  FErrorLine := -1;
  FNodes := TPersistentObjectList.Create;
  FNodes.OwnsItems := False;
  FCompact := True;
  FWriting := True;
end;

{ 0x898714 }
destructor TOSWParserEx.Destroy;
begin
  Sub_00898698;
  FNodes.Free;
  FErrorLine := -1;
  inherited Destroy;
end;

{ 0x898698 }
procedure TOSWParserEx.Sub_00898698;
begin
  while ListCount(FNodes) <> 0 do
    TOSWParserStruct(ListGet(FNodes, 0)).Free;
  FNodes.Clear;
end;

{ 0x89909C }
function TOSWParserEx.Sub_0089909C: Integer;
begin
  Result := ListCount(FNodes);
end;

{ 0x8990A4 }
function TOSWParserEx.Sub_008990A4(Index: Integer): TOSWParserStruct;
begin
  if (Index < 0) or (Index >= Sub_0089909C) then
    Result := nil
  else
    Result := TOSWParserStruct(ListGet(FNodes, Index));
end;

{ 0x8990CC }
function TOSWParserEx.Sub_008990CC(const FileName: AnsiString): Boolean;
var
  Stream: TStream;
begin
  Result := False;
  Sub_00898698;
  if OSWApplicationFileIO.Sub_004C3618(FileName) then
  begin
    Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $40, False);
    if Stream <> nil then
      try
        Result := Sub_0089917C(Stream);
      finally
        Stream.Free;
      end;
  end;
end;

{ 0x89917C }
function TOSWParserEx.Sub_0089917C(Stream: TStream): Boolean;
var
  Lines: TStringList;
  Last, I, J: Integer;
  Position: Int64;
  Other: TOSWParserEx;
  Node, Source: TOSWParserStruct;
  Token: TOSWToken;
begin
  Sub_00898698;
  Result := False;
  if Stream = nil then Exit;
  FWriting := False;
  Position := Stream.Position;
  Result := Sub_00899EFC(Stream);
  if Result then Exit;
  Stream.Seek(Position, soBeginning);
  Lines := TStringList.Create;
  Lines.LoadFromStream(Stream);
  Sub_008950A8;
  I := 0;
  Last := 0;
  Result := True;
  while I < Lines.Count do
  begin
    Sub_00898844(Lines[I], Token);
    if Token.Kind = 2 then
    begin
      Inc(I);
      Continue;
    end;
    if Token.Kind = 4 then
    begin
      Result := SameText(Token.Name, 'section.begin');
      if Result then
      begin
        Result := Sub_00898F04(Sub_00899DBC(nil, Token.Value, Token.ReferenceFile, Token.ReferenceName),
          Lines, I + 1, Last);
        I := Last;
      end;
      if not Result then
      begin
        FErrorLine := Last;
        Break;
      end;
    end
    else if (Token.Kind = 5) and (Token.ReferenceFile <> '') then
    begin
      Other := Sub_00894FE8(Token.ReferenceFile);
      if Token.ReferenceName <> '' then
      begin
        Source := Other.Sub_00899F88(Token.ReferenceName);
        if Source <> nil then
        begin
          Node := Sub_00899DBC(nil, Source.FName, '', '');
          Node.Sub_00898270(Source, True);
        end;
      end
      else
        for J := 0 to Other.Sub_0089909C - 1 do
        begin
          Node := Sub_00899DBC(nil, Other.Sub_008990A4(J).FName, '', '');
          Node.Sub_00898270(Other.Sub_008990A4(J), True);
        end;
    end
    else
    begin
      FErrorLine := I;
      Result := False;
      Break;
    end;
    Inc(I);
  end;
  Sub_008950B0;
  Lines.Free;
  if not Result then
  begin
    debug.Sub_008CEC54('Parser load error: line %d', [FErrorLine]);
    Sub_00898698;
  end;
end;

{ 0x89940C }
function TOSWParserEx.Sub_0089940C(const FileName: AnsiString): Boolean;
var
  Stream: TStream;
  Directory: AnsiString;
begin
  Result := False;
  Directory := ExtractFileDir(FileName);
  if (Directory = '') or OSWApplicationFileIO.Sub_004C322C(Directory) then
  begin
    Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $FFFF, False);
    if Stream <> nil then
      try
        Result := Sub_00899ADC(Stream);
      finally
        Stream.Free;
      end;
  end;
end;

{ 0x899740 }
procedure TOSWParserEx.Sub_00899740(Node: TOSWParserStruct; Stream: TStream; const Indent: AnsiString);
var
  Line: AnsiString;
  I: Integer;
begin
  if Node.FValue <> cOSWNoValue then
  begin
    if FCompact then
      Line := Indent + Sub_008994D0(Node) + ' = ' + Node.FValue
    else
      Line := Indent + Sub_008995F8(Node) + ' = ' + Node.FValue;
    Stream.Write(Line[1], Length(Line));
  end;
  if Node.Sub_008959B0 = 0 then Exit;
  if Node.Sub_008959B0 = 1 then
  begin
    Sub_00899740(Node.Sub_00895D5C(0), Stream, Indent);
    Exit;
  end;
  if FCompact then
  begin
    Line := Indent + Sub_008994D0(Node) + ' : ' + 'struct.begin';
    if Node.Sub_0089857C then
      Line := Line + ReferenceSuffix(Node);
    Stream.Write(Line[1], Length(Line));
    Line := Indent + '   ';
    for I := 0 to Node.Sub_008959B0 - 1 do
      Sub_00899740(Node.Sub_00895D5C(I), Stream, Line);
    Line := Indent + 'struct.end';
    Stream.Write(Line[1], Length(Line));
  end
  else
    for I := 0 to Node.Sub_008959B0 - 1 do
      Sub_00899740(Node.Sub_00895D5C(I), Stream, Indent);
end;

{ 0x899ADC }
function TOSWParserEx.Sub_00899ADC(Stream: TStream): Boolean;
var
  Node: TOSWParserStruct;
  I, J: Integer;
  Line: AnsiString;
begin
  Result := False;
  if Stream <> nil then
  begin
    FWriting := True;
    for I := 0 to ListCount(FNodes) - 1 do
    begin
      Node := Sub_008990A4(I);
      Line := 'section.begin';
      if Node.FName <> '' then
        Line := Node.FName + ' : ' + Line;
      if Node.Sub_0089857C then
        Line := Line + ReferenceSuffix(Node);
      Stream.Write(Line[1], Length(Line));
      for J := 0 to Node.Sub_008959B0 - 1 do
      begin
        Line := #13#10 + '   ';
        Sub_00899740(Node.Sub_00895D5C(J), Stream, Line);
      end;
      Line := #13#10 + 'section.end' + #13#10#13#10;
      Stream.Write(Line[1], Length(Line));
    end;
    Result := True;
  end;
end;

{ 0x899DAC }
procedure TOSWParserEx.Sub_00899DAC(Node: TOSWParserStruct);
begin
  if Node <> nil then
    ListRemove(FNodes, Node);
end;

{ 0x899DBC }
function TOSWParserEx.Sub_00899DBC(Node: TOSWParserStruct; const Name, FileName, Key: AnsiString): TOSWParserStruct;
begin
  if Node = nil then
    Node := TOSWParserStruct.Create(nil);
  Result := Node;
  if Self <> Node.FParser then
  begin
    if Node.FParent <> nil then
      Node.FParent.Sub_008959D8(Node);
    Node.FParser := Self;
    ListAdd(FNodes, Node);
    Result.FName := Name;
    Result.Sub_00898644(FileName);
    Result.Sub_008985C8(Key);
    if Result.Sub_0089857C then
      Sub_00898788(Result);
  end;
end;

{ 0x899E8C }
function TOSWParserEx.Sub_00899E8C(Stream: TStream): Boolean;
var
  N: LongInt;
  I: Integer;
begin
  Stream.Write(BinaryMagic, 4);
  N := Sub_0089909C;
  Stream.Write(N, 4);
  for I := 0 to Sub_0089909C - 1 do
    Sub_008990A4(I).Sub_008982D4(Stream);
  // PORT: the game leaves the result register unassigned here (callers ignore it)
  Result := True;
end;

{ 0x899EFC }
function TOSWParserEx.Sub_00899EFC(Stream: TStream): Boolean;
var
  I: Integer;
  N: LongInt;
  B: Byte;
begin
  Result := False;
  for I := 0 to 3 do
  begin
    B := 0;
    Stream.Read(B, 1);
    if B <> BinaryMagic[I] then Exit;
  end;
  N := 0;
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
  begin
    Result := Sub_00899DBC(nil, '', '', '').Sub_008983A4(Stream);
    if not Result then Exit;
  end;
  Result := True;
end;

{ 0x899F88 }
function TOSWParserEx.Sub_00899F88(const Key: AnsiString): TOSWParserStruct;
var
  Dot, Idx, Len, I: Integer;
  A, B, S, N1, N2: AnsiString;
  R: TOSWParserStruct;
begin
  R := nil;
  S := Key;
  Len := Length(S);
  if Len > 1 then
    if (S[1] in [#9, ' ']) or (S[Len] in [#9, ' ']) then
    begin
      S := Trim(S);
      Len := Length(S);
    end;
  Dot := Pos('.', S);
  if Dot > 0 then
  begin
    A := Copy(S, 1, Dot - 1);
    B := Copy(S, Dot + 1, Len - Dot);
  end
  else
  begin
    A := S;
    B := '';
  end;
  if OSWUtils.Sub_0089AF80(A, '[') and OSWUtils.Sub_0089AF80(A, ']') then
  begin
    Idx := OSWUtils.Sub_0089B208(A, N1, N2);
    A := N1;
    if (A = '') and (Idx >= 0) and (Sub_0089909C > Idx) then
      R := Sub_008990A4(Idx);
  end
  else
    Idx := -1;
  if R = nil then
    for I := 0 to Sub_0089909C - 1 do
      if SameText(Sub_008990A4(I).FName, A) then
      begin
        R := Sub_008990A4(I);
        if (Idx >= 0) and (ListCount(R.FChildren) > Idx) then
          R := TOSWParserStruct(ListGet(R.FChildren, Idx));
        Break;
      end;
  if R <> nil then
  begin
    if B <> '' then
      R := R.Sub_00895B5C(B);
  end
  else
    R := nil;
  Result := R;
end;

initialization
  { 0x89A1E0 }
  MultilineBuffer := TStringList.Create;
  ReferenceParsers := TPersistentObjectList.Create;
  ReferenceParsers.OwnsItems := False;

finalization
  { 0x89A194 }
  MultilineBuffer.Free;
  Sub_0089509C;
  ReferenceParsers.Free;

end.
