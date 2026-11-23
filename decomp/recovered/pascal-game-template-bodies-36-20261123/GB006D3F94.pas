unit GB006D3F94;
interface
type
TW006D3F94_0 = class;
TW006D3F94_1 = ^TW006D3F94_1R;
TV006D3F94 = class;
TW006D3F94_3 = ^TW006D3F94_3R;
TW006D3F94_4 = ^TW006D3F94_4R;
TW006D3F94_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW006D3F94_1R = record
  F0: Integer;
end;
TV006D3F94 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  Pad1: array[0..3] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  Pad2: array[0..3] of Byte;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  Pad3: array[0..3] of Byte;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  Pad4: array[0..11] of Byte;
  F64: Integer;
  F68: Integer;
  F6C: Integer;
  procedure sub_006D3F94(A: TW006D3F94_0; B: TW006D3F94_1; S0: TW006D3F94_3; S1: TW006D3F94_4);
end;
TW006D3F94_3R = record
  F0: Integer;
end;
TW006D3F94_4R = record
  F0: Integer;
end;
implementation
function TW006D3F94_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006D3F94.sub_006D3F94(A: TW006D3F94_0; B: TW006D3F94_1; S0: TW006D3F94_3; S1: TW006D3F94_4);
begin
  if A.dep_0040BE30('Ambient') then begin
B.F0 := F1C;
S0.F0 := F20;
S1.F0 := F24;
end else begin
if A.dep_0040BE30('Diffuse') then begin
B.F0 := F2C;
S0.F0 := F30;
S1.F0 := F34;
end else begin
if A.dep_0040BE30('Emission') then begin
B.F0 := F3C;
S0.F0 := F40;
S1.F0 := F44;
end else begin
if A.dep_0040BE30('Specular') then begin
B.F0 := F4C;
S0.F0 := F50;
S1.F0 := F54;
end else begin
if A.dep_0040BE30('Color') then begin
B.F0 := F64;
S0.F0 := F68;
S1.F0 := F6C;
end else begin
B.F0 := 0;
S0.F0 := 0;
S1.F0 := 0;
end;
end;
end;
end;
end;
end;
end.
