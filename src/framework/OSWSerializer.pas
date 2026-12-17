unit OSWSerializer;

interface

uses OSWVectorTypes, Classes, OSWGeometry, OSWVectorLists, OSWPersistentClasses, OSWConversions;

type
  TParserState = (psRead, psWrite); // @size $01
  TOSWParserRef = class(TObject) // @size $0C
  public
    FBefore: AnsiString; // @offset $04
    FAfter: AnsiString; // @offset $08
  end;

  TOSWParserEx = class;


  TOSWParserStruct = class(TObject) // @size $1C
  {$IFDEF FPC}
  private
    type
      TChildHashSlot = record
        Hash: LongWord;
        ChildIdx: Integer;
      end;
  private
    FName: AnsiString;
    FChildHashSlots: array of TChildHashSlot;
    FChildHashMask: LongWord;
    FChildHashCount: Integer;
    FPendingChildIdx: Integer;
    FChildHashDirty: Boolean;
    procedure SetName(const NewName: AnsiString);
    procedure InvalidateChildIndex; inline;
    procedure InsertChildIntoHash(const ChildName: AnsiString; ChildIdx: Integer);
    procedure RebuildChildIndex;
    procedure OnChildRenamed(Child: TOSWParserStruct; const OldName, NewName: AnsiString);
    function FindChildDirect(const ChildName: AnsiString): TOSWParserStruct;
    function AddSingleChild(const ChildName: AnsiString): TOSWParserStruct;
  {$ENDIF}
  public
    FParent: TOSWParserStruct; // @offset $04
    FParser: TOSWParserEx; // @offset $08
    FChildren: TPersistentObjectList; // @offset $0C
    Value: AnsiString; // @offset $10
    {$IFNDEF FPC}
    Name: AnsiString; // @offset $14
    {$ENDIF}
    FComments: TOSWParserRef; // @offset $18
    function GetAsInteger: Integer; // @addr $895594
    function GetAsSingle: Single; // @addr $8955A0
    procedure _Free; // @addr $895864
    procedure _AddChild(Child: TOSWParserStruct); // @addr $8959B8
    procedure _RemoveChild(Child: TOSWParserStruct); // @addr $8959D8
    function DoAsUnknown(var Data; Key: AnsiString; Converter: TOSWDataConvertorClass): Boolean; // @addr $896024
    procedure WriteAsLongWord(Key: AnsiString; Value: LongWord); // @addr $897468
    function ReadAsDouble(Key: AnsiString; Default: Double): Double; // @addr $8969F8
    procedure WriteAsDouble(Key: AnsiString; Value: Double); // @addr $897028
    procedure WriteAsByte(Key: AnsiString; Value: Byte); // @unbound
    procedure WriteAsWord(Key: AnsiString; Value: Word); // @addr $8973DC
    destructor Destroy; override; // @addr $895944
    procedure Detach; // @addr $897D88
    procedure SetAsInteger(NewValue: Integer); // @addr $8957BC
    procedure SetAsSingle(NewValue: Single); // @addr $89580C
    function GetFullKey: AnsiString; // @addr $895D70
    function GetIndexByValue(Value: AnsiString): Integer; // @addr $8984F0
    function IndexOf(Child: TOSWParserStruct): Integer; // @addr $898470
    function IsReferred: Boolean; // @addr $89857C
    function GetRefURL: AnsiString; // @addr $89861C
    procedure SetRefURL(const Text: AnsiString); // @addr $898644
    function GetRefKey: AnsiString; // @addr $8985A0
    procedure SetRefKey(const Text: AnsiString); // @addr $8985C8
    function ReadAsBoolean(Key: AnsiString; Default: Boolean): Boolean; // @addr $8967B4
    procedure WriteAsBoolean(Key: AnsiString; Value: Boolean); // @addr $896E90
    function ReadAsInteger(Key: AnsiString; Default: Integer): Integer; // @addr $896A8C
    procedure WriteAsInteger(Key: AnsiString; Value: Integer); // @addr $8970B0
    function ReadAsWord(Key: AnsiString; Default: Word): Word; // @addr $896E00
    function ReadAsSingle(Key: AnsiString; Default: Single): Single; // @addr $896B1C
    procedure WriteAsSingle(Key: AnsiString; Value: Single); // @addr $89713C
    function ReadAsString(Key: AnsiString; const Default: AnsiString): AnsiString; // @addr $896BAC
    procedure WriteAsString(Key: AnsiString; Value: AnsiString); // @addr $8971C4
    function ReadAsVector(Key: AnsiString; const Default: TVector; Components: Byte): TVector; // @addr $896CD4 @ida "void __userpurge $name(void *Self@<eax>, char *Key@<edx>, float *Value@<ecx>, int Components@<^4>, float *Result@<^0>);"
    procedure WriteAsVector(Key: AnsiString; Value: TVector; Components: Byte); // @addr $8972DC @ida "void __userpurge $name(void *Self@<eax>, char *Key@<edx>, float *Value@<ecx>, int Components@<^0>);"
    function ReadAsColor(Key: AnsiString; const Default: TVector; Components: Byte): TVector; // @addr $8968D4 @ida "void __userpurge $name(void *Self@<eax>, char *Key@<edx>, float *Value@<ecx>, int Components@<^4>, float *Result@<^0>);"
    procedure WriteAsColor(Key: AnsiString; Value: TVector; Components: Byte); // @addr $896F1C @ida "void __userpurge $name(void *Self@<eax>, char *Key@<edx>, float *Value@<ecx>, int Components@<^0>);"
    function ReadAsAffineVector(Key: AnsiString; const Default: TAffineVector; Components: Byte): TAffineVector; // @addr $8974F4 @ida "void __userpurge $name(void *Self@<eax>, char *Key@<edx>, float *Value@<ecx>, int Components@<^4>, float *Result@<^0>);"
    procedure WriteAsAffineVector(Key: AnsiString; Value: TAffineVector; Components: Byte); // @addr $897600 @ida "void __userpurge $name(void *Self@<eax>, char *Key@<edx>, float *Value@<ecx>, int Components@<^0>);"
    function ReadAsVector2f(Key: AnsiString; const Default: TVector2f): TVector2f; // @addr $8976E0 @ida "void __userpurge $name(void *Self@<eax>, char *Key@<edx>, float *Default@<ecx>, float *Result@<^0>);"
    function IsExists(Key: AnsiString): Boolean; // @addr $89847C
    function GetChild(Key: AnsiString): TOSWParserStruct; // @addr $8959F8
    function GetChildWithInd(Key: AnsiString): TOSWParserStruct; // @addr $895B5C
    function GetCount: Integer; // @addr $8959B0
    function GetChildByIndex(Index: Integer): TOSWParserStruct; // @addr $895D5C
    function AddChild(Key: AnsiString): TOSWParserStruct; // @addr $895430
    procedure ReadAsIntegerList(Key: AnsiString; List: TIntegerList); // @addr $8979F4
    procedure WriteAsIntegerList(Key: AnsiString; List: TIntegerList); // @addr $897CC8
    function ReadAsStrings(Key: AnsiString; List: TStrings; Append: Boolean): Boolean; overload; // @addr $8978C0
    procedure WriteAsStrings(Key: AnsiString; List: TStrings; Append: Boolean); overload; // @addr $897B0C
    function DoAsStrings(var Value: AnsiString; Key: AnsiString; MultiLine: Boolean): Boolean; overload; // @addr $89630C @identity DoAsStringsString
    function DoAsStrings(Value: TStrings; Key: AnsiString; Append: Boolean): Boolean; overload; // @addr $8960F4
    function DoAsWord(var Value: Word; Key: AnsiString): Boolean; // @addr $895EB4
    function DoAsByte(var Value: Byte; Key: AnsiString): Boolean; // @addr $895FC8
    function DoAsBoolean(var Value: Boolean; Key: AnsiString): Boolean; // @addr $895DFC
    function DoAsInteger(var Value: Integer; Key: AnsiString): Boolean; // @addr $895E58
    function DoAsSingle(var Value: Single; Key: AnsiString): Boolean; // @addr $895F10
    function DoAsString(var Value: AnsiString; Key: AnsiString): Boolean; // @addr $895F6C
    function DoAsAffineVector(var Value: TAffineVector; Key: AnsiString; const Count: Byte): Boolean; // @addr $8977B8
    function DoAsColor(var Value: TVector; Key: AnsiString; Count: Byte): Boolean; // @addr $89667C
    function DoAsVector(var Value: TVector; Key: AnsiString; Count: Byte): Boolean; // @addr $896550
    function GetAsBoolean: Boolean; // @addr $89554C
    procedure SetAsBoolean(Value: Boolean); // @addr $895774
    function ReadAsStrings(Key: AnsiString; const Default: AnsiString; MultiLine: Boolean): AnsiString; overload; // @addr $897A90 @identity ReadAsStringsString
    procedure WriteAsStrings(Key: AnsiString; Value: AnsiString; MultiLine: Boolean); overload; // @addr $897C50 @identity WriteAsStringsString
    procedure Clear; // @addr $895878
    constructor Create(Parent: TOSWParserStruct); virtual; // @addr $8958C4 @slot $00
    procedure WriteAsIntegerDef(Key: AnsiString; Value, Default: Integer); // @addr $897DB8
    procedure WriteAsStringDef(Key: AnsiString; Value: AnsiString; const Default: AnsiString); // @addr $897E44
    procedure WriteAsSingleDef(Key: AnsiString; Value, Default: Single); // @addr $897EE8
    procedure WriteAsEnumerate(Key: AnsiString; Names: array of AnsiString; const Value; Size: Integer); // @addr $898178
    procedure WriteAsBooleanDef(Key: AnsiString; Value, Default: Boolean); // @addr $897F78
    procedure Assign(Source: TOSWParserStruct; ChildrenOnly: Boolean); // @addr $898270
    function SaveToBinStream(Stream: TStream): Boolean; // @addr $8982D4
    function LoadFromBinStream(Stream: TStream): Boolean; // @addr $8983A4
    function ReadAsByte(Key: AnsiString; Default: Byte): Byte; // @addr $896844
    function GetAsWideString: WideString; // @addr $8955EC
    procedure SetAsWideString(const Value: WideString); // @addr $8956F0
    function ReadAsWideString(Key: AnsiString; const Default: WideString): WideString; // @addr $896C48
    procedure WriteAsWideString(Key: AnsiString; Value: WideString); // @addr $897250
    procedure ReadAsEnumerate(Key: AnsiString; Names: array of AnsiString; var Value; Size: Integer); // @addr $898004
    procedure WriteAsVector2f(Key: AnsiString; Value: TVector2f); // @unbound
    function DoAsDouble(var Value: Double; Key: AnsiString): Boolean; // @unbound
    function ReadAsLongWord(Key: AnsiString; Default: LongWord): LongWord; // @unbound
    procedure WriteAsDoubleDef(Key: AnsiString; Value, Default: Double); // @unbound
    procedure WriteAsByteDef(Key: AnsiString; Value, Default: Byte); // @unbound
    procedure WriteAsWordDef(Key: AnsiString; Value, Default: Word); // @unbound
    procedure WriteAsLongWordDef(Key: AnsiString; Value, Default: LongWord); // @unbound
    procedure WriteAsWideStringDef(Key: AnsiString; Value: WideString; const Default: WideString); // @unbound
    function GetAbsOwner: TOSWParserStruct; // @unbound
    procedure SwapChild(First, Second: TOSWParserStruct); // @unbound
    {$IFDEF FPC}
    property Name: AnsiString read FName write SetName;
    {$ENDIF}
  end;

  TOSWParserEx = class(TObject) // @size $10
  {$IFDEF FPC}
  private
    type
      TSectionHashSlot = record
        Hash: LongWord;
        SectionIdx: Integer;
      end;
  private
    FSectionHashSlots: array of TSectionHashSlot;
    FSectionHashMask: LongWord;
    FSectionHashCount: Integer;
    FPendingSectionIdx: Integer;
    FSectionHashDirty: Boolean;
    procedure InvalidateSectionIndex; inline;
    procedure InsertSectionIntoHash(const SectionName: AnsiString; SectionIdx: Integer);
    procedure RebuildSectionIndex;
    procedure OnSectionRenamed(Section: TOSWParserStruct; const OldName, NewName: AnsiString);
    function FindSectionDirect(const SectionName: AnsiString): TOSWParserStruct;
  {$ENDIF}
  public
    FNodes: TPersistentObjectList; // @offset $04
    procedure Clear; // @addr $898698
    procedure _RemoveSection(Node: TOSWParserStruct); // @addr $899DAC
  public
    FUseNewStyleKeys: Boolean; // @offset $08
    FWriteMode: TParserState; // @offset $09
    FErrorLine: Integer; // @offset $0C
    function LoadFromFile(FileName: AnsiString): Boolean; // @addr $8990CC
    constructor Create; virtual; // @addr $8986C0 @slot $00
    destructor Destroy; override; // @addr $898714
    function LoadFromStream(Stream: TStream): Boolean; // @addr $89917C
    function GetChildSection(Key: AnsiString): TOSWParserStruct; // @addr $899F88
    function GetCount: Integer; // @addr $89909C
    function GetSection(Index: Integer): TOSWParserStruct; // @addr $8990A4
    function AddSection(Node: TOSWParserStruct; Name, Value, Comment: AnsiString): TOSWParserStruct; // @addr $899DBC
    function SaveToStream(Stream: TStream): Boolean; // @addr $899ADC
    procedure PrintStruct(Node: TOSWParserStruct; Stream: TStream; Indent: AnsiString); // @addr $899740
    function SaveToFile(FileName: AnsiString): Boolean; // @addr $89940C
    function SaveToBinStream(const Stream: TStream): Boolean; // @addr $899E8C
    function LoadFromBinStream(Stream: TStream): Boolean; // @addr $899EFC
    procedure SetParserState(Value: TParserState); // @unbound
    function SaveToBinFile(FileName: AnsiString): Boolean; // @unbound
  end;

  TReferParser = class(TObject) // @size $0C
  public
    Parser: TOSWParserEx; // @offset $04
    FileName: AnsiString; // @offset $08
    constructor Create(AFileName: AnsiString); // @addr $894F34
    destructor Destroy; override; // @addr $894FB8
  end;

function GetEnumByName(const Names: array of AnsiString; const Value: AnsiString; Default: Integer): Integer; // @addr $895358


function IsInSetFromStruct(const Names: array of AnsiString; Node: TOSWParserStruct; var Index: Integer): Boolean; // @addr $895398

function IsInteger(const Key: AnsiString): Boolean; // @addr $8953E8
function GetOrCreateReferParser(FileName: AnsiString): TOSWParserEx; // @addr $894FE8
function CountReferParser: Integer; // @unbound
function HashOf(Data: Pointer; Count: Integer): LongWord; overload; // @unbound
function HashOf(const Text: AnsiString): LongWord; overload; // @unbound
procedure ClearReferParser; // @addr $89509C
procedure BeginReferParser; // @addr $8950A8
procedure EndReferParser; // @addr $8950B0
function GetRefers(Text: AnsiString; var URL, Key: AnsiString): Boolean; // @addr $8951C4
function ReferStruct(Node: TOSWParserStruct): Boolean; // @addr $898788
function GetStruct(const Key: AnsiString; Parent: TOSWParserStruct; URL, ReferenceKey: AnsiString): TOSWParserStruct; // @addr $898C28
function ParseStruct(Node: TOSWParserStruct; Lines: TStrings; StartLine: Integer; var LastLine: Integer): Boolean; // @addr $898D6C
function ParseSection(Node: TOSWParserStruct; Lines: TStrings; StartLine: Integer; var LastLine: Integer): Boolean; // @addr $898F04

