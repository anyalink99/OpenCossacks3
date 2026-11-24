unit GB006BC710;
interface
type
TW006BC710_0 = class;
TW006BC710_1 = class;
TW006BC710_2 = class;
TW006BC710_3 = class;
TW006BC710_4 = class;
TW006BC710_5 = class;
TW006BC710_6 = class;
TW006BC710_7 = class;
TW006BC710_8 = class;
TW006BC710_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW006BC710_7;
end;
TW006BC710_1 = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: TW006BC710_2;
end;
TW006BC710_2 = class(TObject)
  function dep_00862030(P0: Integer): TW006BC710_0;
end;
TW006BC710_3 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW006BC710_1;
  Pad1: array[0..51] of Byte;
  F88: TW006BC710_6;
end;
TW006BC710_4 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BC710_3;
end;
TW006BC710_5 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  function V17(P0: Integer): Boolean; virtual;
  procedure V18(P0: TObject); virtual;
end;
TW006BC710_6 = class(TObject)
  function dep_008351CC: TW006BC710_5;
end;
TW006BC710_7 = class(TObject)
  function dep_00861964: Integer;
  function dep_008618DC(P0: Integer): TW006BC710_8;
end;
TW006BC710_8 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  Pad1: array[0..44] of Byte;
  F45: Byte;
end;
TV006BC710 = class(TObject) function sub_006BC710(A: Integer; B: Integer; S0: Integer): Boolean; end;
function dep_00705944: TW006BC710_4;
implementation
function TW006BC710_2.dep_00862030(P0: Integer): TW006BC710_0;
begin Result := nil; end;
procedure TW006BC710_5.V0;
begin end;
procedure TW006BC710_5.V1;
begin end;
procedure TW006BC710_5.V2;
begin end;
procedure TW006BC710_5.V3;
begin end;
procedure TW006BC710_5.V4;
begin end;
procedure TW006BC710_5.V5;
begin end;
procedure TW006BC710_5.V6;
begin end;
procedure TW006BC710_5.V7;
begin end;
procedure TW006BC710_5.V8;
begin end;
procedure TW006BC710_5.V9;
begin end;
procedure TW006BC710_5.V10;
begin end;
procedure TW006BC710_5.V11;
begin end;
procedure TW006BC710_5.V12;
begin end;
procedure TW006BC710_5.V13;
begin end;
procedure TW006BC710_5.V14;
begin end;
procedure TW006BC710_5.V15;
begin end;
procedure TW006BC710_5.V16;
begin end;
function TW006BC710_5.V17(P0: Integer): Boolean;
begin Result := False; end;
procedure TW006BC710_5.V18(P0: TObject);
begin end;
function TW006BC710_6.dep_008351CC: TW006BC710_5;
begin Result := nil; end;
function TW006BC710_7.dep_00861964: Integer;
begin Result := 0; end;
function TW006BC710_7.dep_008618DC(P0: Integer): TW006BC710_8;
begin Result := nil; end;
function dep_00705944: TW006BC710_4;
begin Result := nil; end;
function TV006BC710.sub_006BC710(A: Integer; B: Integer; S0: Integer): Boolean;
var L0: TW006BC710_0; L1: Integer; I2: Integer; L3: TW006BC710_8;
begin
  L0 := dep_00705944.F4C.F50.F78.dep_00862030(S0);
  if (L0 <> nil) and (Pointer(dep_00705944.F4C.F88.dep_008351CC) <> nil) then begin
L1 := L0.FC.dep_00861964;
for I2 := (L1 - 1) downto 0 do begin
L3 := L0.FC.dep_008618DC(I2);
if L3 <> nil then begin
if not dep_00705944.F4C.F88.dep_008351CC.V17(L3.F14) then begin
dep_00705944.F4C.F88.dep_008351CC.V18(L3);
L3.F45 := 1;
end;
end;
end;
end;
  Result := True;
end;
end.
