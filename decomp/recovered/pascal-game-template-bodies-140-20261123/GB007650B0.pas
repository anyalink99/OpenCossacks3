unit GB007650B0;
// sym: TX.sub_007650B0
interface
type
TX = class(TObject)
  Pad: array[4..$9F] of Byte;
  FA0, FA4: Integer;
  FA8: array of array of Boolean;
  procedure dep_00764D9C;
  procedure sub_007650B0(B, C: Integer);
end;
implementation
procedure TX.dep_00764D9C; begin end;
procedure TX.sub_007650B0(B, C: Integer);
begin
  FA0 := C;
  FA4 := B;
  SetLength(FA8, FA4, FA0);
  dep_00764D9C;
end;
end.
