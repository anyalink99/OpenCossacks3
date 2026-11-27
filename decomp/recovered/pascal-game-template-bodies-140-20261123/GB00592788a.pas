unit GB00592788a;
interface
type
TR = record A, B, C, D: Integer; end;
TP = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Integer;
  F40: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Single;
  procedure sub_00592788(P: TP);
end;
implementation
procedure TX.sub_00592788(P: TP);
var R: TR;
  procedure dep_005922D4(var Q: TR; AW, AH: Integer; N: Integer; O: Single);
  begin
    if P = nil then R.A := 0;
  end;
begin
  R.A := 0;
  R.B := 0;
  R.C := P.F3C;
  R.D := P.F40;
  dep_005922D4(R, R.C, R.D, $60, FA4);
end;
end.
