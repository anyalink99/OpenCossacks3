unit dsTypeClass;

interface

uses dsBase, Types;

type
  TDSTypeClass = class(TDSTypeCompileBase) // @size $6C
  public
    Alignment: TDSTypePackedSize; // @offset $60
    IncludeFlags: TDSOptions; // @offset $61
    ExcludeFlags: TDSOptions; // @offset $65
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $51D80C @slot $10
    procedure SetAddOptions(Value: TDSOptions); // @unbound
    procedure SetRemOptions(Value: TDSOptions); // @unbound
    function CreateSubProgram(const AName: AnsiString; AReturnType: TDSTypeBase;
      Kind: TDSFunctionMode): TDSTypeCompileBase; override; // @addr $51D97C @slot $44
    function CreateVariable(const AName: AnsiString; AFlags: TDSOptions;
      AType: TDSTypeBase; AIndirection: Integer; Location: TPoint): TDSVariable; override; // @addr $51DA98 @slot $2C
    function CreateConstant(const AName: AnsiString; AFlags: TDSOptions;
      AType: TDSTypeBase; Value: Variant): TDSConstant; override; // @addr $51DB14 @slot $38
    function CreateArrayType(const AName: AnsiString; AFlags: TDSOptions;
      LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeBase; override; // @addr $51DBB8 @slot $3C
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject; AAlignment: TDSTypePackedSize; BaseClass: TDSTypeBase); // @addr $51D888
    destructor Destroy; override; // @addr $51D8D8
    procedure EditClose; override; // @addr $51D900 @slot $20
    function IsAssignable(Other: TDSTypeBase): Boolean; override; // @addr $51DA90 @slot $28
    function CreateClassType(const AName: AnsiString; AFlags: TDSOptions;
      Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase): TDSTypeBase; override; // @addr $51DC84 @slot $40
    function ToString: AnsiString; override; // @addr $51DCDC @slot $1C
    function Category: TDSCategory; override; // @addr $51DD04 @slot $18
  end;

implementation

uses dsTypeArray, dsProgram, SysUtils;

{ @routine $51D80C TDSTypeClass_Create }
constructor TDSTypeClass.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
var
  UnusedIndex: Integer;
begin
  Alignment := dstPackedSize4;
  IncludeFlags := [];
  ExcludeFlags := [dsoAddressClose, dsoReference, dsoArgument, dsoOptimization, dsoGlobal, dsoProgramStack];
  inherited Create(AName, AFlags, AParent);
  Flags := Flags - [dsoSizeClose];
  TypeKind := dstcClass;
end;
{ @end $51D80C }

{ @routine $51D888 TDSTypeClass_CreateInitialize }
constructor TDSTypeClass.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject; AAlignment: TDSTypePackedSize; BaseClass: TDSTypeBase);
begin
  inherited CreateInitialize(AName, AFlags, AParent, nil, dsfmError);
  Alignment := AAlignment;
end;
{ @end $51D888 }

{ @routine $51D8D8 TDSTypeClass_Destroy }
destructor TDSTypeClass.Destroy;
begin
  inherited Destroy;
end;
{ @end $51D8D8 }

{ @routine $51D900 TDSTypeClass_EditClose }
procedure TDSTypeClass.EditClose;
var
  Index, AlignmentBytes: Integer;
begin
  if not (dsoSizeClose in Flags) then
  begin
    inherited EditClose;
    StorageSize := 0;
    for Index := 0 to GetVariablesCount - 1 do
    begin
      GetVariableByIndex(Index).EditClose;
      if GetVariableByIndex(Index).SetAddress(StorageSize) then;
      StorageSize := StorageSize + GetVariableByIndex(Index).GetSize;
    end;
    AlignmentBytes := DSTypePackedSizeToBytes(Alignment);
    StorageSize := (StorageSize + AlignmentBytes - 1) and (0 - AlignmentBytes);
  end;
end;
{ @end $51D900 }

{ @routine $51D97C TDSTypeClass_CreateSubProgram }
function TDSTypeClass.CreateSubProgram(const AName: AnsiString; AReturnType: TDSTypeBase;
  Kind: TDSFunctionMode): TDSTypeCompileBase;
var
  SubProgram: TDSProgram;
