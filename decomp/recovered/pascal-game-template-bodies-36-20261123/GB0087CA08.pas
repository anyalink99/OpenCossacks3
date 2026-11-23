unit GB0087CA08;
interface
type
TW0087CA08_0 = class;
TW0087CA08_1 = ^TW0087CA08_1R;
TV0087CA08 = class;
TW0087CA08_3 = ^TW0087CA08_3R;
TW0087CA08_4 = ^TW0087CA08_4R;
TW0087CA08_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW0087CA08_1R = record
  F0: Integer;
end;
TV0087CA08 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  procedure sub_0087CA08(A: TW0087CA08_0; B: TW0087CA08_1; S0: TW0087CA08_3; S1: TW0087CA08_4);
end;
TW0087CA08_3R = record
  F0: Integer;
end;
TW0087CA08_4R = record
  F0: Integer;
end;
implementation
function TW0087CA08_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0087CA08.sub_0087CA08(A: TW0087CA08_0; B: TW0087CA08_1; S0: TW0087CA08_3; S1: TW0087CA08_4);
begin
  if A.dep_0040BE30('PositionDispersionRange') then begin
B.F0 := F44;
S0.F0 := F48;
S1.F0 := F4C;
end else begin
if A.dep_0040BE30('Offset') then begin
B.F0 := F50;
S0.F0 := F54;
S1.F0 := F58;
end else begin
if not A.dep_0040BE30('ScaleFactor') then Exit;
B.F0 := F5C;
S0.F0 := F60;
S1.F0 := F64;
end;
end;
end;
end.