const
  cNullVector: TVector = (0, 0, 0, 0); // @unbound
  cNullAffineVector: TAffineVector = (0, 0, 0); // @unbound

implementation
// @unit-initialization $89A1E0
// @unit-finalization $89A194

uses OSWRegExpr, OSWUtils, SysUtils, OSWApplicationFileIO, StrUtils, debug{$IFDEF FPC}{$IFNDEF LINUX}, XPortSettings{$ENDIF}{$ENDIF};

const
  BinaryParserSignature: array[0..3] of Byte = ($14, $15, $16, $17); // @addr $8FB2FC
  {$IFDEF FPC}
  cParserHashThreshold = 16;
  {$ENDIF}

{$IFDEF FPC}
function IsFastParserIndexEnabled: Boolean; inline;
begin
  {$IFNDEF LINUX}
  Result := gPortSettings.FastParserAndIO;
  {$ELSE}
  Result := True;
  {$ENDIF}
end;

function SerializerHashCI(const S: AnsiString): LongWord; inline;
var
  I, Len: Integer;
  H: LongWord;
  B: Byte;
begin
  H := $811C9DC5;
  Len := Length(S);
  for I := 1 to Len do
  begin
    B := Ord(S[I]);
    if (B >= Ord('A')) and (B <= Ord('Z')) then Inc(B, 32);
    H := (H xor B) * $01000193;
  end;
  Result := H;
end;

function SerializerSameText(const A, B: AnsiString): Boolean; inline;
var
  Len, I: Integer;
  PA, PB: PAnsiChar;
  CA, CB: Byte;
begin
  Len := Length(A);
  if Len <> Length(B) then
  begin
    Result := False;
    Exit;
  end;
  if (Len = 0) or (Pointer(A) = Pointer(B)) then
  begin
    Result := True;
    Exit;
  end;
  PA := PAnsiChar(A);
  PB := PAnsiChar(B);
  for I := 0 to Len - 1 do
  begin
    CA := Ord(PA[I]);
    CB := Ord(PB[I]);
    if CA <> CB then
    begin
      if (CA >= Ord('A')) and (CA <= Ord('Z')) then Inc(CA, 32);
      if (CB >= Ord('A')) and (CB <= Ord('Z')) then Inc(CB, 32);
      if CA <> CB then
      begin
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;

procedure ReplaceBracketsWithDots(var S: AnsiString); inline;
var
  I, Len: Integer;
  HasBracket: Boolean;
begin
  Len := Length(S);
  HasBracket := False;
  for I := 1 to Len do
    if (S[I] = '[') or (S[I] = ']') then
    begin
      HasBracket := True;
      Break;
    end;
  if HasBracket then
  begin
    UniqueString(S);
    for I := 1 to Len do
      if (S[I] = '[') or (S[I] = ']') then
        S[I] := '.';
  end;
end;
{$ENDIF}

var
  LineBuffer: TStrings; // @addr $905320
  ReferenceParsers: TPersistentObjectList = nil; // @addr $8FB300
  ReferenceDepth: Integer = 0; // @addr $8FB304


{ @routine $894F34 TReferParser_Create }
constructor TReferParser.Create(AFileName: AnsiString);
begin
  Parser := TOSWParserEx.Create;
  FileName := AFileName;
end;
{ @end $894F34 }

{ @routine $894FB8 TReferParser_Destroy }
destructor TReferParser.Destroy;
begin
  Parser.Free;
  inherited Destroy;
end;
{ @end $894FB8 }

{ @routine $894FE8 GetOrCreateReferParser }
function GetOrCreateReferParser(FileName: AnsiString): TOSWParserEx;
var
  I: Integer;
  Reference: TReferParser;
begin
  Result := nil;
  for I := 0 to ReferenceParsers.Count - 1 do
    if SameText(TReferParser(ReferenceParsers.List^[I]).FileName, FileName) then
    begin
      Result := TReferParser(ReferenceParsers.List^[I]).Parser;
      Break;
    end;
  if Result = nil then
  begin
    Reference := TReferParser.Create(FileName);
    Reference.Parser.LoadFromFile(FileName);
    ReferenceParsers.Add(Reference);
    Result := Reference.Parser;
  end;
end;
{ @end $894FE8 }

{ @routine $89509C ClearReferParser }
procedure ClearReferParser;
begin
  ReferenceParsers.Clean;
end;
{ @end $89509C }

function CountReferParser: Integer;
begin
  Result := ReferenceParsers.Count;
end;

{ @routine $8950A8 BeginReferParser }
procedure BeginReferParser;
begin
  Inc(ReferenceDepth);
end;
{ @end $8950A8 }

{ @routine $8950B0 EndReferParser }
procedure EndReferParser;
begin
  if ReferenceDepth > 0 then
  begin
    Dec(ReferenceDepth);
    if ReferenceDepth = 0 then ClearReferParser;
  end;
end;
{ @end $8950B0 }

{ @routine $8951C4 GetRefers }
function GetRefers(Text: AnsiString; var URL, Key: AnsiString): Boolean;
{$IFDEF FPC}
var
  I, Len, EqPos, EndPos, KeyEnd, KeyStart, KeyLen: Integer;
  P: PAnsiChar;

  function MatchLiteral6(Base: PAnsiChar; StartIdx: Integer; const Lit: PAnsiChar): Boolean; inline;
  var
    K: Integer;
    C: Byte;
  begin
    for K := 0 to 5 do
    begin
      C := Ord(Base[StartIdx - 1 + K]);
      if (C >= Ord('A')) and (C <= Ord('Z')) then Inc(C, 32);
      if C <> Ord(Lit[K]) then
      begin
        Result := False;
        Exit;
      end;
    end;
    Result := True;
  end;

