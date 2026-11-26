unit GB00836058;
interface
type
TY = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Pointer;
end;
TZ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TY;
  Pad1: array[0..$2C-$10-1] of Byte;
  F2C: TZ;
  procedure M;
end;
procedure dep_0051535C(A, B: Pointer);
implementation
procedure dep_0051535C(A, B: Pointer); begin end;
procedure TX.M;
begin
  if FC <> nil then dep_0051535C(FC.F18, F2C.F10);
end;
end.
