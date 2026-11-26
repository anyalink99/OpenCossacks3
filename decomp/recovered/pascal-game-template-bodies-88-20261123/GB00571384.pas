unit GB00571384;
//sym TX.sub_00571384
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TALfv = procedure(Param: Integer; Values: Pointer); cdecl;
PALfv = ^Pointer;
TX = class(TObject)
  procedure dep_00515E98(var P, V, A, U: TVec4);
  procedure dep_005165A8;
  procedure sub_00571384;
end;
procedure dep_00571114(const V: TVec4; var R: TVec4);
var dep_008FBDB0: PALfv;
implementation
procedure TX.dep_00515E98(var P, V, A, U: TVec4); begin end;
procedure TX.dep_005165A8; begin end;
procedure dep_00571114(const V: TVec4; var R: TVec4); begin end;
procedure TX.sub_00571384;
var
  P, A, U, V: TVec4;
  O: array[0..5] of Single;
begin
  dep_00515E98(P, V, A, U);
  dep_00571114(P, P);
  dep_00571114(V, V);
  dep_00571114(A, A);
  dep_00571114(U, U);
  TALfv(Pointer(Integer(dep_008FBDB0^) + 0))($1004, PSingle(@P));
  TALfv(Pointer(Integer(dep_008FBDB0^) + 0))($1006, @V);
  O[0] := A.X;
  O[1] := A.Y;
  O[2] := A.Z;
  O[3] := U.X;
  O[4] := U.Y;
  O[5] := U.Z;
  TALfv(Pointer(Integer(dep_008FBDB0^) + 0))($100F, @O);
  dep_005165A8;
end;
end.
