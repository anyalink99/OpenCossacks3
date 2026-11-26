unit GB004F2DAC;
interface
type
TV3 = array[0..2] of Single;
TR = record Pad: array[0..$23] of Byte; V: TV3; end;
TArr = array[0..1000] of TR;
PArr = ^TArr;
TX = class(TObject)
  Pad: array[0..$17-4] of Byte;
  F18: PArr;
  F1C: Integer;
  procedure sub_004F2DAC(var Mn, Mx: TV3);
end;
var dep_008F5BDC, dep_008F5BE0: Single;
procedure dep_004A2188(var V: TV3; X, Y, Z: Single);
implementation
procedure dep_004A2188(var V: TV3; X, Y, Z: Single); begin end;
procedure TX.sub_004F2DAC(var Mn, Mx: TV3);
var I, J: Integer; S: Single;
begin
  dep_004A2188(Mn, dep_008F5BDC, dep_008F5BDC, dep_008F5BDC);
  dep_004A2188(Mx, dep_008F5BE0, dep_008F5BE0, dep_008F5BE0);
  for I := 0 to F1C - 1 do
    with F18^[I] do
      for J := 0 to 2 do
      begin
        S := V[J];
        if S < Mn[J] then Mn[J] := S;
        if S > Mx[J] then Mx[J] := S;
      end;
end;
end.
