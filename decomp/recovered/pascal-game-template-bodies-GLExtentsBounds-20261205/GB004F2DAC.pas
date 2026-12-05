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
const
  { GLScene's extent seeds (GLMesh/GLVectorFileObjects GetExtents: names, type and values; 1e50 overflows Single
    to +/-Inf as natively). GLScene declares them local to GetExtents; declared at unit level here so that the
    compile publishes them; values, type and placement proved by the compile. }
  cBigValue: Single = 1e50;
  cSmallValue: Single = -1e50;
procedure dep_004A2188(var V: TV3; X, Y, Z: Single);
implementation
procedure dep_004A2188(var V: TV3; X, Y, Z: Single); begin end;
procedure TX.sub_004F2DAC(var Mn, Mx: TV3);
var I, J: Integer; S: Single;
begin
  dep_004A2188(Mn, cBigValue, cBigValue, cBigValue);
  dep_004A2188(Mx, cSmallValue, cSmallValue, cSmallValue);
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
