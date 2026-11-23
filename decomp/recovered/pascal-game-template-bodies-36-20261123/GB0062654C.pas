unit GB0062654C;
interface
type
TW0062654C_0 = ^TW0062654C_0R;
TV0062654C = class;
TW0062654C_2 = ^TW0062654C_2R;
TW0062654C_3 = ^TW0062654C_3R;
TW0062654C_0R = record
  F0: Integer;
end;
TV0062654C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  procedure sub_0062654C(A: Integer; B: TW0062654C_0; S0: TW0062654C_2; S1: TW0062654C_3);
end;
TW0062654C_2R = record
  F0: Integer;
end;
TW0062654C_3R = record
  F0: Integer;
end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
implementation
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
begin Result := False; end;
procedure TV0062654C.sub_0062654C(A: Integer; B: TW0062654C_0; S0: TW0062654C_2; S1: TW0062654C_3);
begin
  if dep_0040BE30('MoveDir', A) then begin
B.F0 := F10;
S0.F0 := F14;
S1.F0 := F18;
end else begin
if dep_0040BE30('RollDir', A) then begin
B.F0 := F1C;
S0.F0 := F20;
S1.F0 := F24;
end else begin
B.F0 := 0;
S0.F0 := 0;
S1.F0 := 0;
end;
end;
end;
end.