begin
  Result := nil;
  if dsoSizeClose in Flags then Exit;
  if (Kind = dsfmFunction) and (AReturnType = nil) then Exit;
  if Kind = dsfmConstructor then
  begin
    if GetConstructorByName(AName) <> nil then
      Exit;
  end
  else if Kind = dsfmDestructor then
  begin
    if (GetDefDestructor <> nil) or not SameText(AName, Name) then
      Exit;
  end
  else if GetLocalObjectByName(AName) <> nil then
    Exit;
  SubProgram := TDSProgram.CreateInitialize(AName, [dsoOptimization, dsoClassMember], Self, AReturnType, Kind, nil);
  if SubProgram.CreateVariable('self', [dsoConst, dsoReference, dsoArgument], Self, 0, Point(0, 0)) = nil then
  begin
    SubProgram.Free;
    Exit;
  end;
  if SubProgram <> nil then
  begin
    if Kind in [dsfmConstructor, dsfmDestructor] then
      AddSpecial(SubProgram)
    else
      AddFunction(SubProgram);
    Result := SubProgram;
  end;
end;
{ @end $51D97C }

{ @routine $51DA90 TDSTypeClass_IsAssignable }
function TDSTypeClass.IsAssignable(Other: TDSTypeBase): Boolean;
begin
  Result := Self = Other;
end;
{ @end $51DA90 }

procedure TDSTypeClass.SetAddOptions(Value: TDSOptions);
begin
  if not (dsoSizeClose in Flags) then IncludeFlags := Value;
end;

procedure TDSTypeClass.SetRemOptions(Value: TDSOptions);
begin
  if not (dsoSizeClose in Flags) then ExcludeFlags := Value;
end;

{ @routine $51DA98 TDSTypeClass_CreateVariable }
function TDSTypeClass.CreateVariable(const AName: AnsiString; AFlags: TDSOptions;
  AType: TDSTypeBase; AIndirection: Integer; Location: TPoint): TDSVariable;
begin
  Result := nil;
  if not ((AType <> nil) and not (dsoSizeClose in Flags) and ((AName = '') or (GetLocalObjectByName(AName) = nil))) then Exit;
  Result := TDSVariable.CreateInitialize(AName, (AFlags + IncludeFlags) - ExcludeFlags,
    Self, AType, AIndirection, Location);
  if Result <> nil then
    AddVariable(Result);
end;
{ @end $51DA98 }

{ @routine $51DB14 TDSTypeClass_CreateConstant }
function TDSTypeClass.CreateConstant(const AName: AnsiString; AFlags: TDSOptions;
  AType: TDSTypeBase; Value: Variant): TDSConstant;
begin
  Result := nil;
  if not ((AType <> nil) and not (dsoSizeClose in Flags) and ((AName = '') or (GetLocalObjectByName(AName) = nil))) then Exit;
  Result := TDSConstant.CreateInitialize(AName, AFlags, Self, AType, Value);
  if Result <> nil then
    AddConstant(Result);
end;
{ @end $51DB14 }

{ @routine $51DBB8 TDSTypeClass_CreateArrayType }
function TDSTypeClass.CreateArrayType(const AName: AnsiString; AFlags: TDSOptions;
  LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeBase;
begin
  if AName <> '' then
    Result := GetTypeByName(AName)
  else
    Result := GetTypeByName(DSTypeArrayName(LowerBound, UpperBound, ElementType, ''));
  if (Result = nil) or (Result.TypeKind <> dstcArray) or
    (TDSTypeArray(Result).ElementType <> ElementType) or
    (TDSTypeArray(Result).LowerBound <> LowerBound) or
    (TDSTypeArray(Result).UpperBound <> UpperBound) then
  begin
    Result := TDSTypeArray.CreateInitialize(AName, AFlags, Self, LowerBound, UpperBound, ElementType);
    if Result <> nil then
      AddType(Result);
  end;
end;
{ @end $51DBB8 }

{ @routine $51DC84 TDSTypeClass_CreateClassType }
function TDSTypeClass.CreateClassType(const AName: AnsiString; AFlags: TDSOptions;
  Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase): TDSTypeBase;
begin
  Result := nil;
  if not ((AName = '') or (GetLocalObjectByName(AName) = nil)) then Exit;
  Result := TDSTypeClass.CreateInitialize(AName, AFlags, Self, Alignment, BaseClass);
  if Result <> nil then
    AddType(Result);
end;
{ @end $51DC84 }

{ @routine $51DCDC TDSTypeClass_ToString }
function TDSTypeClass.ToString: AnsiString;
begin
  Result := 'class ' + Name;
end;
{ @end $51DCDC }

{ @routine $51DD04 TDSTypeClass_Category }
function TDSTypeClass.Category: TDSCategory;
begin
  Result := dscType;
end;
{ @end $51DD04 }

// @unit-initialization $51DD38
// @unit-finalization $51DD08
initialization
finalization
end.
