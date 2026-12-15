unit dsTypeArray;

interface

uses dsBase;

type
  TDSTypeArray = class(TDSTypeBase) // @size $40
  public
    LowerBound: Integer; // @offset $34
    UpperBound: Integer; // @offset $38
    ElementType: TDSTypeBase; // @offset $3C
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $5184AC @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject; ALowerBound, AUpperBound: Integer;
      AElementType: TDSTypeBase); // @addr $5184F0
    function GetSize: Integer; override; // @addr $5185BC @slot $08
    function IsAssignable(Other: TDSTypeBase): Boolean; override; // @addr $5185D4 @slot $28
    function ToString: AnsiString; override; // @addr $5185DC @slot $1C
    procedure EditClose; override; // @addr $5186E8 @slot $20
  end;

function DSTypeArrayName(ArrayType: TDSTypeArray): AnsiString; overload; // @addr $517FD4 @identity DSTypeArrayNameOf
function DSTypeArrayName(LowerBound, UpperBound: Integer;
  ElementType: TDSTypeBase; Prefix: AnsiString): AnsiString; overload; // @addr $517FF0
function DSTypeArrayName(LowerBound, UpperBound: Integer; ElementType, Prefix: AnsiString): AnsiString; overload; // @unbound @identity DSTypeArrayNameText
function DSTypeArraySyntax(ArrayType: TDSTypeArray): AnsiString; overload; // @addr $518184 @identity DSTypeArraySyntaxOf
function DSTypeArraySyntax(LowerBound, UpperBound: Integer;
  ElementType: TDSTypeBase; Prefix: AnsiString): AnsiString; overload; // @addr $5181A0
function DSTypeArraySyntax(LowerBound, UpperBound: Integer; ElementType, Prefix: AnsiString): AnsiString; overload; // @unbound @identity DSTypeArraySyntaxText
function DSTypeArrayNameToSyntax(Name: AnsiString): AnsiString; // @unbound
function DSTypeArraySyntaxToName(Declaration: AnsiString): AnsiString; // @addr $518340
function DSTypePackedSizeToBytes(SizeCode: TDSTypePackedSize): Integer; // @addr $518410
function DSTypePackedBytesToSize(Count: Integer): TDSTypePackedSize; // @addr $51846C

implementation

uses SysUtils;

{ @routine $517FD4 DSTypeArrayNameOf }
function DSTypeArrayName(ArrayType: TDSTypeArray): AnsiString; // @identity DSTypeArrayNameOf
begin
  Result := DSTypeArrayName(ArrayType.LowerBound, ArrayType.UpperBound, ArrayType.ElementType, '');
end;
{ @end $517FD4 }

{ @routine $517FF0 DSTypeArrayName }
function DSTypeArrayName(LowerBound, UpperBound: Integer;
  ElementType: TDSTypeBase; Prefix: AnsiString): AnsiString;
begin
  if LowerBound = 0 then
  begin
    if ElementType.TypeKind = dstcArray then
      Result := DSTypeArrayName(TDSTypeArray(ElementType).LowerBound,
        TDSTypeArray(ElementType).UpperBound, TDSTypeArray(ElementType).ElementType,
        Prefix + '_' + IntToStr(UpperBound - LowerBound + 1) + '_')
    else
      Result := ElementType.Name + Prefix + '_' +
        IntToStr(UpperBound - LowerBound + 1) + '_';
  end
  else
    if ElementType.TypeKind = dstcArray then
      Result := DSTypeArrayName(TDSTypeArray(ElementType).LowerBound,
        TDSTypeArray(ElementType).UpperBound, TDSTypeArray(ElementType).ElementType,
        Prefix + '_' + IntToStr(LowerBound) + 'dd' + IntToStr(UpperBound) + '_')
    else
      Result := ElementType.Name + Prefix + '_' +
        IntToStr(LowerBound) + 'dd' + IntToStr(UpperBound) + '_';
