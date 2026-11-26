unit GB0088FD14;
//SYM TX.sub_0088FD14
interface
type
TX = class(TObject)
  Pad0: array[0..$16C-5] of Byte;
  F16C: Byte;
  procedure sub_0088FD14(B: Byte);
end;
var dep_008FB14C: array[Byte] of Integer;
procedure dep_004AFBF4(A: Integer); stdcall;
implementation
procedure dep_004AFBF4(A: Integer); stdcall; begin end;
procedure TX.sub_0088FD14(B: Byte);
begin
  if B <> F16C then begin
    F16C := B;
    dep_004AFBF4(dep_008FB14C[B]);
  end;
end;
end.
