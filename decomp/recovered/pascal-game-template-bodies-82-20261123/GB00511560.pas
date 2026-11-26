unit GB00511560;
interface
type
TX = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0, FB4, FB8, FBC, FC0, FC4, FC8, FCC: Single;
  Pad1: array[0..$D8-$D0-1] of Byte;
  FD8: Boolean;
  procedure sub_00511560(A, B, C, D: Single);
end;
implementation
procedure TX.sub_00511560(A, B, C, D: Single);
begin
  FB0 := A;
  FB4 := B;
  FB8 := C;
  FBC := B;
  FC8 := C;
  FCC := D;
  FC0 := A;
  FC4 := D;
  FD8 := False;
end;
end.
