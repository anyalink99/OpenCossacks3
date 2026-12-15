unit dsUnit;

interface

{$IFDEF FPC}{$PACKRECORDS 4}{$ENDIF}

uses Types, dsBase, dsCommon, dsPasTokenizer, dsTypeArray;

type
  TDSVariableInfo = class(TObject) // @size $34
  public
    Name: AnsiString; // @offset $04
    Flags: TDSOptions; // @offset $08
    ValueType: TDSTypeBase; // @offset $0C
    Indirection: Integer; // @offset $10
    InitialValue: Variant; // @offset $18
    InitialValueType: TDSTypeBase; // @offset $28
    Location: TPoint; // @offset $2C
  end;

  TDSUnit = class(TDSTypeBase) // @size $38
  public
    Variables: TDSBaseObjectList; // @offset $34
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $51929C @slot $10
    constructor CreateInitialize(const AName: AnsiString; AParent: TDSBaseObject); // @addr $5192F8
    destructor Destroy; override; // @addr $51934C
    function Category: TDSCategory; override; // @addr $51937C @slot $18
    procedure AddVariable(Item: TDSVariable); virtual; // @addr $519380 @slot $2C
    function SearchObject(const AName: AnsiString; Kind: TDSCategory;
      LocalOnly: Boolean): TDSBaseObject; override; // @addr $51938C @slot $24
    procedure EditClose; override; // @addr $5193E0 @slot $20
    function GetVariableIndex(Item: TDSVariable): Integer; // @addr $519418
    function GetVariableByIndex(Index: Integer): TDSVariable; // @addr $519424
    function GetVariablesCount: Integer; // @addr $51944C
    procedure CleanVariables; // @addr $51AA28
    function RemoveVariable(Item: TDSVariable): Integer; // @addr $51AA34
    procedure NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject); override; // @addr $519454 @slot $0C
    function CreateFunction(const Declaration: AnsiString; Callback: Pointer): TDSFunction; virtual; // @addr $51A78C @slot $30
    function ChangeConstant(const Declaration: AnsiString; Constant: TDSConstant): Boolean; // @addr $51A538
    function CreateConstant(const Declaration: AnsiString): TDSConstant; overload; virtual; // @addr $51A620 @slot $34
    function CreateConstant(const AName: AnsiString; AType: TDSTypeBase;
      Value: Variant): TDSConstant; overload; virtual; // @addr $51A6E8 @slot $38 @identity RegisterConstant
    function CreateArrayType(const AName: AnsiString; LowerBound, UpperBound: Integer;
      ElementType: TDSTypeBase): TDSTypeArray; virtual; // @addr $51A468 @slot $3C
    function CreateClassType(const AName: AnsiString; Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase;
      Reserved: Boolean): TDSTypeBase; virtual; // @addr $51A9CC @slot $40
    function CreateVariable(const AName: AnsiString; ValueType: TDSTypeBase; Indirection: Integer): TDSVariable; overload; virtual; // @addr $51A3D4 @slot $44
    function CreateVariable(const Name: AnsiString; ValueType: TDSTypeBase; Storage: Pointer): TDSVariable; overload; virtual; // @addr $51A444 @slot $48 @identity RegisterVariable

    function Parse_ConstExpression(Tokenizer: TDSPasTokenizer;
      Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean; // @addr $519638
    function Parse_ConstExprBoolOr(Tokenizer: TDSPasTokenizer;
      Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean; // @addr $519BAC

    function Parse_ReadTypeName(Tokenizer: TDSPasTokenizer;
      Owner: TDSBaseObject; const Name: AnsiString): TDSTypeBase; // @addr $519484
    function Parse_ConstExprAdd(Tokenizer: TDSPasTokenizer;
      Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean; // @addr $5196AC
    function Parse_ConstExprBoolAnd(Tokenizer: TDSPasTokenizer;
      Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean; // @addr $5198B8
    function Parse_ConstExprBoolCmp(Tokenizer: TDSPasTokenizer;
      Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean; // @addr $5199B4
    function Parse_ConstExprMul(Tokenizer: TDSPasTokenizer;
      Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean; // @addr $519CE4
    function Parse_ConstExprTerm(Tokenizer: TDSPasTokenizer;
      Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean; // @addr $519F94
    function Parse_ReadNamesList(Tokenizer: TDSPasTokenizer;
      Variables: TDSList; Owner: TDSBaseObject; EndKeywords: TDSPasTokenTypes;
      EndTokens: TDSTokenTypes): Boolean; // @addr $51A1E0 @ida "bool __userpurge $name@<al>(TDSUnit *Self@<eax>, TDSPasTokenizer *Tokenizer@<edx>, TDSList *Variables@<ecx>, TDSBaseObject *Owner@<^8.4>, TDSPasTokenTypes *EndKeywords@<^4>, unsigned int EndTokens@<^0.4>);"
  end;

implementation

uses Classes, dsTypeClass, SysUtils, Variants;

{ @routine $51929C TDSUnit_Create }
constructor TDSUnit.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  Variables := TDSBaseObjectList.Create(Self, True);
  inherited Create(AName, AFlags, AParent);
end;
{ @end $51929C }

{ @routine $5192F8 TDSUnit_CreateInitialize }
constructor TDSUnit.CreateInitialize(const AName: AnsiString; AParent: TDSBaseObject);
begin
  inherited CreateInitialize(AName, [dsoAddressClose, dsoOptimization, dsoGlobal], AParent, 0, False, dstcVoid, nil);
end;
{ @end $5192F8 }

{ @routine $51934C TDSUnit_Destroy }
destructor TDSUnit.Destroy;
begin
  inherited Destroy;
  Variables.CleanFree;
end;
{ @end $51934C }

{ @routine $51937C TDSUnit_Category }
function TDSUnit.Category: TDSCategory;
begin
  Result := dscUnit;
end;
{ @end $51937C }

{ @routine $519380 TDSUnit_AddVariable }
procedure TDSUnit.AddVariable(Item: TDSVariable);
begin
  Variables.Add(Item);
end;
{ @end $519380 }

{ @routine $51938C TDSUnit_SearchObject }
function TDSUnit.SearchObject(const AName: AnsiString; Kind: TDSCategory;
  LocalOnly: Boolean): TDSBaseObject;
begin
  if Kind = dscError then
    Result := Variables.GetItemByName(AName, True)
  else if Kind = dscVariable then
    Result := Variables.GetItemByName(AName, True)
  else
    Result := nil;
  if Result = nil then
    Result := inherited SearchObject(AName, Kind, LocalOnly);
end;
{ @end $51938C }

{ @routine $5193E0 TDSUnit_EditClose }
procedure TDSUnit.EditClose;
var
  Index: Integer;
begin
  if not (dsoSizeClose in Flags) then
  begin
    inherited EditClose;
    for Index := GetVariablesCount - 1 downto 0 do
      GetVariableByIndex(Index).EditClose;
  end;
end;
{ @end $5193E0 }

{ @routine $519418 TDSUnit_GetVariableIndex }
function TDSUnit.GetVariableIndex(Item: TDSVariable): Integer;
begin
  Result := Variables.IndexOf(Item);
end;
{ @end $519418 }

{ @routine $519424 TDSUnit_GetVariableByIndex }
function TDSUnit.GetVariableByIndex(Index: Integer): TDSVariable;
begin
  if (Index < 0) or (Index >= GetVariablesCount) then
    Result := nil
  else
    Result := TDSVariable(Variables.Get(Index));
end;
{ @end $519424 }

{ @routine $51944C TDSUnit_GetVariablesCount }
function TDSUnit.GetVariablesCount: Integer;
begin
  Result := Variables.Count;
end;
{ @end $51944C }

{ @routine $519454 TDSUnit_NotifyEvent }
procedure TDSUnit.NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject);
begin
  if IsVariable(Symbol) then
    Variables.Remove(Symbol);
  inherited NotifyEvent(Event, Symbol);
end;
{ @end $519454 }

{ @routine $519484 TDSUnit_Parse_ReadTypeName }
function TDSUnit.Parse_ReadTypeName(Tokenizer: TDSPasTokenizer;
  Owner: TDSBaseObject; const Name: AnsiString): TDSTypeBase;
var
  LowerBound, UpperBound: Integer;
  Value: Variant;
  ElementType, ValueType: TDSTypeBase;
begin
  if Owner = nil then
    Owner := Self;
  Result := nil;
  if Tokenizer.TestExecute(ttName) then
    Result := Owner.GetTypeByName(Tokenizer.PasPrevious.Text)
  else if Tokenizer.TestExecute(tkwArray) and Tokenizer.TestExecute(ttDlmBracketLeft) and
    Parse_ConstExpression(Tokenizer, Owner, ValueType, Value) and IsIntegerType(ValueType) then
  begin
    LowerBound := Value;
    if Tokenizer.TestExecute(ttDlmDoubleDot) and Parse_ConstExpression(Tokenizer, Owner, ValueType, Value) and
      IsIntegerType(ValueType) then
    begin
      UpperBound := Value;
      if (LowerBound <= UpperBound) and Tokenizer.TestExecute(ttDlmBracketRight) and Tokenizer.TestExecute(tkwOf) then
      begin
        ElementType := Parse_ReadTypeName(Tokenizer, Owner, '');
        if ElementType <> nil then
          if Owner is TDSUnit then
            Result := TDSUnit(Owner).CreateArrayType(Name, LowerBound, UpperBound, ElementType)
          else if Owner is TDSTypeCompileBase then
            Result := TDSTypeCompileBase(Owner).CreateArrayType(Name, [], LowerBound, UpperBound, ElementType);
      end;
    end;
  end;
end;
{ @end $519484 }

{ @routine $519638 TDSUnit_Parse_ConstExpression }
function TDSUnit.Parse_ConstExpression(Tokenizer: TDSPasTokenizer;
  Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean;
begin
  Result := False;
  try
    if not Parse_ConstExprBoolOr(Tokenizer, Owner, ValueType, Value) then
      Exit;
    Result := True;
  except
    Result := False;
    ValueType := nil;
    Value := '';
  end;
end;
{ @end $519638 }

{ @routine $5196AC TDSUnit_Parse_ConstExprAdd }
function TDSUnit.Parse_ConstExprAdd(Tokenizer: TDSPasTokenizer;
  Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean;
var
  Kind: TDSTokenType;
  Keyword: TDSPasTokenType;
  Accumulator: Variant;
  LeftType: TDSTypeBase;
begin
  Result := Parse_ConstExprMul(Tokenizer, Owner, LeftType, Accumulator);
  Kind := Tokenizer.PasCurrent.Kind;
  Keyword := Tokenizer.PasCurrent.Keyword;
  while Result and ((Kind in [ttDlmAdd, ttDlmSub]) or ((Keyword in [tkwOr, tkwXor]) and IsIntegerType(LeftType))) do
  begin
    Tokenizer.Execute;
    Result := False;
    if not Parse_ConstExprMul(Tokenizer, Owner, ValueType, Value) then
      Break;
    case Kind of
      ttDlmAdd: Accumulator := Accumulator + Value;
      ttDlmSub: Accumulator := Accumulator - Value;
    else
      case Keyword of
        tkwOr: Accumulator := Integer(Accumulator) or Integer(Value);
        tkwXor: Accumulator := Integer(Accumulator) xor Integer(Value);
      end;
    end;
    { The original explicitly reassigns LeftType when no promotion is needed. }
    case LeftType.TypeKind of
      dstcString:
        case ValueType.TypeKind of
          dstcString: LeftType := LeftType;
        else
          Break;
        end;
      dstcInteger:
        case ValueType.TypeKind of
          dstcInteger: LeftType := LeftType;
          dstcFloat: LeftType := ValueType;
        else
          Break;
        end;
      dstcFloat:
        case ValueType.TypeKind of
          dstcInteger: LeftType := LeftType;
          dstcFloat: LeftType := LeftType;
        else
          Break;
        end;
    else
      Break;
    end;
    Kind := Tokenizer.PasCurrent.Kind;
    Keyword := Tokenizer.PasCurrent.Keyword;
    Result := True;
  end;
  Value := Accumulator;
  ValueType := LeftType;
end;
{ @end $5196AC }

{ @routine $5198B8 TDSUnit_Parse_ConstExprBoolAnd }
function TDSUnit.Parse_ConstExprBoolAnd(Tokenizer: TDSPasTokenizer;
  Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean;
var
  Keyword: TDSPasTokenType;
  Accumulator: Variant;
  LeftType: TDSTypeBase;
begin
  Result := Parse_ConstExprBoolCmp(Tokenizer, Owner, LeftType, Accumulator);
  Keyword := Tokenizer.PasCurrent.Keyword;
  while Result and (Keyword in [tkwAnd]) and IsBooleanType(LeftType) do
  begin
    Tokenizer.Execute;
    Result := False;
    if not Parse_ConstExprBoolCmp(Tokenizer, Owner, ValueType, Value) or not IsBooleanType(ValueType) then
      Break;
    Accumulator := Boolean(Accumulator) and Boolean(Value);
    Keyword := Tokenizer.PasCurrent.Keyword;
    Result := True;
  end;
  Value := Accumulator;
  ValueType := LeftType;
end;
{ @end $5198B8 }

{ @routine $5199B4 TDSUnit_Parse_ConstExprBoolCmp }
function TDSUnit.Parse_ConstExprBoolCmp(Tokenizer: TDSPasTokenizer;
  Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean;
var
  Kind: TDSTokenType;
  Accumulator: Variant;
  LeftType: TDSTypeBase;
begin
  Result := Parse_ConstExprAdd(Tokenizer, Owner, LeftType, Accumulator);
  Kind := Tokenizer.PasCurrent.Kind;
  while Result and (Kind in [ttDlmEque..ttDlmMoreEque]) do
  begin
    Tokenizer.Execute;
    Result := False;
    if not Parse_ConstExprAdd(Tokenizer, Owner, ValueType, Value) then
      Break;
    case LeftType.TypeKind of
      dstcString:
        case ValueType.TypeKind of
          dstcString: ;
        else
          Break;
        end;
      dstcInteger:
        case ValueType.TypeKind of
          dstcInteger: ;
          dstcFloat: ;
        else
          Break;
        end;
      dstcFloat:
        case ValueType.TypeKind of
          dstcInteger: ;
          dstcFloat: ;
        else
          Break;
        end;
      dstcBoolean:
        case ValueType.TypeKind of
          dstcBoolean: ;
        else
          Break;
        end;
    else
      Break;
    end;
    case Kind of
      ttDlmEque: Accumulator := Accumulator = Value;
      ttDlmLess: Accumulator := Accumulator < Value;
      ttDlmMore: Accumulator := Accumulator > Value;
      ttDlmLessEque: Accumulator := Accumulator <= Value;
      ttDlmMoreEque: Accumulator := Accumulator >= Value;
      ttDlmNotEque: Accumulator := Accumulator <> Value;
    end;
    LeftType := BuiltInOrignTypeBool;
    Kind := Tokenizer.PasCurrent.Kind;
    Result := True;
  end;
  Value := Accumulator;
  ValueType := LeftType;
end;
{ @end $5199B4 }

{ @routine $519BAC TDSUnit_Parse_ConstExprBoolOr }
function TDSUnit.Parse_ConstExprBoolOr(Tokenizer: TDSPasTokenizer;
  Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean;
var
  Keyword: TDSPasTokenType;
  Accumulator: Variant;
  LeftType: TDSTypeBase;
begin
  Result := Parse_ConstExprBoolAnd(Tokenizer, Owner, LeftType, Accumulator);
  Keyword := Tokenizer.PasCurrent.Keyword;
  while Result and (Keyword in [tkwOr, tkwXor]) and IsBooleanType(LeftType) do
  begin
    Tokenizer.Execute;
    Result := False;
    if not Parse_ConstExprBoolAnd(Tokenizer, Owner, ValueType, Value) or not IsBooleanType(ValueType) then
      Break;
    case Keyword of
      tkwOr: Accumulator := Boolean(Accumulator) or Boolean(Value);
      tkwXor: Accumulator := Boolean(Accumulator) xor Boolean(Value);
    end;
    Keyword := Tokenizer.PasCurrent.Keyword;
    Result := True;
  end;
  Value := Accumulator;
  ValueType := LeftType;
end;
{ @end $519BAC }

{ @routine $519CE4 TDSUnit_Parse_ConstExprMul }
function TDSUnit.Parse_ConstExprMul(Tokenizer: TDSPasTokenizer;
  Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean;
var
  Kind: TDSTokenType;
  Keyword: TDSPasTokenType;
  Accumulator: Variant;
  LeftType: TDSTypeBase;
begin
  Result := Parse_ConstExprTerm(Tokenizer, Owner, LeftType, Accumulator);
  Kind := Tokenizer.PasCurrent.Kind;
  Keyword := Tokenizer.PasCurrent.Keyword;
  while Result and ((Kind in [ttDlmMul, ttDlmDiv]) or (Keyword in [tkwDiv, tkwMod]) or
    ((Keyword in [tkwAnd, tkwShl, tkwShr]) and IsIntegerType(LeftType))) do
  begin
    Tokenizer.Execute;
    Result := False;
    if not Parse_ConstExprTerm(Tokenizer, Owner, ValueType, Value) or not IsNumberType(LeftType) or
      not IsNumberType(ValueType) then
      Break;
    case Kind of
      ttDlmMul: Accumulator := Accumulator * Value;
      ttDlmDiv: Accumulator := Accumulator / Value;
    else
      if not IsIntegerType(LeftType) or not IsIntegerType(ValueType) then
        Break;
      case Keyword of
        tkwDiv: Accumulator := Integer(Accumulator) div Integer(Value);
        tkwMod: Accumulator := Integer(Accumulator) mod Integer(Value);
        tkwAnd: Accumulator := Integer(Accumulator) and Integer(Value);
        tkwShl: Accumulator := Integer(Accumulator) shl Integer(Value);
        tkwShr: Accumulator := Integer(Accumulator) shr Integer(Value);
      end;
    end;
    if IsFloatType(LeftType) or IsFloatType(ValueType) then
      LeftType := BuiltInOrignTypeFloat;
    Kind := Tokenizer.PasCurrent.Kind;
    Keyword := Tokenizer.PasCurrent.Keyword;
    Result := True;
  end;
  Value := Accumulator;
  ValueType := LeftType;
end;
{ @end $519CE4 }

{ @routine $519F94 TDSUnit_Parse_ConstExprTerm }
function TDSUnit.Parse_ConstExprTerm(Tokenizer: TDSPasTokenizer;
  Owner: TDSBaseObject; var ValueType: TDSTypeBase; var Value: Variant): Boolean;
var
  Symbol: TDSBaseObject;
  Kind: TDSTokenType;
begin
  Result := False;
  Kind := Tokenizer.GetExecute;
  case Kind of
    ttDlmAdd:
      if not Parse_ConstExprTerm(Tokenizer, Owner, ValueType, Value) then
        Exit;
    ttDlmSub:
      begin
        if not Parse_ConstExprTerm(Tokenizer, Owner, ValueType, Value) or not IsNumberType(ValueType) then
          Exit;
        Value := -Value;
      end;
    ttDlmParanthesisLeft:
      if not Parse_ConstExprBoolOr(Tokenizer, Owner, ValueType, Value) or not Tokenizer.TestExecute(ttDlmParanthesisRight) then
        Exit;
    ttName:
      begin
        Symbol := Owner.GetConstByName(Tokenizer.PasPrevious.Text);
        if Symbol = nil then
          Exit;
        Value := TDSConstant(Symbol).SavedValue;
        ValueType := TDSConstant(Symbol).ValueType;
      end;
    ttInteger:
      begin
        Value := Tokenizer.PasPrevious.IntValue;
        ValueType := BuiltInOrignTypeInteger;
      end;
    ttFloat:
      begin
        Value := Tokenizer.PasPrevious.FloatValue;
        ValueType := BuiltInOrignTypeFloat;
      end;
    ttString:
      begin
        Value := Tokenizer.PasPrevious.Text;
        ValueType := BuiltInOrignTypeString;
      end;
    ttKeyword:
      case Tokenizer.PasPrevious.Keyword of
        tkwNot:
          begin
            if not Parse_ConstExprTerm(Tokenizer, Owner, ValueType, Value) then
              Exit;
            if IsIntegerType(ValueType) then
              Value := not Integer(Value)
            else if not IsBooleanType(ValueType) then
              Value := not Boolean(Value)
            else
              Exit;
          end;
        tkwTrue, tkwFalse:
          begin
            Value := Tokenizer.PasPrevious.Keyword = tkwTrue;
            ValueType := BuiltInOrignTypeBool;
          end;
      else
        Exit;
      end;
  else
    Exit;
  end;
  Result := True;
end;
{ @end $519F94 }

{ @routine $51A1E0 TDSUnit_Parse_ReadNamesList }
function TDSUnit.Parse_ReadNamesList(Tokenizer: TDSPasTokenizer;
  Variables: TDSList; Owner: TDSBaseObject; EndKeywords: TDSPasTokenTypes;
  EndTokens: TDSTokenTypes): Boolean;
var
  Flags: TDSOptions;
  InitialIndex, Index: Integer;
  Item: TDSVariableInfo;
  DefaultValue: Variant;
  DeclaredType, InitialType: TDSTypeBase;
begin
  Result := True;
  while not (Tokenizer.PasCurrent.Keyword in EndKeywords) and
    not (Tokenizer.PasCurrent.Kind in EndTokens) do
  begin
    Flags := [];
    if Tokenizer.TestExecute(tkwVar) then
      Flags := Flags + [dsoReference];
    if Tokenizer.TestExecute(tkwConst) then
      Flags := Flags + [dsoConst];
    InitialIndex := Variables.Count;
    Result := False;
    repeat
      if not Tokenizer.TestExecute(ttName) then Exit;
      Item := TDSVariableInfo.Create;
      Item.Name := Tokenizer.PasPrevious.Text;
      Item.Flags := Flags;
      Item.Location := Tokenizer.PasPrevious.Coordinates;
      Variables.Add(Item);
    until not Tokenizer.TestExecute(ttDlmComma);
    DeclaredType := nil;
    if Tokenizer.TestExecute(ttDlmColon) then
    begin
      if Variables.Count - InitialIndex = 0 then
        Exit;
      DeclaredType := Parse_ReadTypeName(Tokenizer, Owner, '');
      if DeclaredType = nil then
        Exit;
    end;
    DefaultValue := Unassigned;
    InitialType := nil;
    if Tokenizer.TestExecute(ttDlmEque) and not Parse_ConstExpression(Tokenizer, Owner, InitialType, DefaultValue) then
      Exit;
    for Index := InitialIndex to Variables.Count - 1 do
      with TDSVariableInfo(Variables.Get(Index)) do
      begin
        ValueType := DeclaredType;
        InitialValue := DefaultValue;
        InitialValueType := InitialType;
      end;
    Result := True;
    if not Tokenizer.TestExecute(ttDlmSemicolon) then
      Break;
  end;
end;
{ @end $51A1E0 }

{ @routine $51A3D4 TDSUnit_CreateVariable }
function TDSUnit.CreateVariable(const AName: AnsiString; ValueType: TDSTypeBase;
  Indirection: Integer): TDSVariable;
begin
  if GetObjectByName(AName) <> nil then
  begin
    Result := nil;
    Exit;
  end;
  Result := TDSVariable.CreateInitialize(AName, [dsoOptimization, dsoGlobal], Self, ValueType, Indirection,
    Classes.Point(0, 0));
  if Result <> nil then
  begin
    Result.EditClose;
    AddVariable(Result);
  end;
end;
{ @end $51A3D4 }

{ @routine $51A444 TDSUnit_RegisterVariable }
function TDSUnit.CreateVariable(const Name: AnsiString; ValueType: TDSTypeBase; // @identity RegisterVariable
  Storage: Pointer): TDSVariable;
begin
  Result := CreateVariable(Name, ValueType, 0);
  if Result <> nil then
    Result.SetAddress(TDSAddress(Storage));
end;
{ @end $51A444 }

{ @routine $51A468 TDSUnit_CreateArrayType }
function TDSUnit.CreateArrayType(const AName: AnsiString; LowerBound, UpperBound: Integer;
  ElementType: TDSTypeBase): TDSTypeArray;
var
  ExistingType: TDSTypeBase;
begin
  if AName <> '' then
    ExistingType := GetTypeByName(AName)
  else
    ExistingType := GetTypeByName(DSTypeArrayName(LowerBound, UpperBound, ElementType, ''));
  if (ExistingType = nil) or (ExistingType.TypeKind <> dstcArray) or
    (TDSTypeArray(ExistingType).ElementType <> ElementType) or
    (TDSTypeArray(ExistingType).LowerBound <> LowerBound) or
    (TDSTypeArray(ExistingType).UpperBound <> UpperBound) then
  begin
    Result := TDSTypeArray.CreateInitialize(AName, [dsoOptimization, dsoGlobal], Self, LowerBound, UpperBound, ElementType);
    if Result <> nil then
      AddType(Result);
  end
  else
    Result := TDSTypeArray(ExistingType);
end;
{ @end $51A468 }

{ @routine $51A538 TDSUnit_ChangeConstant }
function TDSUnit.ChangeConstant(const Declaration: AnsiString; Constant: TDSConstant): Boolean;
var
  Tokenizer: TDSPasTokenizer;
  Name: AnsiString;
  ValueType: TDSTypeBase;
  Value: Variant;
begin
  Result := False;
  if Constant <> nil then
  begin
    Tokenizer := TDSPasTokenizer.Create;
    Tokenizer.Start(Declaration);
    Tokenizer.Execute;
    if Tokenizer.TestExecute(ttName) then
    begin
      Name := Tokenizer.PasPrevious.Text;
      if SameText(Name, Constant.Name) and Tokenizer.TestExecute(ttDlmEque) and
        Parse_ConstExpression(Tokenizer, Self, ValueType, Value) then
      begin
        Constant.SetAsValue(Value);
        Result := True;
      end;
    end;
    Tokenizer.Free;
  end;
end;
{ @end $51A538 }

{ @routine $51A620 TDSUnit_CreateConstant }
function TDSUnit.CreateConstant(const Declaration: AnsiString): TDSConstant;
var
  Tokenizer: TDSPasTokenizer;
  ConstantName: AnsiString;
  ConstantType: TDSTypeBase;
  Value: Variant;
begin
  Tokenizer := TDSPasTokenizer.Create;
  Tokenizer.Start(Declaration);
  Tokenizer.Execute;
  Result := nil;
  if Tokenizer.TestExecute(ttName) then
  begin
    ConstantName := Tokenizer.PasPrevious.Text;
    if Tokenizer.TestExecute(ttDlmEque) and Parse_ConstExpression(Tokenizer, Self, ConstantType, Value) then
      Result := CreateConstant(ConstantName, ConstantType, Value);
  end;
  Tokenizer.Free;
end;
{ @end $51A620 }

{ @routine $51A6E8 TDSUnit_RegisterConstant }
function TDSUnit.CreateConstant(const AName: AnsiString; AType: TDSTypeBase; // @identity RegisterConstant
  Value: Variant): TDSConstant;
var
  Entry: TDSConstant;
begin
  Entry := nil;
  if (AName = '') or (GetLocalObjectByName(AName) = nil) then
  begin
    Entry := TDSConstant.CreateInitialize(AName, [dsoOptimization, dsoGlobal], Self, AType, Value);
    if Entry <> nil then
    begin
      Entry.EditClose;
      AddConstant(Entry);
    end;
  end;
  Result := Entry;
end;
{ @end $51A6E8 }

{ @routine $51A78C TDSUnit_CreateFunction }
function TDSUnit.CreateFunction(const Declaration: AnsiString; Callback: Pointer): TDSFunction;
var
  Name: AnsiString;
  Tokenizer: TDSPasTokenizer;
  Arguments: TDSList;
  Index: Integer;
  Kind: TDSFunctionMode;
  Success: Boolean;
  ReturnType: TDSTypeBase;
  Argument: TDSVariableInfo;
begin
  Result := nil;
  if Callback = nil then Exit;
  Arguments := TDSList.Create;
  Tokenizer := TDSPasTokenizer.Create;
  Tokenizer.Start(Declaration);
  Tokenizer.Execute;
  Success := False;
  ReturnType := nil;
  Kind := dsfmError;
  while True do
  begin
    if Tokenizer.TestExecute(tkwFunction) then
      Kind := dsfmFunction
    else if Tokenizer.TestExecute(tkwProcedure) then
      Kind := dsfmProcedure
    else
      Break;
    if not Tokenizer.TestExecute(ttName) then Break;
    Name := Tokenizer.PasPrevious.Text;
    if GetLocalObjectByName(Name) <> nil then Break;
    if Tokenizer.TestExecute(ttDlmParanthesisLeft) and not Tokenizer.TestExecute(ttDlmParanthesisRight) then
    begin
      if not Parse_ReadNamesList(Tokenizer, Arguments, Self, [], []) then Break;
      if not Tokenizer.TestExecute(ttDlmParanthesisRight) then Break;
    end;
    if Kind = dsfmFunction then
    begin
      if not Tokenizer.TestExecute(ttDlmColon) then Break;
      ReturnType := Parse_ReadTypeName(Tokenizer, Self, '');
      if ReturnType = nil then Break;
    end
    else ReturnType := nil;
    Result := TDSFunction.CreateInitialize(Name, [dsoOptimization, dsoGlobal], Self, ReturnType, TDSAddress(Callback), Kind);
    if Result = nil then Break;
    Success := True;
    for Index := 0 to Arguments.Count - 1 do
    begin
      Argument := TDSVariableInfo(Arguments.Get(Index));
      Success := Result.CreateVariable(Argument.Name, Argument.Flags + [dsoArgument], Argument.ValueType, 0,
        Classes.Point(0, 0)) <> nil;
      if not Success then Break;
    end;
    Break;
  end;
  Tokenizer.Free;
  Arguments.CleanFree;
  if not Success then FreeAndNil(Result);
  if Result <> nil then AddFunction(Result);
end;
{ @end $51A78C }

{ @routine $51A9CC TDSUnit_CreateClassType }
function TDSUnit.CreateClassType(const AName: AnsiString; Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase;
  Reserved: Boolean): TDSTypeBase;
begin
  Result := nil;
  if (AName <> '') and (GetLocalObjectByName(AName) <> nil) then Exit;
  Result := TDSTypeClass.CreateInitialize(AName, [dsoOptimization, dsoGlobal], Self, Alignment, BaseClass);
  if Result <> nil then
    AddType(Result);
end;
{ @end $51A9CC }

{ @routine $51AA28 TDSUnit_CleanVariables }
procedure TDSUnit.CleanVariables;
begin
  Variables.Clean;
end;
{ @end $51AA28 }

{ @routine $51AA34 TDSUnit_RemoveVariable }
function TDSUnit.RemoveVariable(Item: TDSVariable): Integer;
begin
  Result := Variables.Remove(Item);
end;
{ @end $51AA34 }

// @unit-initialization $51AA70
// @unit-finalization $51AA40
initialization
finalization
end.
