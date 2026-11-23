unit GB006D3E1C;
interface
type
TW006D3E1C_0 = class;
TW006D3E1C_1 = ^TW006D3E1C_1R;
TV006D3E1C = class;
TW006D3E1C_3 = ^TW006D3E1C_3R;
TW006D3E1C_4 = ^TW006D3E1C_4R;
TW006D3E1C_5 = ^TW006D3E1C_5R;
TW006D3E1C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW006D3E1C_1R = record
  F0: Integer;
end;
TV006D3E1C = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  Pad1: array[0..7] of Byte;
  F64: Integer;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  procedure sub_006D3E1C(A: TW006D3E1C_0; B: TW006D3E1C_1; S0: TW006D3E1C_3; S1: TW006D3E1C_4; S2: TW006D3E1C_5);
end;
TW006D3E1C_3R = record
  F0: Integer;
end;
TW006D3E1C_4R = record
  F0: Integer;
end;
TW006D3E1C_5R = record
  F0: Integer;
end;
implementation
function TW006D3E1C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D3E1C.sub_006D3E1C(A: TW006D3E1C_0; B: TW006D3E1C_1; S0: TW006D3E1C_3; S1: TW006D3E1C_4; S2: TW006D3E1C_5);
begin
  if A.dep_0040BE30('Ambient') then begin
B.F0 := F1C;
S0.F0 := F20;
S1.F0 := F24;
S2.F0 := F28;
end else begin
if A.dep_0040BE30('Diffuse') then begin
B.F0 := F2C;
S0.F0 := F30;
S1.F0 := F34;
S2.F0 := F38;
end else begin
if A.dep_0040BE30('Emission') then begin
B.F0 := F3C;
S0.F0 := F40;
S1.F0 := F44;
S2.F0 := F48;
end else begin
if A.dep_0040BE30('Specular') then begin
B.F0 := F4C;
S0.F0 := F50;
S1.F0 := F54;
S2.F0 := F58;
end else begin
if A.dep_0040BE30('Color') then begin
B.F0 := F64;
S0.F0 := F68;
S1.F0 := F6C;
S2.F0 := F70;
end else begin
B.F0 := 0;
S0.F0 := 0;
S1.F0 := 0;
S2.F0 := 0;
end;
end;
end;
end;
end;
end;
end.
