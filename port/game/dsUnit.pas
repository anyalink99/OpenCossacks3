unit dsUnit;
{$I oc3.inc}

{ Native unit dsUnit (IDR segment _Unit179): the script unit type TDSUnit (VMT 0x519248, size $38, parent
  dsBase.TDSTypeBase) with its constant-expression evaluator and declaration parsers, and the parameter record
  class TDSVariableInfo (VMT 0x5191D0, size $34). Written from the disassembly of decomp/game-g/cossacks.exe and
  this repository's decomp/ recovery. Overrides carry the names of the slots they replace (Sub_<VA of the
  introducing implementation>); the dsBase / dsCommon / DSTypeArray / DSTypeClass / GameUnit177 interfaces used
  here are listed in dsUnit.needs.json. Script values are Variants as in the game. }

interface

uses
  Classes, SysUtils, Variants, OSWPersistentClasses, dsCommon, dsBase, DSTypeArray, DSTypeClass, GameUnit177;

type
  TDSFlags = set of 0..31;                       { the 4-byte flag sets of the script objects }
  TDSTokenKindSet = set of 0..55;                { 7 bytes (0x51A9B8) }

  { TDSVariableInfo (VMT 0x5191D0): one parsed parameter of a declaration }
  TDSVariableInfo = class(TObject)
  public
    FName: string;                               { 04 }
    FFlags: TDSFlags;                            { 08 }
    FDataType: TDSTypeBase;                      { 0C }
    FReserved10: Integer;                        { 10 }
    FReserved14: Integer;                        { 14 }
    FDefault: Variant;                           { 18 }
    FDefaultType: TDSTypeBase;                   { 28 }
    FCaret: TPoint;                              { 2C }
  end;

  { TDSUnit (VMT 0x519248) }
  TDSUnit = class(TDSTypeBase)
  public
    FVariables: TDSBaseObjectList;               { 34 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override;  { 0x51929C slot $10 }
    constructor Sub_005192F8(const AName: string; AOwner: TDSBaseObject);                      { 0x5192F8 }
    destructor Destroy; override;                                                               { 0x51934C }
    procedure Sub_0051FBD4(Code: Byte; Value: TDSBaseObject); override;                         { 0x519454 slot $0C }
    function Sub_0051FB98: Byte; override;                                                      { 0x51937C slot $18 }
    procedure Sub_0051FBA8; override;                                                           { 0x5193E0 slot $20 }
    function Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject; override;       { 0x51938C slot $24 }
    procedure Sub_00519380(Item: TDSBaseObject); virtual;                                       { slot $2C add variable }
    function Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction; virtual;      { slot $30 AddFunction }
    function Sub_0051A620(const Text: string): TDSConstant; virtual;                            { slot $34 }
    function Sub_0051A6E8(const AName: string; DataType: TDSTypeBase; Value: Variant): TDSConstant; virtual; { $38 }
    function Sub_0051A468(const AName: string; Low, High: Integer; ElemType: TDSTypeBase): TDSTypeBase; virtual; { $3C }
    function Sub_0051A9CC(const AName: string; Kind: Byte; Ancestor, Unused: Integer): TDSTypeClass; virtual; { $40 }
    function Sub_0051A3D4(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable; virtual; { $44 }
    function Sub_0051A444(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable; virtual; { $48 }
    function Sub_00519418(Item: TDSBaseObject): Integer;                { IndexOf variable }
    function Sub_00519424(Index: Integer): TDSBaseObject;                                       { variable by index }
    function Sub_0051944C: Integer;                                                              { variable count }
    function Sub_00519484(Parser: TDSPasTokenizer; Context: TDSTypeBase; const AName: string): TDSTypeBase; { type }
    function Sub_00519638(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
      var Value: Variant): Boolean;                                                             { constant expression }
    function Sub_005196AC(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
      var Value: Variant): Boolean;                                                             { + - or xor }
    function Sub_005198B8(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
      var Value: Variant): Boolean;                                                             { and }
    function Sub_005199B4(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
      var Value: Variant): Boolean;                                                             { relations }
    function Sub_00519BAC(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
      var Value: Variant): Boolean;                                                             { boolean or / xor }
    function Sub_00519CE4(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
      var Value: Variant): Boolean;                                                             { * / div mod and shl shr }
    function Sub_00519F94(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
      var Value: Variant): Boolean;                                                             { factor }
    function Sub_0051A1E0(Parser: TDSPasTokenizer; List: TDSList; Context: TDSTypeBase;
      const EndTokens: TDSTokenKindSet; EndTypes: TDSFlags): Boolean;                          { parameter list }
    function Sub_0051A538(const Text: string; Constant: TDSConstant): Boolean;                 { set a constant }
    procedure Sub_0051AA28;                                                                     { clean variables }
    procedure Sub_0051AA34(Item: TDSBaseObject);                                                { remove variable }
  end;

implementation


const
  cDSFlags78: TDSFlags = [7, 8];                 { 0x51A440 / 0x51A534 / 0x51A788 / 0x51A9C4 / 0x51AA24 }
  cDSFlags178: TDSFlags = [1, 7, 8];             { 0x519348 }
  cDSNoEndTokens: TDSTokenKindSet = [];          { 0x51A9B8 }

{ 0x51929C }
constructor TDSUnit.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  FVariables := TDSBaseObjectList.Create(Self, True);
  inherited Create(AName, AFlags, AOwner);
end;

{ 0x5192F8 }
constructor TDSUnit.Sub_005192F8(const AName: string; AOwner: TDSBaseObject);
begin
  inherited Sub_0051FF3C(AName, cDSFlags178, AOwner, 0, 0, 0, 0);
end;

{ 0x51934C }
destructor TDSUnit.Destroy;
begin
  inherited Destroy;
  FVariables.Sub_0089E1B4;
end;

{ 0x51937C }
function TDSUnit.Sub_0051FB98: Byte;
begin
  Result := 2;
end;

{ 0x519380 }
procedure TDSUnit.Sub_00519380(Item: TDSBaseObject);
begin
  FVariables.Sub_0089DD90(Item);
end;

{ 0x51938C }
function TDSUnit.Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject;
begin
  if Kind = 0 then
    Result := FVariables.Sub_0051FD84(AName, True)
  else if Kind = 4 then
    Result := FVariables.Sub_0051FD84(AName, True)
  else
    Result := nil;
  if Result = nil then
    Result := inherited Sub_0051FBF0(AName, Kind, Mode);
end;

{ 0x5193E0 }
procedure TDSUnit.Sub_0051FBA8;
var
  I: Integer;
begin
  if 2 in FFlags then Exit;                     { test [+10], 4 }
  inherited Sub_0051FBA8;
  for I := Sub_0051944C - 1 downto 0 do
    Sub_00519424(I).Sub_0051FBA8;
end;

{ 0x519418 }
function TDSUnit.Sub_00519418(Item: TDSBaseObject): Integer;
begin
  Result := FVariables.Sub_0089DF38(Item);
end;

{ 0x519424 }
function TDSUnit.Sub_00519424(Index: Integer): TDSBaseObject;
begin
  if (Index < 0) or (Index >= Sub_0051944C) then
    Result := nil
  else
    Result := TDSBaseObject(FVariables.Sub_0089DF30(Index));
end;

{ 0x51944C }
function TDSUnit.Sub_0051944C: Integer;
begin
  Result := FVariables.Count;
end;

{ 0x519454 }
procedure TDSUnit.Sub_0051FBD4(Code: Byte; Value: TDSBaseObject);
begin
  if dsBase.Sub_0051F254(Value) then
    FVariables.Sub_0089E038(Value);
  inherited Sub_0051FBD4(Code, Value);
end;

{ 0x519484: an identifier names a type; 'array' '[' low '..' high ']' 'of' type builds an array type in the
  context (a TDSUnit or a TDSTypeCompileBase) }
function TDSUnit.Sub_00519484(Parser: TDSPasTokenizer; Context: TDSTypeBase; const AName: string): TDSTypeBase;
var
  Low, High: Integer;
  R: TDSTypeBase;
  T: TDSTypeBase;
  V: Variant;
begin
  if Context = nil then Context := Self;
  Result := nil;
  if Parser.Sub_00517DB4(5) then
    Result := Context.Sub_0051FCB0(Parser.FPasToken.FText)
  else if GameUnit177.Sub_00519134(Parser, $1C) and Parser.Sub_00517DB4($10) and
    Sub_00519638(Parser, Context, T, V) and dsBase.Sub_0051F2C8(T) then
  begin
    Low := V;
    if Parser.Sub_00517DB4($15) and Sub_00519638(Parser, Context, T, V) and dsBase.Sub_0051F2C8(T) then
    begin
      High := V;
      if (Low <= High) and Parser.Sub_00517DB4($11) and GameUnit177.Sub_00519134(Parser, 3) then
      begin
        R := Sub_00519484(Parser, Context, '');
        if R <> nil then
          if Context is TDSUnit then
            Result := TDSUnit(Context).Sub_0051A468(AName, Low, High, R)
          else if Context is TDSTypeCompileBase then
            Result := TDSTypeCompileBase(Context).Sub_0051F890(AName, 0, Low, High, R);
      end;
    end;
  end;
end;

{ 0x519638 }
function TDSUnit.Sub_00519638(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
  var Value: Variant): Boolean;
begin
  Result := False;
  try
    if not Sub_00519BAC(Parser, Context, DataType, Value) then Exit;
    Result := True;
  except
    Result := False;
    DataType := nil;
    Value := '';
  end;
end;

{ 0x5196AC }
function TDSUnit.Sub_005196AC(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
  var Value: Variant): Boolean;
var
  Op1, Op2: Byte;
  L10: TDSTypeBase;
  L20: Variant;
begin
  Result := Sub_00519CE4(Parser, Context, L10, L20);
  Op1 := Parser.FPasNextToken.FKind;
  Op2 := Parser.FPasNextToken.FOperator;
  while Result and ((Op1 in [$19, $1A]) or ((Op2 in [$1E, $1F]) and dsBase.Sub_0051F2C8(L10))) do
  begin
    Parser.Sub_00517C98;
    Result := False;
    if not Sub_00519CE4(Parser, Context, DataType, Value) then Break;
    case Op1 of
      $19: L20 := L20 + Value;
      $1A: L20 := L20 - Value;
    else
      case Op2 of
        $1E: L20 := Integer(L20) or Integer(Value);
        $1F: L20 := Integer(L20) xor Integer(Value);
      end;
    end;
    case L10.FKind of
      2:
        case DataType.FKind of
          2: ;
          3: L10 := DataType;
        else
          Break;
        end;
      3:
        case DataType.FKind of
          2, 3: ;
        else
          Break;
        end;
      4:
        if DataType.FKind <> 4 then Break;
    else
      Break;
    end;
    Op1 := Parser.FPasNextToken.FKind;
    Op2 := Parser.FPasNextToken.FOperator;
    Result := True;
  end;
  Value := L20;
  DataType := L10;
end;

{ 0x5198B8 }
function TDSUnit.Sub_005198B8(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
  var Value: Variant): Boolean;
var
  Op: Byte;
  L10: TDSTypeBase;
  L20: Variant;
begin
  Result := Sub_005199B4(Parser, Context, L10, L20);
  Op := Parser.FPasNextToken.FOperator;
  while Result and (Op = $1D) and dsBase.Sub_0051F30C(L10) do
  begin
    Parser.Sub_00517C98;
    Result := False;
    if not Sub_005199B4(Parser, Context, DataType, Value) then Break;
    if not dsBase.Sub_0051F30C(DataType) then Break;
    L20 := Boolean(L20) and Boolean(Value);
    Op := Parser.FPasNextToken.FOperator;
    Result := True;
  end;
  Value := L20;
  DataType := L10;
end;

{ 0x5199B4 }
function TDSUnit.Sub_005199B4(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
  var Value: Variant): Boolean;
var
  Op: Byte;
  L10: TDSTypeBase;
  L20: Variant;
begin
  Result := Sub_005196AC(Parser, Context, L10, L20);
  Op := Parser.FPasNextToken.FKind;
  while Result and (Op in [8..13]) do
  begin
    Parser.Sub_00517C98;
    Result := False;
    if not Sub_005196AC(Parser, Context, DataType, Value) then Break;
    case L10.FKind of
      2, 3:
        if not (DataType.FKind in [2, 3]) then Break;
      4:
        if DataType.FKind <> 4 then Break;
      5:
        if DataType.FKind <> 5 then Break;
    else
      Break;
    end;
    case Op of
      8: L20 := L20 = Value;
      9: L20 := L20 <> Value;
      10: L20 := L20 < Value;
      11: L20 := L20 > Value;
      12: L20 := L20 <= Value;
      13: L20 := L20 >= Value;
    end;
    L10 := dsBase.Sub_0051F578;
    Op := Parser.FPasNextToken.FKind;
    Result := True;
  end;
  Value := L20;
  DataType := L10;
end;

{ 0x519BAC }
function TDSUnit.Sub_00519BAC(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
  var Value: Variant): Boolean;
var
  Op: Byte;
  L10: TDSTypeBase;
  L20: Variant;
begin
  Result := Sub_005198B8(Parser, Context, L10, L20);
  Op := Parser.FPasNextToken.FOperator;
  while Result and (Op in [$1E, $1F]) and dsBase.Sub_0051F30C(L10) do
  begin
    Parser.Sub_00517C98;
    Result := False;
    if not Sub_005198B8(Parser, Context, DataType, Value) then Break;
    if not dsBase.Sub_0051F30C(DataType) then Break;
    case Op of
      $1E: L20 := Boolean(L20) or Boolean(Value);
      $1F: L20 := Boolean(L20) xor Boolean(Value);
    end;
    Op := Parser.FPasNextToken.FOperator;
    Result := True;
  end;
  Value := L20;
  DataType := L10;
end;

{ 0x519CE4 }
function TDSUnit.Sub_00519CE4(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
  var Value: Variant): Boolean;
var
  Op1, Op2: Byte;
  L10: TDSTypeBase;
  L20: Variant;
begin
  Result := Sub_00519F94(Parser, Context, L10, L20);
  Op1 := Parser.FPasNextToken.FKind;
  Op2 := Parser.FPasNextToken.FOperator;
  while Result and ((Op1 in [$17, $18]) or (Op2 in [$21, $22]) or
    ((Op2 in [$1D, $23, $24]) and dsBase.Sub_0051F2C8(L10))) do
  begin
    Parser.Sub_00517C98;
    Result := False;
    if not Sub_00519F94(Parser, Context, DataType, Value) then Break;
    if not dsBase.Sub_0051F2E8(L10) then Break;
    if not dsBase.Sub_0051F2E8(DataType) then Break;
    case Op1 of
      $17: L20 := L20 * Value;
      $18: L20 := L20 / Value;
    else
      if not dsBase.Sub_0051F2C8(L10) then Break;
      if not dsBase.Sub_0051F2C8(DataType) then Break;
      case Op2 of
        $1D: L20 := Integer(L20) and Integer(Value);
        $21: L20 := Integer(L20) div Integer(Value);
        $22: L20 := Integer(L20) mod Integer(Value);
        $23: L20 := Integer(L20) shl Integer(Value);
        $24: L20 := Integer(Cardinal(Integer(L20)) shr Integer(Value));
      end;
    end;
    if dsBase.Sub_0051F34C(L10) or dsBase.Sub_0051F34C(DataType) then
      L10 := dsBase.Sub_0051F580;
    Op1 := Parser.FPasNextToken.FKind;
    Op2 := Parser.FPasNextToken.FOperator;
    Result := True;
  end;
  Value := L20;
  DataType := L10;
end;

{ 0x519F94 }
function TDSUnit.Sub_00519F94(Parser: TDSPasTokenizer; Context: TDSTypeBase; var DataType: TDSTypeBase;
  var Value: Variant): Boolean;
var
  Token: TDSPasToken;
  Item: TDSConstant;
begin
  Result := False;
  case Parser.Sub_00517DF0 and $7F of
    25:
      if not Sub_00519F94(Parser, Context, DataType, Value) then Exit;
    26:
      begin
        if not Sub_00519F94(Parser, Context, DataType, Value) then Exit;
        if not dsBase.Sub_0051F2E8(DataType) then Exit;
        Value := -Value;
      end;
    14:
      begin
        if not Sub_00519BAC(Parser, Context, DataType, Value) then Exit;
        if not Parser.Sub_00517DB4($F) then Exit;
      end;
    5:
      begin
        Item := TDSConstant(Context.Sub_0051FC74(Parser.FPasToken.FText));
        if Item = nil then Exit;
        Value := Item.FValue;
        DataType := TDSTypeBase(Item.FDataType);
      end;
    3:
      begin
        Value := Parser.FPasToken.FIntValue;
        DataType := dsBase.Sub_0051F560;
      end;
    4:
      begin
        Value := Parser.FPasToken.FFloatValue;
        DataType := dsBase.Sub_0051F580;
      end;
    2:
      begin
        Value := Parser.FPasToken.FText;
        DataType := dsBase.Sub_0051F570;
      end;
    6:
      begin
        Token := Parser.FPasToken;
        if Token.FOperator in [$18, $19] then
        begin
          Value := Token.FOperator = $18;
          DataType := dsBase.Sub_0051F578;
        end
        else if Token.FOperator = $20 then
        begin
          if not Sub_00519F94(Parser, Context, DataType, Value) then Exit;
          if dsBase.Sub_0051F2C8(DataType) then
            Value := not Integer(Value)
          else if not dsBase.Sub_0051F30C(DataType) then
            Value := not Boolean(Value)
          else
            Exit;
        end
        else
          Exit;
      end;
  else
    Exit;
  end;
  Result := True;
end;

{ 0x51A1E0: names separated by ',' with an optional ':' type and '=' constant, groups separated by ';', up to an end token }
function TDSUnit.Sub_0051A1E0(Parser: TDSPasTokenizer; List: TDSList; Context: TDSTypeBase;
  const EndTokens: TDSTokenKindSet; EndTypes: TDSFlags): Boolean;
var
  Flags: TDSFlags;
  First, I: Integer;
  Info: TDSVariableInfo;
  ParamType: TDSTypeBase;
  DefaultType: TDSTypeBase;
  Default: Variant;
begin
  Result := True;
  while not (Parser.FPasNextToken.FOperator in EndTokens) and not (Parser.FPasNextToken.FKind in EndTypes) do
  begin
    Flags := [];
    if GameUnit177.Sub_00519134(Parser, $16) then
      Flags := Flags + [4];
    if GameUnit177.Sub_00519134(Parser, $17) then
      Flags := Flags + [3];
    First := List.Count;
    Result := False;
    repeat
      if not Parser.Sub_00517DB4(5) then Exit;
      Info := TDSVariableInfo.Create;
      Info.FName := Parser.FPasToken.FText;
      Info.FFlags := Flags;
      Info.FCaret := Parser.FPasToken.FCaret;
      List.Sub_0089DD90(Info);
    until not Parser.Sub_00517DB4($16);
    ParamType := nil;
    if Parser.Sub_00517DB4($12) then
    begin
      if List.Count - First = 0 then Exit;
      ParamType := Sub_00519484(Parser, Context, '');
      if ParamType = nil then Exit;
    end;
    VarClear(Default);
    DefaultType := nil;
    if Parser.Sub_00517DB4(8) then
      if not Sub_00519638(Parser, Context, DefaultType, Default) then Exit;
    for I := First to List.Count - 1 do
    begin
      Info := TDSVariableInfo(List.Sub_0089DF30(I));
      Info.FDataType := ParamType;
      Info.FDefault := Default;
      Info.FDefaultType := DefaultType;
    end;
    Result := True;
    if not Parser.Sub_00517DB4($13) then Exit;
  end;
end;

{ 0x51A3D4 }
function TDSUnit.Sub_0051A3D4(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable;
var
  P: TPoint;
begin
  if Sub_0051FCA4(AName) <> nil then
    Result := nil
  else
  begin
    P := Point(0, 0);
    Result := TDSVariable.Create(AName, cDSFlags78, Self, DataType, Address, P);
    if Result <> nil then
    begin
      Result.Sub_0051FBA8;
      Sub_00519380(Result);
    end;
  end;
end;

{ 0x51A444 }
function TDSUnit.Sub_0051A444(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable;
begin
  Result := Sub_0051A3D4(AName, DataType, nil);
  if Result <> nil then
    Result.Sub_0051FB6C(Address);
end;

{ 0x51A468 }
function TDSUnit.Sub_0051A468(const AName: string; Low, High: Integer; ElemType: TDSTypeBase): TDSTypeBase;
var
  S: string;
  R: TDSTypeBase;
begin
  if AName <> '' then
    R := Sub_0051FCB0(AName)
  else
  begin
    S := DSTypeArray.Sub_00517FF0(Low, High, ElemType, 0);
    R := Sub_0051FCB0(S);
  end;
  if (R <> nil) and (R.FKind = 6) and (TDSTypeArray(R).FElemType = ElemType) and
     (TDSTypeArray(R).FLow = Low) and (TDSTypeArray(R).FHigh = High) then
    Result := R
  else
  begin
    Result := TDSTypeArray.Create(AName, cDSFlags78, Self, Low, High, ElemType);
    if Result <> nil then
      Sub_005203DC(Result);
  end;
end;

{ 0x51A538 }
function TDSUnit.Sub_0051A538(const Text: string; Constant: TDSConstant): Boolean;
var
  Parser: TDSPasTokenizer;
  S: string;
  T: TDSTypeBase;
  V: Variant;
begin
  Result := False;
  if Constant <> nil then
  begin
    Parser := TDSPasTokenizer.Create;
    Parser.Sub_00517400(Text);
    Parser.Sub_00517C98;
    if Parser.Sub_00517DB4(5) then
    begin
      S := Parser.FPasToken.FText;
      if SameText(S, Constant.FName) then
        if Parser.Sub_00517DB4(8) then
          if Sub_00519638(Parser, Self, T, V) then
          begin
            Constant.Sub_00520864(V);
            Result := True;
          end;
    end;
    Parser.Free;
  end;
end;

{ 0x51A620: 'name = constant' declares a constant }
function TDSUnit.Sub_0051A620(const Text: string): TDSConstant;
var
  Parser: TDSPasTokenizer;
  S: string;
  T: TDSTypeBase;
  V: Variant;
begin
  Parser := TDSPasTokenizer.Create;
  Parser.Sub_00517400(Text);
  Parser.Sub_00517C98;
  Result := nil;
  if Parser.Sub_00517DB4(5) then
  begin
    S := Parser.FPasToken.FText;
    if Parser.Sub_00517DB4(8) then
      if Sub_00519638(Parser, Self, T, V) then
        Result := Sub_0051A6E8(S, T, V);
  end;
  Parser.Free;
end;

{ 0x51A6E8 }
function TDSUnit.Sub_0051A6E8(const AName: string; DataType: TDSTypeBase; Value: Variant): TDSConstant;
begin
  Result := nil;
  if (AName = '') or (Sub_0051FC68(AName) = nil) then
  begin
    Result := TDSConstant.Create(AName, cDSFlags78, Self, DataType, Value);
    if Result <> nil then
    begin
      Result.Sub_0051FBA8;
      Sub_005203D0(Result);
    end;
  end;
end;

{ 0x51A78C AddFunction: 'function name(params): type' or 'procedure name(params)' bound to Proc }
function TDSUnit.Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction;
var
  Name: string;
  Parser: TDSPasTokenizer;
  Params: TDSList;
  I: Integer;
  Kind: Byte;
  Ok: Boolean;
  ResultType: TDSTypeBase;
  Info: TDSVariableInfo;
begin
  Result := nil;
  if Proc = nil then Exit;
  Params := TDSList.Create;
  Parser := TDSPasTokenizer.Create;
  Parser.Sub_00517400(Declaration);
  Parser.Sub_00517C98;
  Ok := False;
  ResultType := nil;
  Kind := 0;
  repeat
    if GameUnit177.Sub_00519134(Parser, 4) then
      Kind := 1
    else if GameUnit177.Sub_00519134(Parser, 5) then
      Kind := 2
    else
      Break;
    if not Parser.Sub_00517DB4(5) then Break;
    Name := Parser.FPasToken.FText;
    if Sub_0051FC68(Name) <> nil then Break;
    if Parser.Sub_00517DB4($E) and not Parser.Sub_00517DB4($F) then
    begin
      if not Sub_0051A1E0(Parser, Params, Self, cDSNoEndTokens, []) then Break;
      if not Parser.Sub_00517DB4($F) then Break;
    end;
    if Kind = 1 then
    begin
      if not Parser.Sub_00517DB4($12) then Break;
      ResultType := Sub_00519484(Parser, Self, '');
      if ResultType = nil then Break;
    end
    else
      ResultType := nil;
    Result := TDSFunction.Create(Name, cDSFlags78, Self, ResultType, Proc, Kind);
    if Result = nil then Break;
    Ok := True;
    for I := 0 to Params.Count - 1 do
    begin
      Info := TDSVariableInfo(Params.Sub_0089DF30(I));
      Ok := Result.Sub_00520F9C(Info.FName, Info.FFlags + [5], Info.FDataType, 0, Point(0, 0)) <> nil;
      if not Ok then Break;
    end;
  until True;
  Parser.Free;
  Params.Sub_0089E1B4;
  if not Ok then
    FreeAndNil(Result);
  if Result <> nil then
    Sub_005203B8(Result);
end;

{ 0x51A9CC }
function TDSUnit.Sub_0051A9CC(const AName: string; Kind: Byte; Ancestor, Unused: Integer): TDSTypeClass;
begin
  Result := nil;
  if (AName = '') or (Sub_0051FC68(AName) = nil) then
  begin
    Result := TDSTypeClass.Create(AName, cDSFlags78, Self, Kind, Ancestor);
    if Result <> nil then
      Sub_005203DC(Result);
  end;
end;

{ 0x51AA28 }
procedure TDSUnit.Sub_0051AA28;
begin
  FVariables.Clean;
end;

{ 0x51AA34 }
procedure TDSUnit.Sub_0051AA34(Item: TDSBaseObject);
begin
  FVariables.Sub_0089E038(Item);
end;

{ 0x51AA40 / 0x51AA70: only the unit init counter }

end.
