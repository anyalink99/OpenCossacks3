unit GB0087C8D0;
interface
type
TW0087C8D0_0 = class;
TW0087C8D0_1 = ^TW0087C8D0_1R;
TV0087C8D0 = class;
TW0087C8D0_3 = ^TW0087C8D0_3R;
TW0087C8D0_4 = ^TW0087C8D0_4R;
TW0087C8D0_5 = ^TW0087C8D0_5R;
TW0087C8D0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW0087C8D0_1R = record
  F0: Integer;
end;
TV0087C8D0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
  F80: Integer;
  F84: Integer;
  Pad1: array[0..59] of Byte;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
  FD8: Integer;
  FDC: Integer;
  FE0: Integer;
  procedure sub_0087C8D0(A: TW0087C8D0_0; B: TW0087C8D0_1; S0: TW0087C8D0_3; S1: TW0087C8D0_4; S2: TW0087C8D0_5);
end;
TW0087C8D0_3R = record
  F0: Integer;
end;
TW0087C8D0_4R = record
  F0: Integer;
end;
TW0087C8D0_5R = record
  F0: Integer;
end;
implementation
function TW0087C8D0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0087C8D0.sub_0087C8D0(A: TW0087C8D0_0; B: TW0087C8D0_1; S0: TW0087C8D0_3; S1: TW0087C8D0_4; S2: TW0087C8D0_5);
begin
  if A.dep_0040BE30('ColorStart') then begin
B.F0 := FC4;
S0.F0 := FC8;
S1.F0 := FCC;
S2.F0 := FD0;
end else begin
if A.dep_0040BE30('ColorEnd') then begin
B.F0 := FD4;
S0.F0 := FD8;
S1.F0 := FDC;
S2.F0 := FE0;
end else begin
if A.dep_0040BE30('Direction') then begin
B.F0 := F68;
S0.F0 := F6C;
S1.F0 := F70;
S2.F0 := F74;
end else begin
if not A.dep_0040BE30('Up') then Exit;
B.F0 := F78;
S0.F0 := F7C;
S1.F0 := F80;
S2.F0 := F84;
end;
end;
end;
end;
end.
