unit GB0082B75C;
interface
type
TV3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: array[0..1] of TV3;
  Pad1: array[0..$98-$80-1] of Byte;
  F98: array[0..1] of TV3;
  function sub_0082B75C: Single;
end;
function dep_004A6B7C(A, B: Single): Single;
function dep_004A6BEC(A, B: Single): Single;
var dep_008FA714: Single;
implementation
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;
function dep_004A6BEC(A, B: Single): Single; begin Result := 0; end;
function TX.sub_0082B75C: Single;
var Mn, Mx, V: Single; I: Integer;
begin
  Mn := 3.4e38;
  Mx := -3.4e38;
  for I := 0 to 1 do
  begin
    Mn := dep_004A6B7C(Mn, F68[I].X);
    Mn := dep_004A6B7C(Mn, F98[I].X);
    Mx := dep_004A6BEC(Mx, F68[I].X);
    Mx := dep_004A6BEC(Mx, F98[I].X);
  end;
  for I := 0 to 0 do
  begin
    V := F68[I].X;
    if (Abs(V - Mn) > dep_008FA714) and (Abs(V - Mx) > dep_008FA714) then Break;
    V := F98[I].X;
    if (Abs(V - Mn) > dep_008FA714) and (Abs(V - Mx) > dep_008FA714) then Break;
  end;
  Result := V;
end;
end.
