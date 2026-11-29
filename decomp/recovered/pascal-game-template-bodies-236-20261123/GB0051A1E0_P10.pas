unit GB0051A1E0_P10;
{ SYM TDSUnit.dep_0051A1E0 }
{ TAIL }
{ KEEPCLASS TC00519184 }
{ BIND Variants.@VarClear=420964 }
{ BIND Variants.@VarCopy=419F2C }
{ BIND Variants.@VarClr=419B00 }
interface
uses Variants;
type
  TDSTokenKinds = set of 0..55;
  TDSTokenTypes = set of 0..31;
  TDSParamFlags = set of 0..31;
  TDSPosition = record
    Line, Column: Integer;
  end;

  { DMScript lexer token: text at 8, token type at 0x14, source line/column at 0x15/0x19, kind at 0x20 }
  TDSToken = packed class(TObject)
  private
    F04: array[$04..$07] of Byte;      // 04..07: not identified here
    FText: string;                     // 08
    F0C: array[$0C..$13] of Byte;      // 0C..13: not identified here
    FTokenType: Byte;                  // 14
    FPosition: TDSPosition;            // 15: source line and column
    F1D: array[$1D..$1F] of Byte;      // 1D..1F: not identified here
    FKind: Byte;                       // 20
  end;

  { DMScript parser: current token at 0x24, look-ahead token at 0x28 }
  TDSParser = class(TObject)
  private
    F04: array[$04..$23] of Byte;      // 04..23: not identified here
    FToken: TDSToken;                  // 24
    FNextToken: TDSToken;              // 28
  public
    function dep_00517DB4(Kind: Byte): Boolean;
    function dep_00519134(Kind: Byte): Boolean;
  end;

  { _Unit179.TDSVariableInfo (VMT 0x5191D0, size 0x34; the TC<VMT-76 slot> name binds its class reference) }
  TDSType = class(TObject) end;
  TC00519184 = class(TObject)
  private
    FName: string;                     // 04
    FFlags: TDSParamFlags;             // 08
    FType: TDSType;                    // 0C
    F10: array[$10..$17] of Byte;      // 10..17: not identified here
    FDefault: Variant;                 // 18
    FDefaultKind: Integer;             // 28
    FPosition: TDSPosition;            // 2C
  end;
  TDSVariableInfo = TC00519184;

  { OSWPersistentClasses.TPersistentObjectList (VMT 0x89D228): Count at 0x0C }
  TPersistentObjectList = class(TObject)
  private
    FIntf: Pointer;
    FList: Pointer;
    FCount: Integer;
  public
    function dep_0089DD90(Item: TObject): Integer;
    function dep_0089DF30(Index: Integer): TObject;
    property Count: Integer read FCount;
  end;

  { _Unit179 DMScript unit compiler }
  TDSUnit = class(TObject)
  public
    function dep_00519484(Parser: TDSParser; Context: TObject; Flags: Integer): TDSType;
    function dep_00519638(Parser: TDSParser; Context: TObject; var Kind: Integer; var Value: Variant): Boolean;
    function dep_0051A1E0(Parser: TDSParser; List: TPersistentObjectList; Context: TObject;
      EndTokens: TDSTokenKinds; EndTypes: TDSTokenTypes): Boolean;
  end;

implementation

function TDSParser.dep_00517DB4(Kind: Byte): Boolean; begin Result := False; end;
function TDSParser.dep_00519134(Kind: Byte): Boolean; begin Result := False; end;
function TPersistentObjectList.dep_0089DD90(Item: TObject): Integer; begin Result := 0; end;
function TPersistentObjectList.dep_0089DF30(Index: Integer): TObject; begin Result := nil; end;
function TDSUnit.dep_00519484(Parser: TDSParser; Context: TObject; Flags: Integer): TDSType; begin Result := nil; end;
function TDSUnit.dep_00519638(Parser: TDSParser; Context: TObject; var Kind: Integer; var Value: Variant): Boolean;
begin Result := False; end;

{ Parses parameter declarations "[var|const] a, b: Type = Default; ..." into List until an end token }
function TDSUnit.dep_0051A1E0(Parser: TDSParser; List: TPersistentObjectList; Context: TObject;
  EndTokens: TDSTokenKinds; EndTypes: TDSTokenTypes): Boolean;
var
  Flags: TDSParamFlags;
  First, I: Integer;
  Info, Item: TDSVariableInfo;
  ParamType: TDSType;
  DefaultKind: Integer;
  Default: Variant;
begin
  Result := True;
  while not (Parser.FNextToken.FKind in EndTokens) and not (Parser.FNextToken.FTokenType in EndTypes) do
  begin
    Flags := [];
    if Parser.dep_00519134($16) then
      Flags := Flags + [4];
    if Parser.dep_00519134($17) then
      Flags := Flags + [3];
    First := List.Count;
    Result := False;
    repeat
      if not Parser.dep_00517DB4(5) then
        Exit;
      Info := TDSVariableInfo.Create;
      Info.FName := Parser.FToken.FText;
      Info.FFlags := Flags;
      Info.FPosition := Parser.FToken.FPosition;
      List.dep_0089DD90(Info);
    until not Parser.dep_00517DB4($16);
    ParamType := nil;
    if Parser.dep_00517DB4($12) then
    begin
      if List.Count - First = 0 then
        Exit;
      ParamType := dep_00519484(Parser, Context, 0);
      if ParamType = nil then
        Exit;
    end;
    VarClear(Default);
    DefaultKind := 0;
    if Parser.dep_00517DB4(8) then
      if not dep_00519638(Parser, Context, DefaultKind, Default) then
        Exit;
    for I := First to List.Count - 1 do
    begin
      Item := TDSVariableInfo(List.dep_0089DF30(I));
      Item.FType := ParamType;
      Item.FDefault := Default;
      Item.FDefaultKind := DefaultKind;
    end;
    Result := True;
    if not Parser.dep_00517DB4($13) then
      Exit;
  end;
end;

end.
