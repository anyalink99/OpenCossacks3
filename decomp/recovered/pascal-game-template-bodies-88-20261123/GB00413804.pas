unit GB00413804;
interface
type
TRegs = record A, B, C, D: Cardinal; end;
TG = record
  F0: Byte; Pad1: array[1..3] of Byte;
  F4: Cardinal;
  F8: Byte; F9: Byte; PadA: Word;
  FC: Word; FE: Word; F10: Word;
end;
var dep_008FF9C4: TG;
procedure dep_004131DC(Leaf: Cardinal; var R: TRegs);
procedure sub_00413804;
implementation
procedure dep_004131DC(Leaf: Cardinal; var R: TRegs); begin end;
procedure sub_00413804;
var R: TRegs; P: ^TG;
begin
  P := @dep_008FF9C4;
  dep_004131DC($80000005, R);
  if not (P.F0 in [3..4]) then
  begin
    P.FC := R.D shr 24;
    P.FE := R.C shr 24;
  end;
  dep_004131DC($80000006, R);
  if (P.F0 = 1) and ((P.F4 and $FFF) = $630) then
    P.F10 := $40
  else if (P.F0 = 2) and (P.F8 = 6) and (P.F9 in [7..8]) then
    P.F10 := R.C shr 24
  else
    P.F10 := R.C shr 16;
end;
end.
