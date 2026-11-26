unit GB006A951C;
interface
type
TBytes = array[0..99999] of Byte;
PBytes = ^TBytes;
TRows = array[0..9999] of PBytes;
PRows = ^TRows;
TP = class(TObject)
  procedure Outer;
end;
implementation
procedure TP.Outer;
var SA: Pointer absolute Self; W, H: Integer; G: PRows;
  function dep_006A946C(X, Y: Integer): Boolean;
  begin
    Result := (W = H) and (G^[X]^[Y] = 0);
  end;
  procedure sub_006A951C(X, Y: Integer; C: Byte);
  var L, Left, Right: Integer;
  begin
    G^[X]^[Y] := C;
    L := X - 1;
    while (L >= 0) and (G^[L]^[Y] = 0) and dep_006A946C(L, Y) do
    begin
      G^[L]^[Y] := C;
      Dec(L);
    end;
    Left := L + 1;
    L := X + 1;
    while (L < W) and (G^[L]^[Y] = 0) and dep_006A946C(L, Y) do
    begin
      G^[L]^[Y] := C;
      Inc(L);
    end;
    Right := L - 1;
    L := Left;
    if L <= Right then
    repeat
      if (Y > 0) and (G^[L]^[Y - 1] = 0) and dep_006A946C(L, Y - 1) then
        sub_006A951C(L, Y - 1, C);
      if (Y < H - 1) and (G^[L]^[Y + 1] = 0) and dep_006A946C(L, Y + 1) then
        sub_006A951C(L, Y + 1, C);
      Inc(L);
    until L > Right;
  end;
begin
  W := 0; H := 0; G := nil;
  sub_006A951C(0, 0, 0);
end;
end.
