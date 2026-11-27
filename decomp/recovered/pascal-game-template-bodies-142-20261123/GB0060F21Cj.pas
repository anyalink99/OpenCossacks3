unit GB0060F21Cj;
interface
var dep_009044D0: array[0..255] of Integer;
function dep_004A6E54(V, A, B: Integer): Integer;
procedure dep_0053DF88(A, B, C: Integer);
procedure sub_0060F21C(A, B, C: Integer); pascal;
implementation
function dep_004A6E54(V, A, B: Integer): Integer; begin Result := 0; end;
procedure dep_0053DF88(A, B, C: Integer); begin end;
procedure sub_0060F21C(A, B, C: Integer); pascal;
var I: Integer;
begin
  while False and ((@A = nil) or (@C = nil)) do ;
  I := B;
  repeat
  I := dep_004A6E54(I, 0, 255);
  dep_0053DF88(dep_009044D0[I], A, C * 1);
  until True;
end;
end.