end;
{ @end $517FF0 }

function DSTypeArrayName(LowerBound, UpperBound: Integer; ElementType, Prefix: AnsiString): AnsiString; // @identity DSTypeArrayNameText
begin
  if LowerBound = 0 then
    Result := ElementType + Prefix + '_' + IntToStr(UpperBound - LowerBound + 1) + '_'
  else
    Result := ElementType + Prefix + '_' + IntToStr(LowerBound) + 'dd' + IntToStr(UpperBound) + '_';
end;

{ @routine $518184 DSTypeArraySyntaxOf }
function DSTypeArraySyntax(ArrayType: TDSTypeArray): AnsiString; // @identity DSTypeArraySyntaxOf
begin
  Result := DSTypeArraySyntax(ArrayType.LowerBound, ArrayType.UpperBound, ArrayType.ElementType, '');
end;
{ @end $518184 }

{ @routine $5181A0 DSTypeArraySyntax }
function DSTypeArraySyntax(LowerBound, UpperBound: Integer;
  ElementType: TDSTypeBase; Prefix: AnsiString): AnsiString;
begin
  if LowerBound = 0 then
  begin
    if ElementType.TypeKind = dstcArray then
      Result := DSTypeArraySyntax(TDSTypeArray(ElementType).LowerBound,
        TDSTypeArray(ElementType).UpperBound, TDSTypeArray(ElementType).ElementType,
        Prefix + '[' + IntToStr(UpperBound - LowerBound + 1) + ']')
    else
      Result := ElementType.Name + Prefix + '[' +
        IntToStr(UpperBound - LowerBound + 1) + ']';
  end
  else
    if ElementType.TypeKind = dstcArray then
      Result := DSTypeArraySyntax(TDSTypeArray(ElementType).LowerBound,
        TDSTypeArray(ElementType).UpperBound, TDSTypeArray(ElementType).ElementType,
        Prefix + '[' + IntToStr(LowerBound) + '..' + IntToStr(UpperBound) + ']')
    else
      Result := ElementType.Name + Prefix + '[' +
        IntToStr(LowerBound) + '..' + IntToStr(UpperBound) + ']';
end;
{ @end $5181A0 }

function DSTypeArraySyntax(LowerBound, UpperBound: Integer; ElementType, Prefix: AnsiString): AnsiString; // @identity DSTypeArraySyntaxText
begin
  if LowerBound = 0 then
    Result := ElementType + Prefix + '[' + IntToStr(UpperBound - LowerBound + 1) + ']'
  else
    Result := ElementType + Prefix + '[' + IntToStr(LowerBound) + '..' + IntToStr(UpperBound) + ']';
end;

{ @routine $518340 DSTypeArraySyntaxToName }
function DSTypeArraySyntaxToName(Declaration: AnsiString): AnsiString;
var
  Index: Integer;
begin
  Result := Declaration;
  for Index := Length(Result) downto 1 do
  begin
    if Result[Index] in ['[', ']'] then
      Result[Index] := '_'
    else if Result[Index] = '.' then
      Result[Index] := 'd'
    else if Result[Index] = ',' then
    begin
      Result[Index] := '_';
      Insert('_', Result, Index);
    end
    else if Result[Index] = ' ' then
      Delete(Result, Index, 1);
  end;
end;
{ @end $518340 }

function DSTypeArrayNameToSyntax(Name: AnsiString): AnsiString;
var
  I, Finish: Integer;

  function IsValidArrayIndex(Start: Integer; Text: AnsiString; var Stop: Integer): Boolean;
  var
    J: Integer;
  begin
    Result := False;
    Stop := -1;
    if (Start <= 0) or (Start > Length(Text)) or (Text[Start] <> '_') then Exit;
    for J := Start + 1 to Length(Text) do
      if not (Text[J] in ['0'..'9', 'd', ',', '"']) then
      begin
        if (Text[J] = '_') and ((J = Length(Text)) or IsValidArrayIndex(J + 1, Text, Stop)) then
        begin
          Result := True;
          Stop := J;
        end;
        Exit;
      end;
  end;

  procedure DoNameToSyntax(Start, Stop: Integer; var Text: AnsiString);
  var
    J: Integer;
  begin
    Text[Start] := '[';
    Text[Stop] := ']';
    for J := Start to Stop do
      if Text[J] = 'd' then Text[J] := '.';
  end;

