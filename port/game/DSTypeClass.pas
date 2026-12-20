unit DSTypeClass;
{$I oc3.inc}

{ Script class type (native code 0x51D80C..0x51DD3F, VMT 0x51D7A4, size $6C): a record/class type of the script
  language whose members are variables laid out by Sub_0051FBA8 with the alignment F60. Translated from the
  disassembly of decomp/game-g/cossacks.exe (decomp/ recovery carriers as a guide). The string operator handlers
  0x51DDC8..0x51E004 that the inventory files under this unit belong to DSTypeString. Script objects are
  in-memory only (not streamed). }

interface

uses
  Types, Variants, dsBase;

type
  { TDSTypeClass (VMT 0x51D7A4, size $6C) }
  TDSTypeClass = class(TDSTypeCompileBase)
  public
    F60: Byte;                                   { 60  member alignment (Sub_00518410 code) }
    F61: TDSFlags;                               { 61  flags added to member variables }
    F65: TDSFlags;                               { 65  flags removed from member variables }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); overload; override; { $10 0x51D80C }
    function Sub_0051FB98: Byte; override;                                       { $18 0x51DD04 }
    function Sub_0051FB9C: string; override;                                     { $1C 0x51DCDC }
    procedure Sub_0051FBA8; override;                                            { $20 0x51D900 }
    function Sub_00520010(Other: TDSTypeBase): Boolean; override;                { $28 0x51DA90 }
    function Sub_00520F9C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase; ALevel: Integer;
      const ACaret: TPoint): TDSBaseObject; override;                            { $2C 0x51DA98 }
    function Sub_0051F83C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
      Value: Variant): TDSBaseObject; override;                                  { $38 0x51DB14 }
    function Sub_0051F890(const AName: string; A, Low, High: Integer;
      ElemType: TDSTypeBase): TDSTypeBase; override;                             { $3C 0x51DBB8 }
    function Sub_0051F89C(const AName: string; AFlags: TDSFlags; AKind: Byte;
      AAncestor: Integer): TDSTypeBase; override;                                { $40 0x51DC84 }
    { $44 0x51D97C: native signature of slot $44 (declared (A, B, C: Integer): Boolean in dsBase, see
      DSProgram.needs.json). PORT: make it the override when dsBase is changed. }
    function Sub_0051F830(const AName: string; AResult: TDSTypeBase; AKind: Byte): TDSBaseObject; overload;
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; AKind: Byte;
      AAncestor: Integer); overload;                                             { 0x51D888 }
    destructor Destroy; override;                                                { 0x51D8D8 }
  end;

implementation

uses
  SysUtils, DSTypeArray, DSProgram;

type
  PDSFlags = ^TDSFlags;

function FlagsOf(A: Integer): TDSFlags; inline;
begin
  Result := PDSFlags(@A)^;
end;

const
  cMemberAdd: TDSFlags = [];                     { 0x51D87C }
  cMemberRemove: TDSFlags = [1, 4, 5, 7, 8, 10]; { 0x51D880 }
  cMethodFlags: TDSFlags = [7, 11];              { 0x51DA78 }
  cSelfFlags: TDSFlags = [3, 4, 5];              { 0x51DA7C }

{ TDSTypeClass }

constructor TDSTypeClass.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  F60 := 3;
  F61 := cMemberAdd;
  F65 := cMemberRemove;
  inherited Create(AName, AFlags, AOwner);
  FFlags := FFlags - [2];
  FKind := 7;
end;

constructor TDSTypeClass.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; AKind: Byte;
  AAncestor: Integer);
begin
  inherited Sub_0051F778(AName, AFlags, AOwner, nil, 0);
  F60 := AKind;
end;

destructor TDSTypeClass.Destroy;
begin
  inherited Destroy;
end;

procedure TDSTypeClass.Sub_0051FBA8;
var
  I, L: Integer;