begin
  URL := '';
  Key := '';
  Result := False;
  Len := Length(Text);
  if Len = 0 then Exit;
  P := PAnsiChar(Text);
  I := 1;
  while I <= Len do
  begin
    EqPos := 0;
    for EndPos := I to Len do
      if P[EndPos - 1] = '=' then
      begin
        EqPos := EndPos;
        Break;
      end;
    if EqPos = 0 then Break;
    EndPos := EqPos + 1;
    while (EndPos <= Len) and (P[EndPos - 1] <> ';') do
      Inc(EndPos);
    { Match regex (\w*)(\s|)=(\s|)([^;]*) }
    KeyEnd := EqPos - 1;
    if (KeyEnd >= I) and (P[KeyEnd - 1] in [' ', #9, #10, #13, #11, #12]) then
      Dec(KeyEnd);
    KeyStart := KeyEnd;
    while (KeyStart >= I) and (P[KeyStart - 1] in ['0'..'9', 'A'..'Z', 'a'..'z', '_']) do
      Dec(KeyStart);
    Inc(KeyStart);
    KeyLen := KeyEnd - KeyStart + 1;
    if KeyLen = 6 then
    begin
      if MatchLiteral6(P, KeyStart, 'refurl') then
      begin
        URL := Trim(Copy(Text, EqPos + 1, EndPos - EqPos - 1));
        Result := True;
      end
      else if MatchLiteral6(P, KeyStart, 'refkey') then
      begin
        Key := Trim(Copy(Text, EqPos + 1, EndPos - EqPos - 1));
        Result := True;
      end;
    end;
    I := EndPos + 1;
  end;
end;
{$ELSE}
var
  Expr: TRegExpr;
  FieldName, FieldValue: AnsiString;

  // @nested $8950D0 GetExp
  function GetExp(Text: AnsiString; var Key, Value: AnsiString): Boolean; // @addr $8950D0
  var
    Line: AnsiString;
    N, Equal: Integer;
  begin
    Line := Trim(Text);
    N := Length(Line);
    Equal := Pos('=', Line);
    if Equal <> 0 then
    begin
      Value := Trim(Copy(Line, Equal + 1, N - Equal));
      Key := Trim(Copy(Line, 1, Equal - 1));
      Result := True;
    end
    else
      Result := False;
  end;

begin
  URL := '';
  Key := '';
  Result := False;
  Expr := TRegExpr.Create;
  Expr.Expression := '(\w*)(\s|)=(\s|)([^;]*)';
  if Expr.Exec(Text) then
    repeat
      if SameText(Expr.Match[1], 'refurl') then
      begin
        if GetExp(Expr.Match[0], FieldName, FieldValue) then
        begin
          URL := FieldValue;
          Result := True;
        end;
      end
      else if SameText(Expr.Match[1], 'refkey') then
        if GetExp(Expr.Match[0], FieldName, FieldValue) then
        begin
          Key := FieldValue;
          Result := True;
        end;
    until not Expr.ExecNext;
  Expr.Free;
end;
{$ENDIF}
{ @end $8951C4 }

function HashOf(Data: Pointer; Count: Integer): LongWord;
var
  Bytes: PByte;
  Tail: Integer;
  Mixed: LongWord;
begin
  if (Data = nil) or (Count <= 0) then
  begin
    Result := 0;
    Exit;
  end;
  Bytes := Data;
  Result := Count;
  Tail := Count and 3;
  Count := Count shr 2;
  while Count > 0 do
  begin
    Inc(Result, PWord(Bytes)^);
    Mixed := (LongWord(PWord(PChar(Bytes) + 2)^) shl 11) xor Result;
    Result := (Result shl 16) xor Mixed;
    Bytes := PByte(PChar(Bytes) + 4);
    Inc(Result, Result shr 11);
    Dec(Count);
  end;
  if Tail = 3 then
  begin
    Inc(Result, PWord(Bytes)^);
    Result := Result xor (Result shl 16);
    Result := Result xor (LongWord(PByte(PChar(Bytes) + 2)^) shl 18);
    Inc(Result, Result shr 11);
  end
  else if Tail = 2 then
  begin
    Inc(Result, PWord(Bytes)^);
    Result := Result xor (Result shl 11);
    Inc(Result, Result shr 17);
  end
  else if Tail = 1 then
  begin
    Inc(Result, Bytes^);
    Result := Result xor (Result shl 10);
    Inc(Result, Result shr 1);
  end;
  Result := Result xor (Result shl 3);
  Inc(Result, Result shr 5);
  Result := Result xor (Result shl 4);
  Inc(Result, Result shr 17);
  Result := Result xor (Result shl 25);
  Inc(Result, Result shr 6);
end;

function HashOf(const Text: AnsiString): LongWord;
var
  Lower: AnsiString;
begin
  if Length(Text) = 0 then Result := 0
  else
  begin
    Lower := LowerCase(Text);
    Result := HashOf(Pointer(Lower), Length(Lower));
  end;
end;

{ @routine $895358 GetEnumByName }
function GetEnumByName(const Names: array of AnsiString; const Value: AnsiString; Default: Integer): Integer;
var
  Index: Integer;
begin
  for Index := High(Names) downto Low(Names) do
    if SameText(Value, Names[Index]) then
    begin
      Result := Index;
      Exit;
    end;
  Result := Default;
end;
{ @end $895358 }

{ @routine $895398 IsInSetFromStruct }
function IsInSetFromStruct(const Names: array of AnsiString; Node: TOSWParserStruct; var Index: Integer): Boolean;
begin
  Result := False;
  if Assigned(Node) then
    with Node do
    if GetAsBoolean then
  begin
    Index := -1;
    Index := GetEnumByName(Names, Name, Index);
    if Index >= 0 then Result := True;
  end;
end;
{ @end $895398 }

{ @routine $8953E8 IsInteger }
function IsInteger(const Key: AnsiString): Boolean;
var
  Count, Index: Integer;
  Cursor: PChar;
  Character: Char;
begin
  Result := False;
  Count := Length(Key);
  if Count = 0 then Exit;
  Index := 0;
  Cursor := @Key[1];
  if Cursor^ = '*' then
  begin
    Result := True;
    Exit;
  end;
  while Index < Count do
  begin
    Character := Cursor^;
    if (Character > '9') or (Character < '0') then Exit;
    Inc(Cursor);
    Inc(Index);
  end;
  Result := True;
end;
{ @end $8953E8 }

{$IFDEF FPC}
procedure TOSWParserStruct.InvalidateChildIndex;
begin
  FChildHashDirty := True;
  FPendingChildIdx := -1;
end;

procedure TOSWParserStruct.SetName(const NewName: AnsiString);
var
  OldName: AnsiString;
begin
  if FName = NewName then Exit;
  OldName := FName;
  FName := NewName;
  if FParent <> nil then
    FParent.OnChildRenamed(Self, OldName, NewName)
  else if FParser <> nil then
    FParser.OnSectionRenamed(Self, OldName, NewName);
end;

procedure TOSWParserStruct.InsertChildIntoHash(const ChildName: AnsiString; ChildIdx: Integer);
var
  Cap, OldCap, I, ExistingIdx: Integer;
  H, Slot, Mask: LongWord;
  OldSlots: array of TChildHashSlot;
  Items: PPointerObjectList;
begin
  Cap := Length(FChildHashSlots);
  if Cap = 0 then
  begin
    RebuildChildIndex;
    Exit;
  end;
  { Grow table when load factor exceeds ~62.5% }
  if (FChildHashCount + 1) * 8 > Cap * 5 then
  begin
    OldSlots := FChildHashSlots;
    OldCap := Cap;
    Cap := Cap shl 1;
    SetLength(FChildHashSlots, Cap);
    for I := 0 to Cap - 1 do
    begin
      FChildHashSlots[I].Hash := 0;
      FChildHashSlots[I].ChildIdx := -1;
    end;
    Mask := LongWord(Cap - 1);
    FChildHashMask := Mask;
    for I := 0 to OldCap - 1 do
    begin
      ExistingIdx := OldSlots[I].ChildIdx;
      if ExistingIdx >= 0 then
      begin
        H := OldSlots[I].Hash;
        Slot := H and Mask;
        while FChildHashSlots[Slot].ChildIdx >= 0 do
          Slot := (Slot + 1) and Mask;
        FChildHashSlots[Slot].Hash := H;
        FChildHashSlots[Slot].ChildIdx := ExistingIdx;
      end;
    end;
  end;
  Mask := FChildHashMask;
  H := SerializerHashCI(ChildName);
  Slot := H and Mask;
  Items := FChildren.List;
  while True do
  begin
    ExistingIdx := FChildHashSlots[Slot].ChildIdx;
    if ExistingIdx < 0 then
    begin
      FChildHashSlots[Slot].Hash := H;
      FChildHashSlots[Slot].ChildIdx := ChildIdx;
      Inc(FChildHashCount);
      Exit;
    end;
    if (FChildHashSlots[Slot].Hash = H) and
       SerializerSameText(TOSWParserStruct(Items^[ExistingIdx]).FName, ChildName) then
      Exit; { Preserve first-child (smallest index) match semantics }
    Slot := (Slot + 1) and Mask;
  end;
end;

procedure TOSWParserStruct.RebuildChildIndex;
var
  Cnt, Cap, I, ExistingIdx: Integer;
  H, Slot, Mask: LongWord;
  Items: PPointerObjectList;
  Child: TOSWParserStruct;
begin
  Cnt := FChildren.Count;
  FChildHashDirty := False;
  FPendingChildIdx := -1;
  FChildHashCount := 0;
  if Cnt < cParserHashThreshold then
  begin
    FChildHashSlots := nil;
    FChildHashMask := 0;
    Exit;
  end;
  Cap := 32;
  while Cap < Cnt * 2 do
    Cap := Cap shl 1;
  SetLength(FChildHashSlots, Cap);
  for I := 0 to Cap - 1 do
  begin
    FChildHashSlots[I].Hash := 0;
    FChildHashSlots[I].ChildIdx := -1;
  end;
  Mask := LongWord(Cap - 1);
  FChildHashMask := Mask;
  Items := FChildren.List;
  for I := 0 to Cnt - 1 do
  begin
    Child := TOSWParserStruct(Items^[I]);
    H := SerializerHashCI(Child.FName);
    Slot := H and Mask;
    while True do
    begin
      ExistingIdx := FChildHashSlots[Slot].ChildIdx;
      if ExistingIdx < 0 then
      begin
        FChildHashSlots[Slot].Hash := H;
        FChildHashSlots[Slot].ChildIdx := I;
        Inc(FChildHashCount);
        Break;
      end;
      if (FChildHashSlots[Slot].Hash = H) and
         SerializerSameText(TOSWParserStruct(Items^[ExistingIdx]).FName, Child.FName) then
        Break; { Preserve first-child match semantics }
      Slot := (Slot + 1) and Mask;
    end;
  end;
end;

procedure TOSWParserStruct.OnChildRenamed(Child: TOSWParserStruct; const OldName, NewName: AnsiString);
var
  Idx: Integer;
begin
  if not IsFastParserIndexEnabled then
  begin
    InvalidateChildIndex;
    Exit;
  end;
  if (OldName = '') and (FPendingChildIdx >= 0) and (FPendingChildIdx < FChildren.Count) and
     (FChildren.List^[FPendingChildIdx] = Child) then
  begin
    Idx := FPendingChildIdx;
    FPendingChildIdx := -1;
    if (Length(FChildHashSlots) > 0) and (not FChildHashDirty) then
      InsertChildIntoHash(NewName, Idx);
  end
  else
    InvalidateChildIndex;
end;

function TOSWParserStruct.FindChildDirect(const ChildName: AnsiString): TOSWParserStruct;
var
  Cnt, I, Idx: Integer;
  Items: PPointerObjectList;
  H, Slot, Mask: LongWord;
  Candidate: TOSWParserStruct;
begin
  Cnt := FChildren.Count;
  if Cnt = 0 then
  begin
    Result := nil;
    Exit;
  end;
  Items := FChildren.List;
  if (not IsFastParserIndexEnabled) or (Cnt < cParserHashThreshold) then
  begin
    for I := 0 to Cnt - 1 do
    begin
      Candidate := TOSWParserStruct(Items^[I]);
      if SerializerSameText(Candidate.FName, ChildName) then
      begin
        Result := Candidate;
        Exit;
      end;
    end;
    Result := nil;
    Exit;
  end;
  if FChildHashDirty or (Length(FChildHashSlots) = 0) then
    RebuildChildIndex
  else if FPendingChildIdx >= 0 then
  begin
    Idx := FPendingChildIdx;
    FPendingChildIdx := -1;
    if Idx < Cnt then
      InsertChildIntoHash(TOSWParserStruct(Items^[Idx]).FName, Idx);
  end;
  H := SerializerHashCI(ChildName);
  Mask := FChildHashMask;
  Slot := H and Mask;
  while True do
  begin
    Idx := FChildHashSlots[Slot].ChildIdx;
    if Idx < 0 then
    begin
      Result := nil;
      Exit;
    end;
    if FChildHashSlots[Slot].Hash = H then
    begin
      Candidate := TOSWParserStruct(Items^[Idx]);
      if SerializerSameText(Candidate.FName, ChildName) then
      begin
        Result := Candidate;
        Exit;
      end;
    end;
    Slot := (Slot + 1) and Mask;
  end;
end;

function TOSWParserStruct.AddSingleChild(const ChildName: AnsiString): TOSWParserStruct;
begin
  if ChildName <> '*' then
  begin
    Result := FindChildDirect(ChildName);
    if Result = nil then
    begin
      Result := TOSWParserStruct.Create(Self);
      Result.Name := ChildName;
    end;
  end
  else
  begin
    Result := TOSWParserStruct.Create(Self);
    Result.Name := '*';
  end;
end;
{$ENDIF}

{ @routine $895430 TOSWParserStruct_AddChild }
function TOSWParserStruct.AddChild(Key: AnsiString): TOSWParserStruct;
var
  Part, Path: AnsiString;
  Dot: Integer;
  Parent: TOSWParserStruct;
begin
  Path := Trim(Key);
  if Path <> '*' then
  begin
    Parent := Self;
    repeat
      Dot := Pos('.', Path);
      if Dot > 0 then
      begin
        Part := Copy(Path, 1, Dot - 1);
        Delete(Path, 1, Dot);
      end
      else Part := Path;
      {$IFDEF FPC}
      Result := Parent.FindChildDirect(Part);
      {$ELSE}
      Result := Parent.GetChild(Part);
      {$ENDIF}
      if Result = nil then
      begin
        Result := TOSWParserStruct.Create(Parent);
        Result.Name := Part;
      end;
      Parent := Result;
    until Dot = 0;
  end
  else
  begin
    Result := TOSWParserStruct.Create(Self);
    Result.Name := '*';
  end;
end;
{ @end $895430 }

{ @routine $89554C TOSWParserStruct_GetAsBoolean }
function TOSWParserStruct.GetAsBoolean: Boolean;
begin
  Result := (Value = '1') or SameText(Value, 'true');
end;
{ @end $89554C }

{ @routine $895594 TOSWParserStruct_GetAsInteger }
function TOSWParserStruct.GetAsInteger: Integer;
begin
  Result := StrToIntDef(Value, -1);
end;
{ @end $895594 }

{ @routine $8955A0 TOSWParserStruct_GetAsSingle }
function TOSWParserStruct.GetAsSingle: Single;
begin
  Result := OSWUtils.StrToFloatDef(Value, -1);
end;
{ @end $8955A0 }

{ @routine $8955EC TOSWParserStruct_GetAsWideString }
function TOSWParserStruct.GetAsWideString: WideString;
var
  I, A, B, C, D: Integer;

  // @nested $8955C4 HexToInt
  function HexToInt(Digit: Char): Byte; // @addr $8955C4
  begin
    case Digit of
      '0'..'9': Result := Ord(Digit) - Ord('0');
      'A'..'F': Result := Ord(Digit) - (Ord('A') - 10);
      'a'..'f': Result := Ord(Digit) - (Ord('a') - 10);
    else
      Result := $FF;
    end;
  end;

begin
  SetLength(Result, Length(Value) div 4);
  for I := 1 to Length(Result) do
  begin
    A := HexToInt(Value[(I - 1) * 4 + 1]);
    B := HexToInt(Value[(I - 1) * 4 + 2]);
    C := HexToInt(Value[(I - 1) * 4 + 3]);
    D := HexToInt(Value[(I - 1) * 4 + 4]);
    if (A = $FF) or (B = $FF) or (C = $FF) or (D = $FF) then
    begin
      Result := WideString(Value);
      Exit;
    end;
    Result[I] := WideChar(D or (C shl 4) or (B shl 8) or (A shl 12));
  end;
end;
{ @end $8955EC }

{ @routine $8956F0 TOSWParserStruct_SetAsWideString }
procedure TOSWParserStruct.SetAsWideString(const Value: WideString);
var
  I: Integer;
begin
  Self.Value := '';
  for I := 1 to Length(Value) do
    Self.Value := Self.Value + IntToHex(Ord(Value[I]), 4);
end;
{ @end $8956F0 }

{ @routine $895774 TOSWParserStruct_SetAsBoolean }
procedure TOSWParserStruct.SetAsBoolean(Value: Boolean);
begin
  if Value then Self.Value := 'true' else Self.Value := 'false';
end;
{ @end $895774 }

{ @routine $8957BC TOSWParserStruct_SetAsInteger }
procedure TOSWParserStruct.SetAsInteger(NewValue: Integer);
begin
  Value := IntToStr(NewValue);
end;
{ @end $8957BC }

{ @routine $89580C TOSWParserStruct_SetAsSingle }
procedure TOSWParserStruct.SetAsSingle(NewValue: Single);
begin
  Value := FloatToStr(NewValue);
end;
{ @end $89580C }

{ @routine $895864 TOSWParserStruct__Free }
procedure TOSWParserStruct._Free;
begin
  if Self <> nil then
  begin
    FParent := nil;
    FParser := nil;
    Free;
  end;
end;
{ @end $895864 }

{ @routine $895878 TOSWParserStruct_Clear }
procedure TOSWParserStruct.Clear;
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  for I := 0 to FChildren.Count - 1 do
  begin
    Child := GetChildByIndex(I);
    Child._Free;
  end;
  FChildren.Clear;
  {$IFDEF FPC}
  FChildHashSlots := nil;
  FChildHashMask := 0;
  FChildHashCount := 0;
  FPendingChildIdx := -1;
  FChildHashDirty := False;
  {$ENDIF}
  Value := #0;
end;
{ @end $895878 }

{ @routine $8958C4 TOSWParserStruct_Create }
constructor TOSWParserStruct.Create(Parent: TOSWParserStruct);
begin
  FParent := Parent;
  FParser := nil;
  FComments := nil;
  {$IFDEF FPC}
  FName := '';
  FChildHashSlots := nil;
  FChildHashMask := 0;
  FChildHashCount := 0;
  FPendingChildIdx := -1;
  FChildHashDirty := False;
  if Parent <> nil then Parent._AddChild(Self);
  {$ELSE}
  if Parent <> nil then Parent._AddChild(Self);
  Name := '';
  {$ENDIF}
  FChildren := TPersistentObjectList.Create;
  FChildren.ReleaseStorageOnClear := False;
  Value := #0;
end;
{ @end $8958C4 }

{ @routine $895944 TOSWParserStruct_Destroy }
destructor TOSWParserStruct.Destroy;
begin
  if FParent <> nil then FParent._RemoveChild(Self)
  else if FParser <> nil then FParser._RemoveSection(Self);
  FParent := nil;
  FParser := nil;
  Clear;
  FChildren.Free;
  if FComments <> nil then FreeAndNil(FComments);
  inherited Destroy;
end;
{ @end $895944 }

{ @routine $8959B0 TOSWParserStruct_GetCount }
function TOSWParserStruct.GetCount: Integer;
begin
  Result := FChildren.Count;
end;
{ @end $8959B0 }

{ @routine $8959B8 TOSWParserStruct__AddChild }
procedure TOSWParserStruct._AddChild(Child: TOSWParserStruct);
{$IFDEF FPC}
var
  NewIdx, PrevIdx: Integer;
{$ENDIF}
begin
  if Child <> nil then
  begin
    {$IFDEF FPC}
    NewIdx := FChildren.Add(Child);
    Child.FParser := FParser;
    if (Length(FChildHashSlots) > 0) and (not FChildHashDirty) then
    begin
      if not IsFastParserIndexEnabled then
        InvalidateChildIndex
      else
      begin
        if FPendingChildIdx >= 0 then
        begin
          PrevIdx := FPendingChildIdx;
          FPendingChildIdx := -1;
          if PrevIdx < FChildren.Count then
            InsertChildIntoHash(TOSWParserStruct(FChildren.List^[PrevIdx]).FName, PrevIdx);
        end;
        if Child.FName <> '' then
          InsertChildIntoHash(Child.FName, NewIdx)
        else
          FPendingChildIdx := NewIdx;
      end;
    end;
    {$ELSE}
    FChildren.Add(Child);
    Child.FParser := FParser;
    {$ENDIF}
  end;
end;
{ @end $8959B8 }

{ @routine $8959D8 TOSWParserStruct__RemoveChild }
procedure TOSWParserStruct._RemoveChild(Child: TOSWParserStruct);
begin
  if (Child <> nil) and (FChildren.Remove(Child) >= 0) then
  begin
    Child.FParent := nil;
    {$IFDEF FPC}
    InvalidateChildIndex;
    {$ENDIF}
  end;
end;
{ @end $8959D8 }

{ @routine $8959F8 TOSWParserStruct_GetChild }
function TOSWParserStruct.GetChild(Key: AnsiString): TOSWParserStruct;
{$IFDEF FPC}
var
  Dot, StartPos, N: Integer;
  Part, Path: AnsiString;
  Cur: TOSWParserStruct;
begin
  Cur := Self;
  Path := Key;
  StartPos := 1;
  N := Length(Path);
  while Cur <> nil do
  begin
    if (N - StartPos + 1 > 1) and ((Path[StartPos] in [#9, ' ']) or (Path[N] in [#9, ' '])) then
    begin
      if StartPos > 1 then Path := Copy(Path, StartPos, N - StartPos + 1);
      Path := Trim(Path);
      StartPos := 1;
      N := Length(Path);
    end;
    Dot := PosEx('.', Path, StartPos);
    if Dot > 0 then
    begin
      Part := Copy(Path, StartPos, Dot - StartPos);
      Cur := Cur.FindChildDirect(Part);
      StartPos := Dot + 1;
    end
    else
    begin
      if StartPos = 1 then
        Result := Cur.FindChildDirect(Path)
      else
        Result := Cur.FindChildDirect(Copy(Path, StartPos, N - StartPos + 1));
      Exit;
    end;
  end;
  Result := nil;
end;
{$ELSE}
var
  I, Dot, N: Integer;
  Part, Path: AnsiString;
begin
  Path := Key;
  N := Length(Path);
  if (N > 1) and ((Path[1] in [#9, ' ']) or (Path[N] in [#9, ' '])) then
  begin
    Path := Trim(Path);
    N := Length(Path);
  end;
  Dot := Pos('.', Path);
  if Dot > 0 then Part := Copy(Path, 1, Dot - 1) else Part := Path;
  for I := 0 to FChildren.Count - 1 do
  begin
    Result := TOSWParserStruct(FChildren.Get(I));
    if SameText(Result.Name, Part) then
    begin
      if Dot <> 0 then Result := Result.GetChild(Copy(Path, Dot + 1, N));
      Exit;
    end;
  end;
  Result := nil;
end;
{$ENDIF}
{ @end $8959F8 }

{ @routine $895B5C TOSWParserStruct_GetChildWithInd }
function TOSWParserStruct.GetChildWithInd(Key: AnsiString): TOSWParserStruct;
var
  Dot, N: Integer;
  Part, Path, Name, Tail: AnsiString;
  Index{$IFNDEF FPC}, I{$ENDIF}: Integer;
begin
  Result := nil;
  Path := Key;
  N := Length(Path);
  if (N > 1) and ((Path[1] in [#9, ' ']) or (Path[N] in [#9, ' '])) then
  begin
    Path := Trim(Path);
    N := Length(Path);
  end;
  Dot := Pos('.', Path);
  if Dot > 0 then Part := Copy(Path, 1, Dot - 1) else Part := Path;
  if {$IFDEF FPC}(Pos('[', Part) > 0) and (Pos(']', Part) > 0){$ELSE}IsDelimiterCharExists(Part, '[') and IsDelimiterCharExists(Part, ']'){$ENDIF} then
  begin
    Index := DoParseKeyIndices(Part, Name, Tail);
    Part := Name;
    if (Part = '') and (Index >= 0) and (FChildren.Count > Index) then
      Result := TOSWParserStruct(FChildren.Get(Index));
  end
  else
    Index := -1;
  if Result = nil then
  {$IFDEF FPC}
  begin
    Result := FindChildDirect(Part);
    if Result <> nil then
    begin
      if (Index >= 0) and (Result.FChildren.Count > Index) then
        Result := TOSWParserStruct(Result.FChildren.Get(Index));
      if Dot <> 0 then Result := Result.GetChildWithInd(Copy(Path, Dot + 1, N));
    end;
  end;
  {$ELSE}
    for I := 0 to FChildren.Count - 1 do
      if SameText(TOSWParserStruct(FChildren.Get(I)).Name, Part) then
      begin
        Result := TOSWParserStruct(FChildren.Get(I));
        if (Index >= 0) and (Result.FChildren.Count > Index) then
          Result := TOSWParserStruct(Result.FChildren.Get(Index));
        if Dot <> 0 then Result := Result.GetChildWithInd(Copy(Path, Dot + 1, N));
        Break;
      end;
  {$ENDIF}
end;
{ @end $895B5C }

{ @routine $895D5C TOSWParserStruct_GetChildByIndex }
function TOSWParserStruct.GetChildByIndex(Index: Integer): TOSWParserStruct;
begin
  Result := TOSWParserStruct(FChildren.Get(Index));
end;
{ @end $895D5C }

{ @routine $895D70 TOSWParserStruct_GetFullKey }
function TOSWParserStruct.GetFullKey: AnsiString;
begin
  Result := '';
  if not Assigned(FParent) then Exit;
  if FParent.FParent <> nil then Result := FParent.GetFullKey + '.' + Name
  else Result := Name;
end;
{ @end $895D70 }

{ @routine $895DFC TOSWParserStruct_DoAsBoolean }
function TOSWParserStruct.DoAsBoolean(var Value: Boolean; Key: AnsiString): Boolean;
begin
  Result := DoAsUnknown(Value, Key, TOSWDC_Boolean);
end;
{ @end $895DFC }

{ @routine $895E58 TOSWParserStruct_DoAsInteger }
function TOSWParserStruct.DoAsInteger(var Value: Integer; Key: AnsiString): Boolean;
begin
  Result := DoAsUnknown(Value, Key, TOSWDC_Integer);
end;
{ @end $895E58 }

{ @routine $895EB4 TOSWParserStruct_DoAsWord }
function TOSWParserStruct.DoAsWord(var Value: Word; Key: AnsiString): Boolean;
begin
  Result := DoAsUnknown(Value, Key, TOSWDC_Word);
end;
{ @end $895EB4 }

{ @routine $895F10 TOSWParserStruct_DoAsSingle }
function TOSWParserStruct.DoAsSingle(var Value: Single; Key: AnsiString): Boolean;
begin
  Result := DoAsUnknown(Value, Key, TOSWDC_Single);
end;
{ @end $895F10 }

function TOSWParserStruct.DoAsDouble(var Value: Double; Key: AnsiString): Boolean;
begin
  Result := DoAsUnknown(Value, Key, TOSWDC_Double);
end;

{ @routine $895F6C TOSWParserStruct_DoAsString }
function TOSWParserStruct.DoAsString(var Value: AnsiString; Key: AnsiString): Boolean;
begin
  Result := DoAsUnknown(Value, Key, TOSWDC_String);
end;
{ @end $895F6C }

{ @routine $895FC8 TOSWParserStruct_DoAsByte }
function TOSWParserStruct.DoAsByte(var Value: Byte; Key: AnsiString): Boolean;
begin
  Result := DoAsUnknown(Value, Key, TOSWDC_Byte);
end;
{ @end $895FC8 }

{ @routine $896024 TOSWParserStruct_DoAsUnknown }
function TOSWParserStruct.DoAsUnknown(var Data; Key: AnsiString; Converter: TOSWDataConvertorClass): Boolean;
var
  Node: TOSWParserStruct;
begin
  Result := False;
  if Converter <> nil then
  begin
    if FParser.FWriteMode = psWrite then
    begin
      if Key = #0 then Node := Self else Node := AddChild(Key);
      Result := Converter.ToString(Data, Node.Value);
    end
    else
    begin
      if Key = #0 then Node := Self else Node := GetChild(Key);
      Result := Node <> nil;
      if Result then Result := Converter.ToData(Node.Value, Data);
    end;
  end;
end;
{ @end $896024 }

{ @routine $8960F4 TOSWParserStruct_DoAsStrings }
function TOSWParserStruct.DoAsStrings(Value: TStrings; Key: AnsiString; Append: Boolean): Boolean;
var
  Child: TOSWParserStruct;
  Line: AnsiString;
  I: Integer;
begin
  Result := False;
  if not Assigned(Value) then Exit;
  if FParser.FWriteMode = psWrite then
  begin
    if Key = '' then Exit;
    Child := AddChild(Key);
    if Append then
    begin
      for I := 0 to Value.Count - 1 do
      begin
        Line := ';' + Value[I];
        Child.DoAsString(Line, '*');
      end;
    end
    else
      for I := 0 to Value.Count - 1 do
      begin
        Line := Value[I];
        Child.DoAsString(Line, '*');
      end;
  end
  else
  begin
    if Key = '' then Exit;
    Child := GetChild(Key);
    Result := Assigned(Child);
    Value.Clear;
    if Result then
    begin
      if Append then
      begin
        for I := 0 to Child.GetCount - 1 do
        begin
          Line := Child.GetChildByIndex(I).Value;
          if (Length(Line) > 0) and (Line[1] = ';') then
            Line := Copy(Line, 2, Length(Line) - 1);
          Value.Add(Line);
        end;
      end
      else
        for I := 0 to Child.GetCount - 1 do
        begin
          Line := Child.GetChildByIndex(I).Value;
          Value.Add(Line);
        end;
    end;
  end;
end;
{ @end $8960F4 }

{ @routine $89630C TOSWParserStruct_DoAsStringsString }
function TOSWParserStruct.DoAsStrings(var Value: AnsiString; Key: AnsiString; MultiLine: Boolean): Boolean; // @identity DoAsStringsString
var
  Child: TOSWParserStruct;
  Line: AnsiString;
  I: Integer;
begin
  Result := False;
  LineBuffer.Text := Value;
  if FParser.FWriteMode = psWrite then
  begin
    if Key = '' then
      Exit;
    Child := AddChild(Key);
    if MultiLine then
    begin
      for I := 0 to LineBuffer.Count - 1 do
      begin
        Line := ';' + LineBuffer[I];
        Child.DoAsString(Line, '*');
      end;
    end
    else
      for I := 0 to LineBuffer.Count - 1 do
      begin
        Line := LineBuffer[I];
        Child.DoAsString(Line, '*');
      end;
  end
  else
  begin
    if Key = '' then
      Exit;
    Child := GetChild(Key);
    Result := Assigned(Child);
    LineBuffer.Clear;
    if Result then
    begin
      if MultiLine then
      begin
        for I := 0 to Child.GetCount - 1 do
        begin
          Line := Child.GetChildByIndex(I).Value;
          if (Length(Line) > 0) and (Line[1] = ';') then
            Line := Copy(Line, 2, Length(Line) - 1);
          LineBuffer.Add(Line);
        end;
      end
      else
        for I := 0 to Child.GetCount - 1 do
        begin
          Line := Child.GetChildByIndex(I).Value;
          LineBuffer.Add(Line);
        end;
    end;
  end;
  Value := LineBuffer.Text;
end;
{ @end $89630C }

{ @routine $896550 TOSWParserStruct_DoAsVector }
function TOSWParserStruct.DoAsVector(var Value: TVector; Key: AnsiString; Count: Byte): Boolean;
begin
  Result := False;
  if FParser.FWriteMode = psRead then
  begin
    if Key <> #0 then Self := GetChild(Key);
  end
  else if Key <> #0 then Self := AddChild(Key);
  if Self <> nil then
  begin
    if Count > 0 then Self.DoAsSingle(Value[0], 'X');
    if Count > 1 then Self.DoAsSingle(Value[1], 'Y');
    if Count > 2 then Self.DoAsSingle(Value[2], 'Z');
    if Count > 3 then Self.DoAsSingle(Value[3], 'W');
    Result := True;
  end;
end;
{ @end $896550 }

{ @routine $89667C TOSWParserStruct_DoAsColor }
function TOSWParserStruct.DoAsColor(var Value: TVector; Key: AnsiString; Count: Byte): Boolean;
begin
  Result := False;
  if FParser.FWriteMode = psRead then
  begin
    if Key <> #0 then Self := GetChild(Key);
  end
  else if Key <> #0 then Self := AddChild(Key);
  if Self <> nil then
  begin
    if Count > 0 then Self.DoAsSingle(Value[0], 'Red');
    if Count > 1 then Self.DoAsSingle(Value[1], 'Green');
    if Count > 2 then Self.DoAsSingle(Value[2], 'Blue');
    if Count > 3 then Self.DoAsSingle(Value[3], 'Alpha');
    Result := True;
  end;
end;
{ @end $89667C }

{ @routine $8967B4 TOSWParserStruct_ReadAsBoolean }
function TOSWParserStruct.ReadAsBoolean(Key: AnsiString; Default: Boolean): Boolean;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if (Node = nil) or not TOSWDC_Boolean.ToData(Node.Value, Result) then
    Result := Default;
end;
{ @end $8967B4 }

{ @routine $896844 TOSWParserStruct_ReadAsByte }
function TOSWParserStruct.ReadAsByte(Key: AnsiString; Default: Byte): Byte;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if (Node = nil) or not TOSWDC_Byte.ToData(Node.Value, Result) then
    Result := Default;
end;
{ @end $896844 }

{ @routine $8968D4 TOSWParserStruct_ReadAsColor }
function TOSWParserStruct.ReadAsColor(Key: AnsiString; const Default: TVector; Components: Byte): TVector;
var
  Node: TOSWParserStruct;
begin
  Result := Default;
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if Node <> nil then
  begin
    if Components > 0 then Result[0] := Node.ReadAsSingle('Red', 0);
    if Components > 1 then Result[1] := Node.ReadAsSingle('Green', 0);
    if Components > 2 then Result[2] := Node.ReadAsSingle('Blue', 0);
    if Components > 3 then Result[3] := Node.ReadAsSingle('Alpha', 0);
  end;
end;
{ @end $8968D4 }

{ @routine $8969F8 TOSWParserStruct_ReadAsDouble }
function TOSWParserStruct.ReadAsDouble(Key: AnsiString; Default: Double): Double;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if (Node = nil) or not TOSWDC_Double.ToData(Node.Value, Result) then
    Result := Default;
end;
{ @end $8969F8 }

{ @routine $896A8C TOSWParserStruct_ReadAsInteger }
function TOSWParserStruct.ReadAsInteger(Key: AnsiString; Default: Integer): Integer;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if (Node = nil) or not TOSWDC_Integer.ToData(Node.Value, Result) then
    Result := Default;
end;
{ @end $896A8C }

{ @routine $896B1C TOSWParserStruct_ReadAsSingle }
function TOSWParserStruct.ReadAsSingle(Key: AnsiString; Default: Single): Single;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if (Node = nil) or not TOSWDC_Single.ToData(Node.Value, Result) then
    Result := Default;
end;
{ @end $896B1C }

{ @routine $896BAC TOSWParserStruct_ReadAsString }
function TOSWParserStruct.ReadAsString(Key: AnsiString; const Default: AnsiString): AnsiString;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if (Node = nil) or not TOSWDC_String.ToData(Node.Value, Result) then
    Result := Default;
end;
{ @end $896BAC }

{ @routine $896C48 TOSWParserStruct_ReadAsWideString }
function TOSWParserStruct.ReadAsWideString(Key: AnsiString; const Default: WideString): WideString;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if Node <> nil then
    Result := Node.GetAsWideString
  else
    Result := Default;
end;
{ @end $896C48 }

{ @routine $896CD4 TOSWParserStruct_ReadAsVector }
function TOSWParserStruct.ReadAsVector(Key: AnsiString; const Default: TVector; Components: Byte): TVector;
var
  Node: TOSWParserStruct;
begin
  {$IFNDEF FPC}
  if Key = #0 then Node := Self else Node := GetChild(Key);
  {$ENDIF}
  Result := Default;
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if Node <> nil then
  begin
    if Components > 0 then Result[0] := Node.ReadAsSingle('X', 0);
    if Components > 1 then Result[1] := Node.ReadAsSingle('Y', 0);
    if Components > 2 then Result[2] := Node.ReadAsSingle('Z', 0);
    if Components > 3 then Result[3] := Node.ReadAsSingle('W', 0);
  end;
end;
{ @end $896CD4 }

{ @routine $896E00 TOSWParserStruct_ReadAsWord }
function TOSWParserStruct.ReadAsWord(Key: AnsiString; Default: Word): Word;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if (Node = nil) or not TOSWDC_Word.ToData(Node.Value, Result) then
    Result := Default;
end;
{ @end $896E00 }

function TOSWParserStruct.ReadAsLongWord(Key: AnsiString; Default: LongWord): LongWord;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if (Node = nil) or not TOSWDC_LongWord.ToData(Node.Value, Result) then
    Result := Default;
end;

{ @routine $896E90 TOSWParserStruct_WriteAsBoolean }
procedure TOSWParserStruct.WriteAsBoolean(Key: AnsiString; Value: Boolean);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
    TOSWDC_Boolean.ToString(Value, Node.Value);
end;
{ @end $896E90 }

procedure TOSWParserStruct.WriteAsByte(Key: AnsiString; Value: Byte);
var
  Target: TOSWParserStruct;
begin
  if Key = #0 then Target := Self else Target := AddChild(Key);
  if Assigned(Target) then TOSWDC_Byte.ToString(Value, Target.Value);
end;

{ @routine $896F1C TOSWParserStruct_WriteAsColor }
procedure TOSWParserStruct.WriteAsColor(Key: AnsiString; Value: TVector; Components: Byte);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
  begin
    if Components > 0 then Node.WriteAsSingle('Red', Value[0]);
    if Components > 1 then Node.WriteAsSingle('Green', Value[1]);
    if Components > 2 then Node.WriteAsSingle('Blue', Value[2]);
    if Components > 3 then Node.WriteAsSingle('Alpha', Value[3]);
  end;
end;
{ @end $896F1C }

{ @routine $897028 TOSWParserStruct_WriteAsDouble }
procedure TOSWParserStruct.WriteAsDouble(Key: AnsiString; Value: Double);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
    TOSWDC_Double.ToString(Value, Node.Value);
end;
{ @end $897028 }

{ @routine $8970B0 TOSWParserStruct_WriteAsInteger }
procedure TOSWParserStruct.WriteAsInteger(Key: AnsiString; Value: Integer);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
    TOSWDC_Integer.ToString(Value, Node.Value);
end;
{ @end $8970B0 }

{ @routine $89713C TOSWParserStruct_WriteAsSingle }
procedure TOSWParserStruct.WriteAsSingle(Key: AnsiString; Value: Single);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
    TOSWDC_Single.ToString(Value, Node.Value);
end;
{ @end $89713C }

{ @routine $8971C4 TOSWParserStruct_WriteAsString }
procedure TOSWParserStruct.WriteAsString(Key: AnsiString; Value: AnsiString);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
    Node.Value := Value;
end;
{ @end $8971C4 }

{ @routine $897250 TOSWParserStruct_WriteAsWideString }
procedure TOSWParserStruct.WriteAsWideString(Key: AnsiString; Value: WideString);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then Node.SetAsWideString(Value);
end;
{ @end $897250 }

{ @routine $8972DC TOSWParserStruct_WriteAsVector }
procedure TOSWParserStruct.WriteAsVector(Key: AnsiString; Value: TVector; Components: Byte);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
  begin
    if Components > 0 then Node.WriteAsSingle('X', Value[0]);
    if Components > 1 then Node.WriteAsSingle('Y', Value[1]);
    if Components > 2 then Node.WriteAsSingle('Z', Value[2]);
    if Components > 3 then Node.WriteAsSingle('W', Value[3]);
  end;
end;
{ @end $8972DC }

{ @routine $8973DC TOSWParserStruct_WriteAsWord }
procedure TOSWParserStruct.WriteAsWord(Key: AnsiString; Value: Word);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
    TOSWDC_Word.ToString(Value, Node.Value);
end;
{ @end $8973DC }

{ @routine $897468 TOSWParserStruct_WriteAsLongWord }
procedure TOSWParserStruct.WriteAsLongWord(Key: AnsiString; Value: LongWord);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
    TOSWDC_LongWord.ToString(Value, Node.Value);
end;
{ @end $897468 }

{ @routine $8974F4 TOSWParserStruct_ReadAsAffineVector }
function TOSWParserStruct.ReadAsAffineVector(Key: AnsiString; const Default: TAffineVector; Components: Byte): TAffineVector;
var
  Node: TOSWParserStruct;
begin
  {$IFNDEF FPC}
  if Key = #0 then Node := Self else Node := GetChild(Key);
  {$ENDIF}
  Result := Default;
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if Node <> nil then
  begin
    if Components > 0 then Result[0] := Node.ReadAsSingle('X', 0);
    if Components > 1 then Result[1] := Node.ReadAsSingle('Y', 0);
    if Components > 2 then Result[2] := Node.ReadAsSingle('Z', 0);
  end;
end;
{ @end $8974F4 }

{ @routine $897600 TOSWParserStruct_WriteAsAffineVector }
procedure TOSWParserStruct.WriteAsAffineVector(Key: AnsiString; Value: TAffineVector; Components: Byte);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
  begin
    if Components > 0 then Node.WriteAsSingle('X', Value[0]);
    if Components > 1 then Node.WriteAsSingle('Y', Value[1]);
    if Components > 2 then Node.WriteAsSingle('Z', Value[2]);
  end;
end;
{ @end $897600 }

{ @routine $8976E0 TOSWParserStruct_ReadAsVector2f }
function TOSWParserStruct.ReadAsVector2f(Key: AnsiString; const Default: TVector2f): TVector2f;
var
  Node: TOSWParserStruct;
begin
  {$IFNDEF FPC}
  if Key = #0 then Node := Self else Node := GetChild(Key);
  {$ENDIF}
  Result := Default;
  if Key = #0 then Node := Self else Node := GetChild(Key);
  if Node <> nil then
  begin
    Result[0] := Node.ReadAsSingle('X', 0);
    Result[1] := Node.ReadAsSingle('Y', 0);
  end;
end;
{ @end $8976E0 }

procedure TOSWParserStruct.WriteAsVector2f(Key: AnsiString; Value: TVector2f);
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := AddChild(Key);
  if Assigned(Node) then
  begin
    Node.WriteAsSingle('X', Value[0]);
    Node.WriteAsSingle('Y', Value[1]);
  end;
end;

{ @routine $8977B8 TOSWParserStruct_DoAsAffineVector }
function TOSWParserStruct.DoAsAffineVector(var Value: TAffineVector; Key: AnsiString; const Count: Byte): Boolean;
var
  Node: TOSWParserStruct;
begin
  Result := False;
  if FParser.FWriteMode = psRead then
  begin
    if Key = #0 then Node := Self else Node := GetChild(Key);
  end
  else if Key = #0 then Node := Self else Node := AddChild(Key);
  if Node <> nil then
  begin
    if Count > 0 then Node.DoAsSingle(Value[0], 'X');
    if Count > 1 then Node.DoAsSingle(Value[1], 'Y');
    if Count > 2 then Node.DoAsSingle(Value[2], 'Z');
    Result := True;
  end;
end;
{ @end $8977B8 }

{ @routine $8978C0 TOSWParserStruct_ReadAsStrings }
function TOSWParserStruct.ReadAsStrings(Key: AnsiString; List: TStrings; Append: Boolean): Boolean;
var
  Node: TOSWParserStruct;
  I: Integer;
  Line: AnsiString;
begin
  Result := False;
  if not ((List <> nil) and (Key <> '')) then Exit;
  Node := GetChild(Key);
  List.Clear;
  if Node <> nil then
  begin
    if Append then
      for I := 0 to Node.GetCount - 1 do
      begin
        Line := Node.GetChildByIndex(I).Value;
        if (Length(Line) > 0) and (Line[1] = ';') then
          Line := Copy(Line, 2, Length(Line) - 1);
        List.Add(Line);
      end
    else
      for I := 0 to Node.GetCount - 1 do
      begin
        Line := Node.GetChildByIndex(I).Value;
        List.Add(Line);
      end;
    Result := True;
  end;
end;
{ @end $8978C0 }

{ @routine $8979F4 TOSWParserStruct_ReadAsIntegerList }
procedure TOSWParserStruct.ReadAsIntegerList(Key: AnsiString; List: TIntegerList);
var
  Node: TOSWParserStruct;
  I: Integer;
begin
  if not ((List <> nil) and (Key <> '')) then Exit;
  Node := GetChild(Key);
  List.Clear;
  if Node <> nil then
    for I := 0 to Node.GetCount - 1 do
      List.Add(Node.GetChildByIndex(I).GetAsInteger);
end;
{ @end $8979F4 }

{ @routine $897A90 TOSWParserStruct_ReadAsStringsString }
function TOSWParserStruct.ReadAsStrings(Key: AnsiString; const Default: AnsiString; MultiLine: Boolean): AnsiString; // @identity ReadAsStringsString
begin
  if ReadAsStrings(Key, LineBuffer, MultiLine) then
    Result := LineBuffer.Text
  else
    Result := Default;
end;
{ @end $897A90 }

{ @routine $897B0C TOSWParserStruct_WriteAsStrings }
procedure TOSWParserStruct.WriteAsStrings(Key: AnsiString; List: TStrings; Append: Boolean);
var
  Node: TOSWParserStruct;
  I: Integer;
  Line: AnsiString;
begin
  if (List <> nil) and (Key <> '') then
  begin
    if Key = #0 then Node := Self else Node := AddChild(Key);
    Node.Clear;
    if Append then
      for I := 0 to List.Count - 1 do
      begin
        Line := ';' + List[I];
        Node.WriteAsString('*', Line);
      end
    else
      for I := 0 to List.Count - 1 do
      begin
        Line := List[I];
        Node.WriteAsString('*', Line);
      end;
  end;
end;
{ @end $897B0C }

{ @routine $897C50 TOSWParserStruct_WriteAsStringsString }
procedure TOSWParserStruct.WriteAsStrings(Key: AnsiString; Value: AnsiString; MultiLine: Boolean); // @identity WriteAsStringsString
begin
  LineBuffer.Text := Value;
  WriteAsStrings(Key, LineBuffer, MultiLine);
end;
{ @end $897C50 }

{ @routine $897CC8 TOSWParserStruct_WriteAsIntegerList }
procedure TOSWParserStruct.WriteAsIntegerList(Key: AnsiString; List: TIntegerList);
var
  Node: TOSWParserStruct;
  I: Integer;
begin
  if not ((List <> nil) and (Key <> '')) then Exit;
  if Key = #0 then Node := Self else Node := AddChild(Key);
  Node.Clear;
  for I := 0 to List.Count - 1 do
    Node.WriteAsInteger('*', List.Get(I));
end;
{ @end $897CC8 }

{ @routine $897D88 TOSWParserStruct_Detach }
procedure TOSWParserStruct.Detach;
begin
  if FParent <> nil then FParent._RemoveChild(Self)
  else if FParser <> nil then FParser._RemoveSection(Self);
  FParent := nil;
  FParser := nil;
end;
{ @end $897D88 }

{ @routine $897DB8 TOSWParserStruct_WriteAsIntegerDef }
procedure TOSWParserStruct.WriteAsIntegerDef(Key: AnsiString; Value, Default: Integer);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Key = #0) then
    WriteAsInteger(Key, Value)
  else
  begin
    Node := GetChild(Key);
    if Node <> nil then Node.Destroy;
  end;
end;
{ @end $897DB8 }

procedure TOSWParserStruct.WriteAsWordDef(Key: AnsiString; Value, Default: Word);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Key = #0) then
    WriteAsWord(Key, Value)
  else
  begin
    Node := GetChild(Key);
    if Node <> nil then Node.Destroy;
  end;
end;

procedure TOSWParserStruct.WriteAsLongWordDef(Key: AnsiString; Value, Default: LongWord);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Key = #0) then
    WriteAsLongWord(Key, Value)
  else
  begin
    Node := GetChild(Key);
    if Node <> nil then Node.Destroy;
  end;
end;

procedure TOSWParserStruct.WriteAsByteDef(Key: AnsiString; Value, Default: Byte);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Key = #0) then
    WriteAsByte(Key, Value)
  else
  begin
    Node := GetChild(Key);
    if Node <> nil then Node.Destroy;
  end;
end;

{ @routine $897E44 TOSWParserStruct_WriteAsStringDef }
procedure TOSWParserStruct.WriteAsStringDef(Key: AnsiString; Value: AnsiString; const Default: AnsiString);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Key = #0) then
    WriteAsString(Key, Value)
  else
  begin
    Node := GetChild(Key);
    if Node <> nil then Node.Destroy;
  end;
end;
{ @end $897E44 }

procedure TOSWParserStruct.WriteAsWideStringDef(Key: AnsiString; Value: WideString; const Default: WideString);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Key = #0) then
    WriteAsWideString(Key, Value)
  else
  begin
    Node := GetChild(Key);
    if Node <> nil then Node.Destroy;
  end;
end;

{ @routine $897EE8 TOSWParserStruct_WriteAsSingleDef }
procedure TOSWParserStruct.WriteAsSingleDef(Key: AnsiString; Value, Default: Single);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Key = #0) then
    WriteAsSingle(Key, Value)
  else
  begin
    Node := GetChild(Key);
    if Node <> nil then Node.Destroy;
  end;
end;
{ @end $897EE8 }

{ @routine $897F78 TOSWParserStruct_WriteAsBooleanDef }
procedure TOSWParserStruct.WriteAsBooleanDef(Key: AnsiString; Value, Default: Boolean);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Key = #0) then
    WriteAsBoolean(Key, Value)
  else
  begin
    Node := GetChild(Key);
    if Node <> nil then Node.Destroy;
  end;
end;
{ @end $897F78 }

procedure TOSWParserStruct.WriteAsDoubleDef(Key: AnsiString; Value, Default: Double);
var
  Node: TOSWParserStruct;
begin
  if (Value <> Default) or (Key = #0) then
    WriteAsDouble(Key, Value)
  else
  begin
    Node := GetChild(Key);
    if Node <> nil then Node.Destroy;
  end;
end;

{ @routine $898004 TOSWParserStruct_ReadAsEnumerate }
procedure TOSWParserStruct.ReadAsEnumerate(Key: AnsiString; Names: array of AnsiString; var Value; Size: Integer);
var
  Node: TOSWParserStruct;
  I, J: Integer;
  Name: AnsiString;
  Bits: PByte;
begin
  Node := GetChild(Key);
  if Node <> nil then
    if (Size <= 8) and (Size * 8 >= Length(Names)) then
      for I := Node.GetCount - 1 downto 0 do
      begin
        Name := Node.GetChildByIndex(I).Name;
        for J := High(Names) downto Low(Names) do
          if SameText(Name, Names[J]) then
          begin
            Bits := PByte(PAnsiChar(@Value) + (J div 8));
            if Node.GetChildByIndex(I).GetAsBoolean then
              Bits^ := Bits^ or (1 shl (J mod 8))
            else
              Bits^ := Bits^ and not (1 shl (J mod 8));
            Break;
          end;
      end;
end;
{ @end $898004 }

{ @routine $898178 TOSWParserStruct_WriteAsEnumerate }
procedure TOSWParserStruct.WriteAsEnumerate(Key: AnsiString; Names: array of AnsiString; const Value; Size: Integer);
var
  Node: TOSWParserStruct;
  I: Integer;
begin
  if (Size > 8) or (Size * 8 < Length(Names)) then Exit;
  Node := AddChild(Key);
  for I := High(Names) downto Low(Names) do
    Node.WriteAsBoolean(Names[I], (PByte(PAnsiChar(@Value) + (I div 8))^ and (1 shl (I mod 8))) <> 0);
end;
{ @end $898178 }

{ @routine $898270 TOSWParserStruct_Assign }
procedure TOSWParserStruct.Assign(Source: TOSWParserStruct; ChildrenOnly: Boolean);
var
  I: Integer;
  Node: TOSWParserStruct;
begin
  if not Assigned(Source) then Exit;
  if ChildrenOnly then Node := Self
  else
  begin
    if Source.Name = '' then Node := Self else Node := AddChild(Source.Name);
    Node.Value := Source.Value;
  end;
  for I := 0 to Source.GetCount - 1 do
    Node.Assign(Source.GetChildByIndex(I), False);
end;
{ @end $898270 }

{ @routine $8982D4 TOSWParserStruct_SaveToBinStream }
function TOSWParserStruct.SaveToBinStream(Stream: TStream): Boolean;
var
  N, I: Integer;
begin
  Result := True;
  N := Length(Name);
  Stream.Write(N, SizeOf(N));
  if N > 0 then Stream.Write(Name[1], Length(Name));
  N := Length(Value);
  Stream.Write(N, SizeOf(N));
  if N > 0 then Stream.Write(Value[1], Length(Value));
  N := GetCount;
  Stream.Write(N, SizeOf(N));
  for I := 0 to N - 1 do
    GetChildByIndex(I).SaveToBinStream(Stream);
end;
{ @end $8982D4 }

{ @routine $8983A4 TOSWParserStruct_LoadFromBinStream }
function TOSWParserStruct.LoadFromBinStream(Stream: TStream): Boolean;
var
  N, I: Integer;
  {$IFDEF FPC}
  TmpName: AnsiString;
  {$ENDIF}
begin
  Clear;
  Result := True;
  N := 0;
  Stream.Read(N, SizeOf(N));
  {$IFDEF FPC}
  SetLength(TmpName, N);
  if N > 0 then Stream.Read(TmpName[1], N);
  Name := TmpName;
  {$ELSE}
  SetLength(Name, N);
  if N > 0 then Stream.Read(Name[1], N);
  {$ENDIF}
  N := 0;
  Stream.Read(N, SizeOf(N));
  SetLength(Value, N);
  if N > 0 then Stream.Read(Value[1], N);
  N := 0;
  Stream.Read(N, SizeOf(N));
  {$IFDEF FPC}
  if IsFastParserIndexEnabled and (N > 0) and (N <= 1048576) and (N > FChildren.Capacity) then
    FChildren.SetCapacity(N);
  {$ENDIF}
  for I := 0 to N - 1 do
  begin
    Result := TOSWParserStruct.Create(Self).LoadFromBinStream(Stream);
    if not Result then Break;
  end;
end;
{ @end $8983A4 }

{ @routine $898470 TOSWParserStruct_IndexOf }
function TOSWParserStruct.IndexOf(Child: TOSWParserStruct): Integer;
begin
  Result := FChildren.IndexOf(Child);
end;
{ @end $898470 }

procedure TOSWParserStruct.SwapChild(First, Second: TOSWParserStruct);
var
  I, J: Integer;
begin
  I := IndexOf(First);
  J := IndexOf(Second);
  if (I >= 0) and (J >= 0) and (I <> J) then
  begin
    FChildren.Exchange(I, J);
    {$IFDEF FPC}
    InvalidateChildIndex;
    {$ENDIF}
  end;
end;

{ @routine $89847C TOSWParserStruct_IsExists }
function TOSWParserStruct.IsExists(Key: AnsiString): Boolean;
var
  Node: TOSWParserStruct;
begin
  if Key = #0 then Node := Self else Node := GetChild(Key);
  Result := Node <> nil;
end;
{ @end $89847C }

{ @routine $8984F0 TOSWParserStruct_GetIndexByValue }
function TOSWParserStruct.GetIndexByValue(Value: AnsiString): Integer;
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  Result := -1;
  for I := 0 to GetCount - 1 do
  begin
    Child := GetChildByIndex(I);
    if SameText(Value, Child.Value) then
    begin
      Result := I;
      Break;
    end;
  end;
end;
{ @end $8984F0 }

{ @routine $89857C TOSWParserStruct_IsReferred }
function TOSWParserStruct.IsReferred: Boolean;
begin
  Result := (FComments <> nil) and ((FComments.FBefore <> '') or (FComments.FAfter <> ''));
end;
{ @end $89857C }

{ @routine $8985A0 TOSWParserStruct_GetRefKey }
function TOSWParserStruct.GetRefKey: AnsiString;
begin
  if FComments <> nil then Result := FComments.FAfter else Result := '';
end;
{ @end $8985A0 }

{ @routine $8985C8 TOSWParserStruct_SetRefKey }
procedure TOSWParserStruct.SetRefKey(const Text: AnsiString);
begin
  if FComments <> nil then
  begin
    FComments.FAfter := Text;
    if (FComments.FAfter = '') and (FComments.FBefore = '') then FreeAndNil(FComments);
  end
  else if Text <> '' then
  begin
    FComments := TOSWParserRef.Create;
    FComments.FAfter := Text;
  end;
end;
{ @end $8985C8 }

{ @routine $89861C TOSWParserStruct_GetRefURL }
function TOSWParserStruct.GetRefURL: AnsiString;
begin
  if FComments <> nil then Result := FComments.FBefore else Result := '';
end;
{ @end $89861C }

{ @routine $898644 TOSWParserStruct_SetRefURL }
procedure TOSWParserStruct.SetRefURL(const Text: AnsiString);
begin
  if FComments <> nil then
  begin
    FComments.FBefore := Text;
    if (FComments.FAfter = '') and (FComments.FBefore = '') then FreeAndNil(FComments);
  end
  else if Text <> '' then
  begin
    FComments := TOSWParserRef.Create;
    FComments.FBefore := Text;
  end;
end;
{ @end $898644 }

function TOSWParserStruct.GetAbsOwner: TOSWParserStruct;
begin
  if FParent <> nil then Result := FParent.GetAbsOwner else Result := Self;
end;

{$IFDEF FPC}
procedure TOSWParserEx.InvalidateSectionIndex;
begin
  FSectionHashDirty := True;
  FPendingSectionIdx := -1;
end;

procedure TOSWParserEx.InsertSectionIntoHash(const SectionName: AnsiString; SectionIdx: Integer);
var
  Cap, OldCap, I, ExistingIdx: Integer;
  H, Slot, Mask: LongWord;
  OldSlots: array of TSectionHashSlot;
  Items: PPointerObjectList;
begin
  Cap := Length(FSectionHashSlots);
  if Cap = 0 then
  begin
    RebuildSectionIndex;
    Exit;
  end;
  if (FSectionHashCount + 1) * 8 > Cap * 5 then
  begin
    OldSlots := FSectionHashSlots;
    OldCap := Cap;
    Cap := Cap shl 1;
    SetLength(FSectionHashSlots, Cap);
    for I := 0 to Cap - 1 do
    begin
      FSectionHashSlots[I].Hash := 0;
      FSectionHashSlots[I].SectionIdx := -1;
    end;
    Mask := LongWord(Cap - 1);
    FSectionHashMask := Mask;
    for I := 0 to OldCap - 1 do
    begin
      ExistingIdx := OldSlots[I].SectionIdx;
      if ExistingIdx >= 0 then
      begin
        H := OldSlots[I].Hash;
        Slot := H and Mask;
        while FSectionHashSlots[Slot].SectionIdx >= 0 do
          Slot := (Slot + 1) and Mask;
        FSectionHashSlots[Slot].Hash := H;
        FSectionHashSlots[Slot].SectionIdx := ExistingIdx;
      end;
    end;
  end;
  Mask := FSectionHashMask;
  H := SerializerHashCI(SectionName);
  Slot := H and Mask;
  Items := FNodes.List;
  while True do
  begin
    ExistingIdx := FSectionHashSlots[Slot].SectionIdx;
    if ExistingIdx < 0 then
    begin
      FSectionHashSlots[Slot].Hash := H;
      FSectionHashSlots[Slot].SectionIdx := SectionIdx;
      Inc(FSectionHashCount);
      Exit;
    end;
    if (FSectionHashSlots[Slot].Hash = H) and
       SerializerSameText(TOSWParserStruct(Items^[ExistingIdx]).FName, SectionName) then
      Exit;
    Slot := (Slot + 1) and Mask;
  end;
end;

procedure TOSWParserEx.RebuildSectionIndex;
var
  Cnt, Cap, I, ExistingIdx: Integer;
  H, Slot, Mask: LongWord;
  Items: PPointerObjectList;
  Sec: TOSWParserStruct;
begin
  Cnt := FNodes.Count;
  FSectionHashDirty := False;
  FPendingSectionIdx := -1;
  FSectionHashCount := 0;
  if Cnt < cParserHashThreshold then
  begin
    FSectionHashSlots := nil;
    FSectionHashMask := 0;
    Exit;
  end;
  Cap := 32;
  while Cap < Cnt * 2 do
    Cap := Cap shl 1;
  SetLength(FSectionHashSlots, Cap);
  for I := 0 to Cap - 1 do
  begin
    FSectionHashSlots[I].Hash := 0;
    FSectionHashSlots[I].SectionIdx := -1;
  end;
  Mask := LongWord(Cap - 1);
  FSectionHashMask := Mask;
  Items := FNodes.List;
  for I := 0 to Cnt - 1 do
  begin
    Sec := TOSWParserStruct(Items^[I]);
    H := SerializerHashCI(Sec.FName);
    Slot := H and Mask;
    while True do
    begin
      ExistingIdx := FSectionHashSlots[Slot].SectionIdx;
      if ExistingIdx < 0 then
      begin
        FSectionHashSlots[Slot].Hash := H;
        FSectionHashSlots[Slot].SectionIdx := I;
        Inc(FSectionHashCount);
        Break;
      end;
      if (FSectionHashSlots[Slot].Hash = H) and
         SerializerSameText(TOSWParserStruct(Items^[ExistingIdx]).FName, Sec.FName) then
        Break;
      Slot := (Slot + 1) and Mask;
    end;
  end;
end;

procedure TOSWParserEx.OnSectionRenamed(Section: TOSWParserStruct; const OldName, NewName: AnsiString);
var
  Idx: Integer;
begin
  if not IsFastParserIndexEnabled then
  begin
    InvalidateSectionIndex;
    Exit;
  end;
  if (OldName = '') and (FPendingSectionIdx >= 0) and (FPendingSectionIdx < FNodes.Count) and
     (FNodes.List^[FPendingSectionIdx] = Section) then
  begin
    Idx := FPendingSectionIdx;
    FPendingSectionIdx := -1;
    if (Length(FSectionHashSlots) > 0) and (not FSectionHashDirty) then
      InsertSectionIntoHash(NewName, Idx);
  end
  else
    InvalidateSectionIndex;
end;

function TOSWParserEx.FindSectionDirect(const SectionName: AnsiString): TOSWParserStruct;
var
  Cnt, I, Idx: Integer;
  Items: PPointerObjectList;
  H, Slot, Mask: LongWord;
  Candidate: TOSWParserStruct;
begin
  Cnt := FNodes.Count;
  if Cnt = 0 then
  begin
    Result := nil;
    Exit;
  end;
  Items := FNodes.List;
  if (not IsFastParserIndexEnabled) or (Cnt < cParserHashThreshold) then
  begin
    for I := 0 to Cnt - 1 do
    begin
      Candidate := TOSWParserStruct(Items^[I]);
      if SerializerSameText(Candidate.FName, SectionName) then
      begin
        Result := Candidate;
        Exit;
      end;
    end;
    Result := nil;
    Exit;
  end;
  if FSectionHashDirty or (Length(FSectionHashSlots) = 0) then
    RebuildSectionIndex
  else if FPendingSectionIdx >= 0 then
  begin
    Idx := FPendingSectionIdx;
    FPendingSectionIdx := -1;
    if Idx < Cnt then
      InsertSectionIntoHash(TOSWParserStruct(Items^[Idx]).FName, Idx);
  end;
  H := SerializerHashCI(SectionName);
  Mask := FSectionHashMask;
  Slot := H and Mask;
  while True do
  begin
    Idx := FSectionHashSlots[Slot].SectionIdx;
    if Idx < 0 then
    begin
      Result := nil;
      Exit;
    end;
    if FSectionHashSlots[Slot].Hash = H then
    begin
      Candidate := TOSWParserStruct(Items^[Idx]);
      if SerializerSameText(Candidate.FName, SectionName) then
      begin
        Result := Candidate;
        Exit;
      end;
    end;
    Slot := (Slot + 1) and Mask;
  end;
end;
{$ENDIF}

{ @routine $898698 TOSWParserEx_Clear }
procedure TOSWParserEx.Clear;
{$IFDEF FPC}
var
  I: Integer;
begin
  for I := 0 to FNodes.Count - 1 do
    TOSWParserStruct(FNodes.List^[I])._Free;
  FNodes.Clear;
  FSectionHashSlots := nil;
  FSectionHashMask := 0;
  FSectionHashCount := 0;
  FPendingSectionIdx := -1;
  FSectionHashDirty := False;
end;
{$ELSE}
begin
  while FNodes.Count <> 0 do TObject(FNodes.Get(0)).Free;
  FNodes.Clear;
end;
{$ENDIF}
{ @end $898698 }

{ @routine $8986C0 TOSWParserEx_Create }
constructor TOSWParserEx.Create;
begin
  FErrorLine := -1;
  FNodes := TPersistentObjectList.Create;
  FNodes.ReleaseStorageOnClear := False;
  FUseNewStyleKeys := True;
  FWriteMode := psWrite;
  {$IFDEF FPC}
  FSectionHashSlots := nil;
  FSectionHashMask := 0;
  FSectionHashCount := 0;
  FPendingSectionIdx := -1;
  FSectionHashDirty := False;
  {$ENDIF}
end;
{ @end $8986C0 }

{ @routine $898714 TOSWParserEx_Destroy }
destructor TOSWParserEx.Destroy;
begin
  Clear;
  FNodes.Free;
  FErrorLine := -1;
  inherited Destroy;
end;
{ @end $898714 }

type
  TLexemeKind = (lkAssignment, lkUnused, lkComment, lkText, lkDirective, lkReference); // @size $01
  TLexeme = record // @size $14
    Key: AnsiString; // @offset $00
    Value: AnsiString; // @offset $04
    ReferenceURL: AnsiString; // @offset $08
    ReferenceKey: AnsiString; // @offset $0C
    Kind: TLexemeKind; // @offset $10
  end;

function GetLexeme(const Text: AnsiString): TLexeme; forward; // @addr $898844

{ @routine $898788 ReferStruct }
function ReferStruct(Node: TOSWParserStruct): Boolean;
var
  ReferenceParser: TOSWParserEx;
  ReferenceNode: TOSWParserStruct;
begin
  if (Node <> nil) and Node.IsReferred then
  begin
    BeginReferParser;
    if Node.GetRefURL = '' then
      ReferenceParser := Node.FParser
    else
      ReferenceParser := GetOrCreateReferParser(Node.GetRefURL);
    if ReferenceParser <> nil then
    begin
      ReferenceNode := ReferenceParser.GetChildSection(Node.GetRefKey);
      if ReferenceNode <> nil then
      begin
        Node.Assign(ReferenceNode, True);
        Result := True;
      end
      else
        Result := False;
    end
    else
      Result := False;
    EndReferParser;
  end
  else
    Result := False;
end;
{ @end $898788 }

{ @routine $898844 GetLexeme }
{$IFDEF FPC}
procedure ParseLexemeFast(const Text: AnsiString; var Lex: TLexeme);
var
  CloseBrace, OpenBrace, EqPos, ColonPos, N, StartIdx, EndIdx, I: Integer;
  S1, E1, S2, E2: Integer;
  Line, ReferenceText: AnsiString;
  P: PAnsiChar;

  procedure AssignTrimmedSlice(Base: PAnsiChar; AStart, AEnd: Integer; out Dest: AnsiString); inline;
  begin
    while (AStart <= AEnd) and (Base[AStart - 1] <= ' ') do Inc(AStart);
    while (AEnd >= AStart) and (Base[AEnd - 1] <= ' ') do Dec(AEnd);
    if AStart > AEnd then
      Dest := ''
    else
      SetString(Dest, Base + (AStart - 1), AEnd - AStart + 1);
  end;

begin
  Lex.Key := '';
  Lex.Value := '';
  Lex.ReferenceURL := '';
  Lex.ReferenceKey := '';
  Lex.Kind := lkComment;
  N := Length(Text);
  if N = 0 then Exit;
  P := PAnsiChar(Text);
  StartIdx := 1;
  while (StartIdx <= N) and (P[StartIdx - 1] <= ' ') do
    Inc(StartIdx);
  if (StartIdx > N) or (P[StartIdx - 1] = '/') then
    Exit;
  EndIdx := N;
  while (EndIdx >= StartIdx) and (P[EndIdx - 1] <= ' ') do
    Dec(EndIdx);

  Lex.Kind := lkText;
  { Single pass over trimmed bounds to locate first '{', '=', ':' }
  OpenBrace := 0;
  EqPos := 0;
  ColonPos := 0;
  for I := StartIdx to EndIdx do
  begin
    case P[I - 1] of
      '{': if OpenBrace = 0 then OpenBrace := I;
      '=': if EqPos = 0 then EqPos := I;
      ':': if ColonPos = 0 then ColonPos := I;
    end;
  end;

  if OpenBrace <> 0 then
  begin
    CloseBrace := 0;
    for I := StartIdx to EndIdx do
      if P[I - 1] = '}' then
      begin
        CloseBrace := I;
        Break;
      end;
    if CloseBrace <> 0 then
    begin
      AssignTrimmedSlice(P, OpenBrace + 1, CloseBrace - 1, ReferenceText);
      if GetRefers(ReferenceText, Lex.ReferenceURL, Lex.ReferenceKey) then
      begin
        { Reconstruct line without reference block }
        S1 := StartIdx; E1 := OpenBrace - 1;
        while (S1 <= E1) and (P[S1 - 1] <= ' ') do Inc(S1);
        while (E1 >= S1) and (P[E1 - 1] <= ' ') do Dec(E1);
        S2 := CloseBrace + 1; E2 := EndIdx;
        while (S2 <= E2) and (P[S2 - 1] <= ' ') do Inc(S2);
        while (E2 >= S2) and (P[E2 - 1] <= ' ') do Dec(E2);
        if (S1 <= E1) and (S2 <= E2) then
        begin
          SetLength(Line, (E1 - S1 + 1) + (E2 - S2 + 1));
          Move(P[S1 - 1], Line[1], E1 - S1 + 1);
          Move(P[S2 - 1], Line[E1 - S1 + 2], E2 - S2 + 1);
        end
        else if S1 <= E1 then
          SetString(Line, P + (S1 - 1), E1 - S1 + 1)
        else if S2 <= E2 then
          SetString(Line, P + (S2 - 1), E2 - S2 + 1)
        else
          Line := '';
        P := PAnsiChar(Line);
        StartIdx := 1;
        EndIdx := Length(Line);
        Lex.Kind := lkReference;
        EqPos := 0;
        ColonPos := 0;
        for I := StartIdx to EndIdx do
        begin
          if (EqPos = 0) and (P[I - 1] = '=') then EqPos := I
          else if (ColonPos = 0) and (P[I - 1] = ':') then ColonPos := I;
        end;
      end;
    end;
  end;

  if EqPos <> 0 then
  begin
    AssignTrimmedSlice(P, EqPos + 1, EndIdx, Lex.Value);
    AssignTrimmedSlice(P, StartIdx, EqPos - 1, Lex.Key);
    ReplaceBracketsWithDots(Lex.Key);
    Lex.Kind := lkAssignment;
  end
  else if ColonPos <> 0 then
  begin
    AssignTrimmedSlice(P, ColonPos + 1, EndIdx, Lex.Key);
    AssignTrimmedSlice(P, StartIdx, ColonPos - 1, Lex.Value);
    ReplaceBracketsWithDots(Lex.Value);
    Lex.Kind := lkDirective;
  end
  else
  begin
    if StartIdx <= EndIdx then
      SetString(Lex.Key, P + (StartIdx - 1), EndIdx - StartIdx + 1)
    else
      Lex.Key := '';
    if SerializerSameText(Lex.Key, 'section.begin') or SerializerSameText(Lex.Key, 'section.end') or
       SerializerSameText(Lex.Key, 'struct.begin') or SerializerSameText(Lex.Key, 'struct.end') then
      Lex.Kind := lkDirective;
  end;
end;

function GetLexeme(const Text: AnsiString): TLexeme;
begin
  ParseLexemeFast(Text, Result);
end;
{$ELSE}
function GetLexeme(const Text: AnsiString): TLexeme;
var
  CloseBrace, Separator, N: Integer;
  Line, ReferenceText: AnsiString;
begin
  Result.Key := '';
  Result.Value := '';
  Result.ReferenceURL := '';
  Result.ReferenceKey := '';
  Result.Kind := lkComment;
  Line := Trim(Text);
  N := Length(Line);
  if (N <> 0) and (Line[1] <> '/') then
  begin
    Result.Kind := lkText;
    Separator := Pos('{', Line);
    if Separator <> 0 then
    begin
      CloseBrace := Pos('}', Line);
      if CloseBrace <> 0 then
      begin
        ReferenceText := Trim(Copy(Line, Separator + 1, CloseBrace - Separator - 1));
        if GetRefers(ReferenceText, Result.ReferenceURL, Result.ReferenceKey) then
        begin
          Line := Trim(Copy(Line, 1, Separator - 1)) + Trim(Copy(Line, CloseBrace + 1, N - CloseBrace));
          N := Length(Line);
          Result.Kind := lkReference;
        end;
      end;
    end;
    Separator := Pos('=', Line);
    if Separator <> 0 then
    begin
      Result.Value := Trim(Copy(Line, Separator + 1, N - Separator));
      Result.Key := Trim(Copy(Line, 1, Separator - 1));
      Result.Key := StringReplace(Result.Key, '[', '.', [rfReplaceAll]);
      Result.Key := StringReplace(Result.Key, ']', '.', [rfReplaceAll]);
      Result.Kind := lkAssignment;
    end
    else
    begin
      Separator := Pos(':', Line);
      if Separator <> 0 then
      begin
        Result.Key := Trim(Copy(Line, Separator + 1, N - Separator));
        Result.Value := Trim(Copy(Line, 1, Separator - 1));
        Result.Value := StringReplace(Result.Value, '[', '.', [rfReplaceAll]);
        Result.Value := StringReplace(Result.Value, ']', '.', [rfReplaceAll]);
        Result.Kind := lkDirective;
      end
      else if SameText(Line, 'section.begin') or SameText(Line, 'section.end') or
        SameText(Line, 'struct.begin') or SameText(Line, 'struct.end') then
      begin
        Result.Key := Line;
        Result.Kind := lkDirective;
      end
      else
        Result.Key := Line;
    end;
  end;
end;
{$ENDIF}
{ @end $898844 }

{ @routine $898C28 GetStruct }
function GetStruct(const Key: AnsiString; Parent: TOSWParserStruct; URL, ReferenceKey: AnsiString): TOSWParserStruct;
var
  Part, Path: AnsiString;
  Start, Dot: Integer;
begin
  Result := Parent;
  {$IFDEF FPC}
  if (Length(Key) > 0) and (Key[1] > ' ') and (Key[Length(Key)] > ' ') then
    Path := Key
  else
    Path := Trim(Key);
  {$ELSE}
  Path := Trim(Key);
  {$ENDIF}
  if Path = '' then
    Result := nil
  else
  begin
    Start := 1;
    Dot := PosEx('.', Path, Start);
    while Dot <> 0 do
    begin
      Part := Copy(Path, Start, Dot - Start);
      if Part <> '' then Result := Result.{$IFDEF FPC}AddSingleChild(Trim(Part)){$ELSE}AddChild(Part){$ENDIF};
      Start := Dot + 1;
      Dot := PosEx('.', Path, Start);
    end;
    if Start = 1 then
      Result := Result.{$IFDEF FPC}AddSingleChild(Path){$ELSE}AddChild(Path){$ENDIF}
    else
    begin
      Part := Copy(Path, Start, Length(Path));
      if Part <> '' then Result := Result.{$IFDEF FPC}AddSingleChild(Trim(Part)){$ELSE}AddChild(Part){$ENDIF};
    end;
    Result.SetRefURL(URL);
    Result.SetRefKey(ReferenceKey);
    if Result.IsReferred then ReferStruct(Result);
  end;
end;
{ @end $898C28 }

{ @routine $898D6C ParseStruct }
function ParseStruct(Node: TOSWParserStruct; Lines: TStrings; StartLine: Integer; var LastLine: Integer): Boolean;
var
  I{$IFDEF FPC}, LineCount{$ENDIF}: Integer;
  Lexeme: TLexeme;
  Child: TOSWParserStruct;
begin
  Result := False;
  if (Node <> nil) and (Lines <> nil) then
  begin
    {$IFDEF FPC}
    LineCount := Lines.Count;
    LastLine := LineCount - 1;
    I := StartLine;
    while I < LineCount do
    begin
      ParseLexemeFast(Lines[I], Lexeme);
      if Lexeme.Kind = lkComment then
      begin
        Inc(I);
        Continue;
      end;
      if Lexeme.Kind = lkDirective then
      begin
        Result := False;
        if SerializerSameText(Lexeme.Key, 'struct.end') then
        begin
          Result := True;
          LastLine := I;
          Exit;
        end;
        if SerializerSameText(Lexeme.Key, 'struct.begin') then
        begin
          Child := GetStruct(Lexeme.Value, Node, Lexeme.ReferenceURL, Lexeme.ReferenceKey);
          Result := ParseStruct(Child, Lines, I + 1, LastLine);
          if Result then I := LastLine;
        end;
        if not Result then Exit;
      end;
      if Lexeme.Kind = lkAssignment then
      begin
        Child := GetStruct(Lexeme.Key, Node, Lexeme.ReferenceURL, Lexeme.ReferenceKey);
        if Child <> nil then Child.Value := Lexeme.Value;
      end;
      Inc(I);
    end;
    {$ELSE}
    LastLine := Lines.Count - 1;
    I := StartLine;
    while I < Lines.Count do
    begin
      Lexeme := GetLexeme(Lines[I]);
      if Lexeme.Kind = lkComment then
      begin
        Inc(I);
        Continue;
      end;
      if Lexeme.Kind = lkDirective then
      begin
        Result := False;
        if SameText(Lexeme.Key, 'struct.end') then
        begin
          Result := True;
          LastLine := I;
          Exit;
        end;
        if SameText(Lexeme.Key, 'struct.begin') then
        begin
          Child := GetStruct(Lexeme.Value, Node, Lexeme.ReferenceURL, Lexeme.ReferenceKey);
          Result := ParseStruct(Child, Lines, I + 1, LastLine);
          if Result then I := LastLine;
        end;
        if not Result then Exit;
      end;
      if Lexeme.Kind = lkAssignment then
      begin
        Child := GetStruct(Lexeme.Key, Node, Lexeme.ReferenceURL, Lexeme.ReferenceKey);
        if Child <> nil then Child.Value := Lexeme.Value;
      end;
      Inc(I);
    end;
    {$ENDIF}
    Result := False;
  end;
end;
{ @end $898D6C }

{ @routine $898F04 ParseSection }
function ParseSection(Node: TOSWParserStruct; Lines: TStrings; StartLine: Integer; var LastLine: Integer): Boolean;
var
  I{$IFDEF FPC}, LineCount{$ENDIF}: Integer;
  Lexeme: TLexeme;
  Child: TOSWParserStruct;
begin
  Result := False;
  if (Node <> nil) and (Lines <> nil) then
  begin
    {$IFDEF FPC}
    LineCount := Lines.Count;
    LastLine := LineCount - 1;
    I := StartLine;
    while I < LineCount do
    begin
      ParseLexemeFast(Lines[I], Lexeme);
      if Lexeme.Kind = lkComment then
      begin
        Inc(I);
        Continue;
      end;
      if Lexeme.Kind = lkDirective then
      begin
        Result := False;
        if SerializerSameText(Lexeme.Key, 'section.end') then
        begin
          Result := True;
          LastLine := I;
          Exit;
        end;
        if SerializerSameText(Lexeme.Key, 'struct.begin') then
        begin
          Child := GetStruct(Lexeme.Value, Node, Lexeme.ReferenceURL, Lexeme.ReferenceKey);
          Result := ParseStruct(Child, Lines, I + 1, LastLine);
          if Result then I := LastLine;
        end;
        if not Result then Exit;
      end;
      if Lexeme.Kind = lkAssignment then
      begin
        Child := GetStruct(Lexeme.Key, Node, Lexeme.ReferenceURL, Lexeme.ReferenceKey);
        if Child <> nil then Child.Value := Lexeme.Value;
      end;
      Inc(I);
    end;
    {$ELSE}
    LastLine := Lines.Count - 1;
    I := StartLine;
    while I < Lines.Count do
    begin
      Lexeme := GetLexeme(Lines[I]);
      if Lexeme.Kind = lkComment then
      begin
        Inc(I);
        Continue;
      end;
      if Lexeme.Kind = lkDirective then
      begin
        Result := False;
        if SameText(Lexeme.Key, 'section.end') then
        begin
          Result := True;
          LastLine := I;
          Exit;
        end;
        if SameText(Lexeme.Key, 'struct.begin') then
        begin
          Child := GetStruct(Lexeme.Value, Node, Lexeme.ReferenceURL, Lexeme.ReferenceKey);
          Result := ParseStruct(Child, Lines, I + 1, LastLine);
          if Result then I := LastLine;
        end;
        if not Result then Exit;
      end;
      if Lexeme.Kind = lkAssignment then
      begin
        Child := GetStruct(Lexeme.Key, Node, Lexeme.ReferenceURL, Lexeme.ReferenceKey);
        if Child <> nil then Child.Value := Lexeme.Value;
      end;
      Inc(I);
    end;
    {$ENDIF}
    Result := False;
  end;
end;
{ @end $898F04 }

{ @routine $89909C TOSWParserEx_GetCount }
function TOSWParserEx.GetCount: Integer;
begin
  Result := FNodes.Count;
end;
{ @end $89909C }

{ @routine $8990A4 TOSWParserEx_GetSection }
function TOSWParserEx.GetSection(Index: Integer): TOSWParserStruct;
begin
  if (Index < 0) or (Index >= GetCount) then
  begin
    Result := nil;
    Exit;
  end;
  Result := TOSWParserStruct(FNodes.Get(Index));
end;
{ @end $8990A4 }

{ @routine $8990CC TOSWParserEx_LoadFromFile }
function TOSWParserEx.LoadFromFile(FileName: AnsiString): Boolean;
var
  Stream: TStream;
begin
  Result := False;
  Clear;
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyNone, False);
    if Stream <> nil then
      try
        Result := LoadFromStream(Stream);
      finally
        Stream.Free;
      end;
  end;
end;
{ @end $8990CC }

{ @routine $89917C TOSWParserEx_LoadFromStream }
function TOSWParserEx.LoadFromStream(Stream: TStream): Boolean;
var
  Lines: TStringList;
  NextLine, I, J: Integer;
  Position: Int64;
  ReferenceParser: TOSWParserEx;
  ReferenceNode, Node: TOSWParserStruct;
  Lexeme: TLexeme;
begin
  Clear;
  Result := False;
  if not Assigned(Stream) then Exit;
  FWriteMode := psRead;
  Position := Stream.Position;
  Result := LoadFromBinStream(Stream);
  if not Result then
  begin
    Stream.Seek(Position, soBeginning);
    Lines := TStringList.Create;
    Lines.LoadFromStream(Stream);
    BeginReferParser;
    I := 0;
    Result := True;
    while I < Lines.Count do
    begin
      {$IFDEF FPC}
      ParseLexemeFast(Lines[I], Lexeme);
      {$ELSE}
      Lexeme := GetLexeme(Lines[I]);
      {$ENDIF}
      if Lexeme.Kind = lkComment then
      begin
        Inc(I);
        Continue;
      end;
      if Lexeme.Kind = lkDirective then
      begin
        Result := {$IFDEF FPC}SerializerSameText{$ELSE}SameText{$ENDIF}(Lexeme.Key, 'section.begin');
        if Result then
        begin
          Result := ParseSection(AddSection(nil, Lexeme.Value, Lexeme.ReferenceURL, Lexeme.ReferenceKey),
            Lines, I + 1, NextLine);
          I := NextLine;
        end;
        if not Result then
        begin
          FErrorLine := NextLine;
          Break;
        end;
      end
      else if (Lexeme.Kind = lkReference) and (Lexeme.ReferenceURL <> '') then
      begin
        ReferenceParser := GetOrCreateReferParser(Lexeme.ReferenceURL);
        if Lexeme.ReferenceKey <> '' then
        begin
          ReferenceNode := ReferenceParser.GetChildSection(Lexeme.ReferenceKey);
          if ReferenceNode <> nil then
          begin
            Node := AddSection(nil, ReferenceNode.Name, '', '');
            Node.Assign(ReferenceNode, True);
          end;
        end
        else
          for J := 0 to ReferenceParser.GetCount - 1 do
          begin
            Node := AddSection(nil, ReferenceParser.GetSection(J).Name, '', '');
            Node.Assign(ReferenceParser.GetSection(J), True);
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
    EndReferParser;
    Lines.Free;
    if not Result then
    begin
      {$IFNDEF UTILITY}eLog('Parser load error: line %d', [FErrorLine]){$ENDIF};
      Clear;
    end;
  end;
end;
{ @end $89917C }

{ @routine $89940C TOSWParserEx_SaveToFile }
function TOSWParserEx.SaveToFile(FileName: AnsiString): Boolean;
var
  Stream: TStream;
  Path: AnsiString;
begin
  Result := False;
  Path := ExtractFileDir(FileName);
  if (Path = '') or CreateDirectories(Path) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    if Stream <> nil then
      try
        Result := SaveToStream(Stream);
      finally
        Stream.Free;
      end;
  end;
end;
{ @end $89940C }

{ @routine $899740 TOSWParserEx_PrintStruct }
procedure TOSWParserEx.PrintStruct(Node: TOSWParserStruct; Stream: TStream; Indent: AnsiString);
var
  I: Integer;
  Line: AnsiString;

  // @nested $8994D0 GetKeyPath_NewStyle
  function GetKeyPath_NewStyle(Child: TOSWParserStruct): AnsiString; // @addr $8994D0
  begin
    Result := Child.Name;
    if IsInteger(Result) then
    begin
      Result := '[' + Result + ']';
      if (Child.FParent <> nil) and (Child.FParent.GetCount = 1) then
        Result := GetKeyPath_NewStyle(Child.FParent) + Result;
    end
    else if (Child.FParent <> nil) and (Child.FParent.GetCount = 1) then
    begin
      if Child.FParent.FParent <> nil then
        Result := GetKeyPath_NewStyle(Child.FParent) + '.' + Result
      else
        Result := GetKeyPath_NewStyle(Child.FParent) + Result;
    end;
  end;

  // @nested $8995F8 GetKeyPath_OldStyle
  function GetKeyPath_OldStyle(Child: TOSWParserStruct): AnsiString; // @addr $8995F8
  begin
    Result := Child.Name;
    if IsInteger(Result) then
    begin
      Result := '[' + Result + ']';
      if Child.FParent <> nil then
      begin
        if Child.FParent.FParent <> nil then
          Result := GetKeyPath_OldStyle(Child.FParent) + '' + Result
        else
          Result := GetKeyPath_OldStyle(Child.FParent) + '' + Result;
      end;
    end
    else if Child.FParent <> nil then
    begin
      if Child.FParent.FParent <> nil then
        Result := GetKeyPath_OldStyle(Child.FParent) + '.' + Result
      else
        Result := GetKeyPath_OldStyle(Child.FParent) + '' + Result;
    end;
  end;

begin
  if Node.Value <> #0 then
  begin
    if FUseNewStyleKeys then
      Line := Indent + GetKeyPath_NewStyle(Node) + ' = ' + Node.Value
    else
      Line := Indent + GetKeyPath_OldStyle(Node) + ' = ' + Node.Value;
    Stream.Write(Line[1], Length(Line));
  end;
  if Node.GetCount = 0 then Exit;
  if Node.GetCount = 1 then
  begin
    PrintStruct(Node.GetChildByIndex(0), Stream, Indent);
    Exit;
  end;
  if FUseNewStyleKeys then
  begin
    Line := Indent + GetKeyPath_NewStyle(Node) + ' : ' + 'struct.begin';
    if Node.IsReferred then
    begin
      Line := Line + ' {';
      if (Node.GetRefURL <> '') and (Node.GetRefKey <> '') then
        Line := Line + 'refurl=' + Node.GetRefURL + '; ' + 'refkey=' + Node.GetRefKey
      else if Node.GetRefURL <> '' then
        Line := Line + 'refurl=' + Node.GetRefURL
      else if Node.GetRefKey <> '' then
        Line := Line + 'refkey=' + Node.GetRefKey;
      Line := Line + '}';
    end;
    Stream.Write(Line[1], Length(Line));
    Line := Indent + '   ';
    for I := 0 to Node.GetCount - 1 do
      PrintStruct(Node.GetChildByIndex(I), Stream, Line);
    Line := Indent + 'struct.end';
    Stream.Write(Line[1], Length(Line));
  end
  else
    for I := 0 to Node.GetCount - 1 do
      PrintStruct(Node.GetChildByIndex(I), Stream, Indent);
end;
{ @end $899740 }

{ @routine $899ADC TOSWParserEx_SaveToStream }
function TOSWParserEx.SaveToStream(Stream: TStream): Boolean;
var
  I, J: Integer;
  Node: TOSWParserStruct;
  Line: AnsiString;
begin
  Result := False;
  if Stream <> nil then
  begin
    FWriteMode := psWrite;
    for I := 0 to FNodes.Count - 1 do
    begin
      Node := GetSection(I);
      Line := 'section.begin';
      if Node.Name <> '' then Line := Node.Name + ' : ' + Line;
      if Node.IsReferred then
      begin
        Line := Line + ' {';
        if (Node.GetRefURL <> '') and (Node.GetRefKey <> '') then
          Line := Line + 'refurl=' + Node.GetRefURL + '; ' + 'refkey=' + Node.GetRefKey
        else if Node.GetRefURL <> '' then
          Line := Line + 'refurl=' + Node.GetRefURL
        else if Node.GetRefKey <> '' then
          Line := Line + 'refkey=' + Node.GetRefKey;
        Line := Line + '}';
      end;
      Stream.Write(Line[1], Length(Line));
      for J := 0 to Node.GetCount - 1 do
      begin
        Line := #13#10'   ';
        PrintStruct(Node.GetChildByIndex(J), Stream, Line);
      end;
      Line := #13#10'section.end'#13#10#13#10;
      Stream.Write(Line[1], Length(Line));
    end;
    Result := True;
  end;
end;
{ @end $899ADC }

{ @routine $899DAC TOSWParserEx__RemoveSection }
procedure TOSWParserEx._RemoveSection(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FNodes.Remove(Node);
    {$IFDEF FPC}
    InvalidateSectionIndex;
    {$ENDIF}
  end;
end;
{ @end $899DAC }

procedure TOSWParserEx.SetParserState(Value: TParserState);
begin
  FWriteMode := Value;
end;

{ @routine $899DBC TOSWParserEx_AddSection }
function TOSWParserEx.AddSection(Node: TOSWParserStruct; Name, Value, Comment: AnsiString): TOSWParserStruct;
{$IFDEF FPC}
var
  NewIdx, PrevIdx: Integer;
{$ENDIF}
begin
  if Node = nil then Node := TOSWParserStruct.Create(nil);
  Result := Node;
  if Self <> Node.FParser then
  begin
    if Node.FParent <> nil then Node.FParent._RemoveChild(Node);
    Node.FParser := Self;
    {$IFDEF FPC}
    NewIdx := FNodes.Add(Node);
    if (Length(FSectionHashSlots) > 0) and (not FSectionHashDirty) then
    begin
      if not IsFastParserIndexEnabled then
        InvalidateSectionIndex
      else
      begin
        if FPendingSectionIdx >= 0 then
        begin
          PrevIdx := FPendingSectionIdx;
          FPendingSectionIdx := -1;
          if PrevIdx < FNodes.Count then
            InsertSectionIntoHash(TOSWParserStruct(FNodes.List^[PrevIdx]).FName, PrevIdx);
        end;
        if Node.FName <> '' then
          InsertSectionIntoHash(Node.FName, NewIdx)
        else
          FPendingSectionIdx := NewIdx;
      end;
    end;
    {$ELSE}
    FNodes.Add(Node);
    {$ENDIF}
    Result.Name := Name;
    Result.SetRefURL(Value);
    Result.SetRefKey(Comment);
    if Result.IsReferred then ReferStruct(Result);
  end;
end;
{ @end $899DBC }

{ @routine $899E8C TOSWParserEx_SaveToBinStream }
function TOSWParserEx.SaveToBinStream(const Stream: TStream): Boolean;
var
  I, Count: Integer;
  Node: TOSWParserStruct;
begin
  {$IFDEF FPC}
  Result := True;
  {$ENDIF}
  Stream.Write(BinaryParserSignature, SizeOf(BinaryParserSignature));
  Count := GetCount;
  Stream.Write(Count, SizeOf(Count));
  for I := 0 to GetCount - 1 do
  begin
    Node := GetSection(I);
    Node.SaveToBinStream(Stream);
  end;
end;
{ @end $899E8C }

{ @routine $899EFC TOSWParserEx_LoadFromBinStream }
function TOSWParserEx.LoadFromBinStream(Stream: TStream): Boolean;
var
  Count, I: Integer;
  {$IFDEF FPC}
  Sig: array[0..3] of Byte;
  {$ELSE}
  SignatureByte: Byte;
  {$ENDIF}
begin
  Result := False;
  {$IFDEF FPC}
  if Stream.Read(Sig, SizeOf(Sig)) <> SizeOf(Sig) then
    Exit;
  for I := Low(BinaryParserSignature) to High(BinaryParserSignature) do
    if Sig[I] <> BinaryParserSignature[I] then
      Exit;
  {$ELSE}
  for I := Low(BinaryParserSignature) to High(BinaryParserSignature) do
  begin
    Stream.Read(SignatureByte, SizeOf(SignatureByte));
    if SignatureByte <> BinaryParserSignature[I] then
      Exit;
  end;
  {$ENDIF}
  Count := 0;
  Stream.Read(Count, SizeOf(Count));
  {$IFDEF FPC}
  if IsFastParserIndexEnabled and (Count > 0) and (Count <= 1048576) and (FNodes.Count + Count > FNodes.Capacity) then
    FNodes.SetCapacity(FNodes.Count + Count);
  {$ENDIF}
  for I := 0 to Count - 1 do
  begin
    Result := AddSection(nil, '', '', '').LoadFromBinStream(Stream);
    if not Result then
      Exit;
  end;
  Result := True;
end;
{ @end $899EFC }

function TOSWParserEx.SaveToBinFile(FileName: AnsiString): Boolean;
var
  Stream: TStream;
  Path: AnsiString;
begin
  Result := False;
  Path := ExtractFileDir(FileName);
  if (Path = '') or CreateDirectories(Path) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    if Stream <> nil then
      try
        Result := SaveToBinStream(Stream);
      finally
        Stream.Free;
      end;
  end;
end;

{ @routine $899F88 TOSWParserEx_GetChildSection }
function TOSWParserEx.GetChildSection(Key: AnsiString): TOSWParserStruct;
var
  Dot: Integer;
  Part, Rest, Path: AnsiString;
  Index: Integer;
  Name, Tail: AnsiString;
  N{$IFNDEF FPC}, I{$ENDIF}: Integer;
  Section: TOSWParserStruct;
begin
  Section := nil;
  Path := Key;
  N := Length(Path);
  if (N > 1) and ((Path[1] in [#9, ' ']) or (Path[N] in [#9, ' '])) then
  begin
    Path := Trim(Path);
    N := Length(Path);
  end;
  Dot := Pos('.', Path);
  if Dot > 0 then
  begin
    Part := Copy(Path, 1, Dot - 1);
    Rest := Copy(Path, Dot + 1, N - Dot);
  end
  else
  begin
    Part := Path;
    Rest := '';
  end;
  if {$IFDEF FPC}(Pos('[', Part) > 0) and (Pos(']', Part) > 0){$ELSE}IsDelimiterCharExists(Part, '[') and IsDelimiterCharExists(Part, ']'){$ENDIF} then
  begin
    Index := DoParseKeyIndices(Part, Name, Tail);
    Part := Name;
    if (Part = '') and (Index >= 0) and (GetCount > Index) then Section := GetSection(Index);
  end
  else
    Index := -1;
  if Section = nil then
  {$IFDEF FPC}
  begin
    Section := FindSectionDirect(Part);
    if (Section <> nil) and (Index >= 0) and (Section.FChildren.Count > Index) then
      Section := TOSWParserStruct(Section.FChildren[Index]);
  end;
  {$ELSE}
    for I := 0 to GetCount - 1 do
      if SameText(GetSection(I).Name, Part) then
      begin
        Section := GetSection(I);
        if (Index >= 0) and (Section.FChildren.Count > Index) then
          Section := TOSWParserStruct(Section.FChildren[Index]);
        Break;
      end;
  {$ENDIF}
  if Section <> nil then
  begin
    if Rest <> '' then Result := Section.GetChildWithInd(Rest)
    else Result := Section;
  end
  else Result := nil;
end;
{ @end $899F88 }

initialization
  LineBuffer := TStringList.Create;
  {$IFDEF LINUX}LineBuffer.TextLineBreakStyle := tlbsCRLF;{$ENDIF}
  ReferenceParsers := TPersistentObjectList.Create;
  ReferenceParsers.ReleaseStorageOnClear := False;

finalization
  LineBuffer.Free;
  ClearReferParser;
  ReferenceParsers.Free;

end.