begin
  Result := Name;
  for I := 1 to Length(Result) do
    if (Result[I] = '_') and IsValidArrayIndex(I, Result, Finish) then
      DoNameToSyntax(I, Finish, Result);
end;

{ @routine $518410 DSTypePackedSizeToBytes }
function DSTypePackedSizeToBytes(SizeCode: TDSTypePackedSize): Integer;
begin
  case SizeCode of
    dstPackedSize1: Result := 1;
    dstPackedSize2: Result := 2;
    dstPackedSize4: Result := 4;
    dstPackedSize8: Result := 8;
    dstPackedSize16: Result := 16;
    dstPackedSize32: Result := 32;
    dstPackedSize64: Result := 64;
  else
    Result := 0;
  end;
end;
{ @end $518410 }

{ @routine $51846C DSTypePackedBytesToSize }
function DSTypePackedBytesToSize(Count: Integer): TDSTypePackedSize;
begin
  case Count of
     1: Result := dstPackedSize1;
     2: Result := dstPackedSize2;
     4: Result := dstPackedSize4;
     8: Result := dstPackedSize8;
    16: Result := dstPackedSize16;
    32: Result := dstPackedSize32;
    64: Result := dstPackedSize64;
  else
    Result := dstPackedSizeError;
  end;
end;
{ @end $51846C }

{ @routine $5184AC TDSTypeArray_Create }
constructor TDSTypeArray.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AParent);
end;
{ @end $5184AC }

{ @routine $5184F0 TDSTypeArray_CreateInitialize }
constructor TDSTypeArray.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject; ALowerBound, AUpperBound: Integer; AElementType: TDSTypeBase);
var
  ResolvedName: AnsiString;
begin
  if AName = '' then
    ResolvedName := DSTypeArrayName(ALowerBound, AUpperBound, AElementType, '')
  else
    ResolvedName := AName;
  inherited CreateInitialize(ResolvedName, AFlags, AParent, 0, False, dstcArray, nil);
  LowerBound := ALowerBound;
  UpperBound := AUpperBound;
  ElementType := AElementType;
  if dsoSizeClose in ElementType.Flags then
    EditClose;
end;
{ @end $5184F0 }

{ @routine $5185BC TDSTypeArray_GetSize }
function TDSTypeArray.GetSize: Integer;
begin
  Result := (UpperBound - LowerBound + 1) * ElementType.GetSize;
end;
{ @end $5185BC }

{ @routine $5185D4 TDSTypeArray_IsAssignable }
function TDSTypeArray.IsAssignable(Other: TDSTypeBase): Boolean;
begin
  Result := Self = Other;
end;
{ @end $5185D4 }

{ @routine $5185DC TDSTypeArray_ToString }
function TDSTypeArray.ToString: AnsiString;
begin
  if ElementType <> nil then
    Result := 'array [' + IntToStr(LowerBound) + '..' + IntToStr(UpperBound) +
      '] of ' + ElementType.ToString
  else
    Result := 'array [' + IntToStr(LowerBound) + '..' + IntToStr(UpperBound) + '] of void';
end;
{ @end $5185DC }

{ @routine $5186E8 TDSTypeArray_EditClose }
procedure TDSTypeArray.EditClose;
begin
  if not (dsoSizeClose in Flags) then
  begin
    inherited EditClose;
    ElementType.EditClose;
  end;
end;
{ @end $5186E8 }

// @unit-initialization $518734
// @unit-finalization $518704
initialization
finalization

end.
