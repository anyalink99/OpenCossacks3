unit GB00626E18;
interface
type
TW00626E18_0 = class;
TW00626E18_1 = ^TW00626E18_1R;
TV00626E18 = class;
TW00626E18_3 = ^TW00626E18_3R;
TW00626E18_4 = ^TW00626E18_4R;
TW00626E18_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW00626E18_1R = record
  F0: Integer;
end;
TV00626E18 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  procedure sub_00626E18(A: TW00626E18_0; B: TW00626E18_1; S0: TW00626E18_3; S1: TW00626E18_4);
end;
TW00626E18_3R = record
  F0: Integer;
end;
TW00626E18_4R = record
  F0: Integer;
end;
implementation
function TW00626E18_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00626E18.sub_00626E18(A: TW00626E18_0; B: TW00626E18_1; S0: TW00626E18_3; S1: TW00626E18_4);
begin
  if A.dep_0040BE30('Velocity') then begin
B.F0 := FC;
S0.F0 := F10;
S1.F0 := F14;
end else begin
if A.dep_0040BE30('Gravity') then begin
B.F0 := F18;
S0.F0 := F1C;
S1.F0 := F20;
end else begin
B.F0 := 0;
S0.F0 := 0;
S1.F0 := 0;
end;
end;
end;
end.
