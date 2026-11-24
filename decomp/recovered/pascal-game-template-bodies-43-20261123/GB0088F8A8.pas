unit GB0088F8A8;
interface
type
TV0088F8A8 = class;
TV0088F8A8 = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: array[0..0] of Integer;
  procedure sub_0088F8A8(A: Integer; B: Integer; S0: Integer);
end;
var dep_008FB0D8: Integer;
procedure dep_004AFB0C(P0: Integer; P1: Integer); stdcall;
implementation
procedure dep_004AFB0C(P0: Integer; P1: Integer); stdcall;
begin end;
procedure TV0088F8A8.sub_0088F8A8(A: Integer; B: Integer; S0: Integer);
begin
  if S0 = F90[A] then Exit;
  dep_004AFB0C(B, S0);
  F90[A] := S0;
  dep_008FB0D8 := (dep_008FB0D8 + 1);
end;
end.
