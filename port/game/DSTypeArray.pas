unit DSTypeArray;
{$I oc3.inc}

{ Script array type (native code 0x517FD4..0x51873B, VMT 0x517F98, size $40). Translated from this repository's
  decomp/ recovery and checked against the disassembly of the game binary. Script objects are in-memory only. }

interface

uses
  SysUtils, dsBase;

type
  { TDSTypeArray (VMT 0x517F98, size $40) }
  TDSTypeArray = class(TDSTypeBase)
  public
    FLow: Integer;                               { 34 }
    FHigh: Integer;                              { 38 }
    FElemType: TDSTypeBase;                      { 3C }
    function Sub_0051FBD0: Integer; override;                                    { $08 0x5185BC  data size }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); overload; override; { $10 0x5184AC }
    function Sub_0051FB9C: string; override;                                     { $1C 0x5185DC }
    procedure Sub_0051FBA8; override;                                            { $20 0x5186E8 }
    function Sub_00520010(Other: TDSTypeBase): Boolean; override;                { $28 0x5185D4 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; ALow, AHigh: Integer;
      AElemType: TDSTypeBase); overload;                                         { 0x5184F0 }
    function Sub_00517FD4: string;                                               { symbol name }
    function Sub_00518184: string;                                               { type text }
  end;

function Sub_00517FF0(Low, High: Integer; ElemType: TDSTypeBase; const Prefix: string): string; overload;
function Sub_00517FF0(Low, High: Integer; ElemType: TDSTypeBase; Prefix: Integer): string; overload; { Prefix = 0: '' }
function Sub_005181A0(Low, High: Integer; ElemType: TDSTypeBase; const Prefix: string): string;
function Sub_00518340(const Value: string): string;
function Sub_00518410(A: Byte): Integer;
function Sub_0051846C(X: Integer): Byte;

implementation

{ $00517FF0: mangled symbol name of an array type }
function Sub_00517FF0(Low, High: Integer; ElemType: TDSTypeBase; const Prefix: string): string;
var
  E: TDSTypeArray;
begin
  E := nil;
  if ElemType.FKind = 6 then
    E := TDSTypeArray(ElemType);                 { PORT: only an array type (kind 6) is one; the original reads its
                                                   fields only then, the port's cast is checked (-CR) }
  if Low = 0 then
  begin
    if ElemType.FKind = 6 then
      Result := Sub_00517FF0(E.FLow, E.FHigh, E.FElemType, Prefix + '_' + IntToStr(High - Low + 1) + '_')
    else
      Result := ElemType.FName + Prefix + '_' + IntToStr(High - Low + 1) + '_';
  end
  else if ElemType.FKind = 6 then
    Result := Sub_00517FF0(E.FLow, E.FHigh, E.FElemType,
      Prefix + '_' + IntToStr(Low) + 'dd' + IntToStr(High) + '_')
  else
    Result := ElemType.FName + Prefix + '_' + IntToStr(Low) + 'dd' + IntToStr(High) + '_';
end;

function Sub_00517FF0(Low, High: Integer; ElemType: TDSTypeBase; Prefix: Integer): string;
begin
  Result := Sub_00517FF0(Low, High, ElemType, '');
end;

{ $005181A0: declaration text of an array type }
function Sub_005181A0(Low, High: Integer; ElemType: TDSTypeBase; const Prefix: string): string;
var
  E: TDSTypeArray;
begin
  E := nil;
  if ElemType.FKind = 6 then
    E := TDSTypeArray(ElemType);                 { PORT: only an array type (kind 6) is one; the original reads its
                                                   fields only then, the port's cast is checked (-CR) }
  if Low = 0 then
  begin
    if ElemType.FKind = 6 then
      Result := Sub_005181A0(E.FLow, E.FHigh, E.FElemType, Prefix + '[' + IntToStr(High - Low + 1) + ']')
    else
      Result := ElemType.FName + Prefix + '[' + IntToStr(High - Low + 1) + ']';
  end
  else if ElemType.FKind = 6 then
    Result := Sub_005181A0(E.FLow, E.FHigh, E.FElemType,
      Prefix + '[' + IntToStr(Low) + '..' + IntToStr(High) + ']')
  else
    Result := ElemType.FName + Prefix + '[' + IntToStr(Low) + '..' + IntToStr(High) + ']';
end;

{ $00518340 }
function Sub_00518340(const Value: string): string;
var
  I: Integer;
begin
  Result := Value;
  for I := Length(Result) downto 1 do
    if Result[I] in ['[', ']'] then
      Result[I] := '_'
    else if Result[I] = '.' then
      Result[I] := 'd'
    else if Result[I] = ',' then
    begin
      Result[I] := '_';
      Insert('_', Result, I);
    end
    else if Result[I] = ' ' then
      Delete(Result, I, 1);
end;

{ $00518410 }
function Sub_00518410(A: Byte): Integer;
begin
  case Integer(A) and $7F of
    1: Result := 1;
    2: Result := 2;
    3: Result := 4;
    4: Result := 8;
    5: Result := $10;
    6: Result := $20;
    7: Result := $40;
  else
    Result := 0;
  end;
end;

{ $0051846C }
function Sub_0051846C(X: Integer): Byte;
begin
  case X of
    1: Result := 1;
    2: Result := 2;
    4: Result := 3;
    8: Result := 4;
    $10: Result := 5;
    $20: Result := 6;
    $40: Result := 7;
  else
    Result := 0;
  end;
end;

{ TDSTypeArray }

function TDSTypeArray.Sub_00517FD4: string;
begin
  Result := Sub_00517FF0(FLow, FHigh, FElemType, '');
end;

function TDSTypeArray.Sub_00518184: string;
begin
  Result := Sub_005181A0(FLow, FHigh, FElemType, '');
end;

constructor TDSTypeArray.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AOwner);
end;

constructor TDSTypeArray.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; ALow, AHigh: Integer;
  AElemType: TDSTypeBase);
var
  NameValue: string;
begin
  if AName = '' then
    NameValue := Sub_00517FF0(ALow, AHigh, AElemType, '')
  else
    NameValue := AName;
  inherited Sub_0051FF3C(NameValue, AFlags, AOwner, 0, 0, 6, 0);
  FLow := ALow;
  FHigh := AHigh;
  FElemType := AElemType;
  if 2 in FElemType.FFlags then
    Sub_0051FBA8;
end;

function TDSTypeArray.Sub_0051FBD0: Integer;
begin
  Result := FElemType.Sub_0051FBD0 * (FHigh - FLow + 1);
end;

function TDSTypeArray.Sub_00520010(Other: TDSTypeBase): Boolean;
begin
  Result := Pointer(Other) = Pointer(Self);
end;

function TDSTypeArray.Sub_0051FB9C: string;
begin
  if FElemType <> nil then
    Result := 'array [' + IntToStr(FLow) + '..' + IntToStr(FHigh) + '] of ' + FElemType.Sub_0051FB9C
  else
    Result := 'array [' + IntToStr(FLow) + '..' + IntToStr(FHigh) + '] of void';
end;

procedure TDSTypeArray.Sub_0051FBA8;
begin
  if not (2 in FFlags) then
  begin
    inherited Sub_0051FBA8;
    FElemType.Sub_0051FBA8;
  end;
end;

end.
