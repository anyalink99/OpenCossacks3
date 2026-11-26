unit GB00828E3C;
interface
type
TV3 = array[0..2] of Single;
TBox = array[0..3] of TV3;
procedure dep_004A2188(var V: TV3; X, Y, Z: Single);
procedure sub_00828E3C(const P: TBox; var Mn, Mx: TV3);
implementation
procedure dep_004A2188(var V: TV3; X, Y, Z: Single); begin end;
procedure sub_00828E3C(const P: TBox; var Mn, Mx: TV3);
var I, J: Integer; S: Single; V: TV3;
begin
  dep_004A2188(Mn, 3.4e38, 3.4e38, 3.4e38);
  dep_004A2188(Mx, -3.4e38, -3.4e38, -3.4e38);
  for I := 0 to 3 do
  begin
    V := P[I];
    for J := 0 to 2 do
    begin
      S := V[J];
      if S < Mn[J] then Mn[J] := S;
      if S > Mx[J] then Mx[J] := S;
    end;
  end;
end;
end.
