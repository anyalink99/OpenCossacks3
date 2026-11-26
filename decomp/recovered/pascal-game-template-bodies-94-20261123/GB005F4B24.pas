unit GB005F4B24;
//va=5F4B24
//size=53
//sym=TX.sub_005F4B24
//keep=@TX.sub_005F4B24
interface
type
TX = class(TObject)
  Pad0: array[0..$294-5] of Byte;
  F294: Integer;
  function dep_005F4BB8(C: Pointer): Integer;
  procedure dep_00869F6C(A: Byte; B: Pointer; C: Pointer);
  procedure sub_005F4B24(A: Byte; B: Pointer; C: Pointer);
end;
implementation
function TX.dep_005F4BB8(C: Pointer): Integer; begin Result := 0; end;
procedure TX.dep_00869F6C(A: Byte; B: Pointer; C: Pointer); begin end;
procedure TX.sub_005F4B24(A: Byte; B: Pointer; C: Pointer);
begin
  Self := Self; Self := Self; Self := Self; C := C; B := B;
  F294 := dep_005F4BB8(C);
  dep_00869F6C(A, B, C);
end;
end.