begin
  if not (2 in FFlags) then
  begin
    inherited Sub_0051FBA8;
    FField30 := 0;
    for I := 0 to Sub_0051F980 - 1 do
    begin
      Sub_0051F958(I).Sub_0051FBA8;
      Sub_0051F958(I).Sub_0051FB6C(Pointer(PtrInt(FField30)));
      FField30 := FField30 + Sub_0051F958(I).Sub_0051FBD0;
    end;
    L := Sub_00518410(F60);
    FField30 := (FField30 + L - 1) and (0 - L);
  end;
end;

function TDSTypeClass.Sub_0051F830(const AName: string; AResult: TDSTypeBase; AKind: Byte): TDSBaseObject;
var
  O: TDSProgram;
begin
  Result := nil;
  if 2 in FFlags then
    Exit;
  if (AKind = 1) and (AResult = nil) then
    Exit;
  if AKind = 3 then
  begin
    if Sub_00520328(AName) <> nil then
      Exit;
  end
  else if AKind = 4 then
  begin
    if Sub_005202F8 <> nil then
      Exit;
    if not SameText(AName, FName) then
      Exit;
  end
  else if Sub_0051FC68(AName) <> nil then
    Exit;
  O := TDSProgram.Create(AName, cMethodFlags, Self, AResult, AKind, nil);
  if O.Sub_00520F9C('self', cSelfFlags, Self, 0, Point(0, 0)) = nil then
  begin
    O.Free;
    Exit;
  end;
  if O <> nil then
  begin
    if AKind in [3, 4] then
      Sub_005203C4(O)
    else
      Sub_005203B8(O);
    Result := O;
  end;
end;

function TDSTypeClass.Sub_00520010(Other: TDSTypeBase): Boolean;
begin
  Result := Pointer(Other) = Pointer(Self);
end;

function TDSTypeClass.Sub_00520F9C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
  ALevel: Integer; const ACaret: TPoint): TDSBaseObject;
var
  Caret: TPoint;
begin
  Caret := ACaret;
  Result := nil;
  if (ADataType <> nil) and not (2 in FFlags) then
    if (AName = '') or (Sub_0051FC68(AName) = nil) then
    begin
      Result := TDSVariable.Create(AName, (F61 + AFlags) - F65, Self, ADataType, ALevel, Caret);
      if Result <> nil then
        Sub_0051F944(Result);
    end;
end;

function TDSTypeClass.Sub_0051F83C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
  Value: Variant): TDSBaseObject;
begin
  Result := nil;
  if (ADataType <> nil) and not (2 in FFlags) then
    if (AName = '') or (Sub_0051FC68(AName) = nil) then
    begin
      Result := TDSConstant.Create(AName, AFlags, Self, ADataType, Value);
      if Result <> nil then
        Sub_005203D0(Result);
    end;
end;

function TDSTypeClass.Sub_0051F890(const AName: string; A, Low, High: Integer;
  ElemType: TDSTypeBase): TDSTypeBase;
var
  S: string;
begin
  if AName <> '' then
    Result := Sub_0051FCB0(AName)
  else
  begin
    S := Sub_00517FF0(Low, High, ElemType, '');
    Result := Sub_0051FCB0(S);
  end;
  if (Result = nil) or (Result.FKind <> 6) or (TDSTypeArray(Result).FElemType <> ElemType) or
    (TDSTypeArray(Result).FLow <> Low) or (TDSTypeArray(Result).FHigh <> High) then
  begin
    Result := TDSTypeArray.Create(AName, FlagsOf(A), Self, Low, High, ElemType);
    if Result <> nil then
      Sub_005203DC(Result);
  end;
end;

function TDSTypeClass.Sub_0051F89C(const AName: string; AFlags: TDSFlags; AKind: Byte;
  AAncestor: Integer): TDSTypeBase;
begin
  Result := nil;
  if (AName = '') or (Sub_0051FC68(AName) = nil) then
  begin
    Result := TDSTypeClass.Create(AName, AFlags, Self, AKind, AAncestor);
    if Result <> nil then
      Sub_005203DC(Result);
  end;
end;

function TDSTypeClass.Sub_0051FB9C: string;
begin
  Result := 'class ' + FName;
end;

function TDSTypeClass.Sub_0051FB98: Byte;
begin
  Result := 6;
end;

end.
