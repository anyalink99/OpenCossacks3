unit GB007D6E70;
interface
type
TV007D6E70 = class;
TV007D6E70 = class(TObject)
  Pad0: array[0..343] of Byte;
  F15C: Integer;
  F160: Integer;
  procedure sub_007D6E70(A: Integer);
end;
procedure dep_0074B78C(P0: Integer; P1: Integer);
implementation
procedure dep_0074B78C(P0: Integer; P1: Integer);
begin end;
procedure TV007D6E70.sub_007D6E70(A: Integer);
var T0: Integer;
begin
  T0 := F15C;
  if (Pointer(T0) <> nil) and (A <> 0) then begin
dep_0074B78C(T0, 0);
F15C := 0;
end;
  F160 := A;
end;
end.
