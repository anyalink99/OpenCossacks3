unit GB004A61C8;
interface
type
TV16 = record X, Y, Z, W: Single; end;
var dep_008F4BD8: Single;
function dep_004A65BC(V: Single): Single;
procedure dep_004A610C(K: Byte; var R: TV16; X, Y, Z: Single);
procedure dep_004A6FA4(const A, B: TV16; var C: TV16; S: Single);
procedure sub_004A61C8(K: Byte; var R: TV16; X, Y, Z: Single);
implementation
function dep_004A65BC(V: Single): Single; begin Result := 0; end;
procedure dep_004A610C(K: Byte; var R: TV16; X, Y, Z: Single); begin end;
procedure dep_004A6FA4(const A, B: TV16; var C: TV16; S: Single); begin end;
procedure sub_004A61C8(K: Byte; var R: TV16; X, Y, Z: Single);
var L10, L20: TV16; B: Boolean;
begin
  dep_004A65BC(X);
  dep_004A65BC(Y);
  dep_004A65BC(Z);
  case K of
    0, 5: B := Abs(Abs(Y) - 90) <= dep_008F4BD8;
    2, 4: B := Abs(Abs(X) - 90) <= dep_008F4BD8;
    1, 3: B := Abs(Abs(Z) - 90) <= dep_008F4BD8;
  else
    B := False;
  end;
  if B then
  begin
    case K of
      0, 5: dep_004A610C(K, L10, X, Y - 0.001, Z);
      2, 4: dep_004A610C(K, L10, X - 0.001, Y, Z);
      1, 3: dep_004A610C(K, L10, X, Y, Z - 0.001);
    end;
    case K of
      0, 5: dep_004A610C(K, L20, X, Y + 0.001, Z);
      2, 4: dep_004A610C(K, L20, X + 0.001, Y, Z);
      1, 3: dep_004A610C(K, L20, X, Y, Z + 0.001);
    end;
    dep_004A6FA4(L10, L20, R, 0.5);
  end
  else
    dep_004A610C(K, R, X, Y, Z);
end;
end.
