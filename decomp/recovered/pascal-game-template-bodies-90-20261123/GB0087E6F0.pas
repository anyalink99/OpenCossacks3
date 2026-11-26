unit GB0087E6F0;
interface
type
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: Pointer;
  Pad1: array[0..3] of Byte;
  F3C: Integer;
  procedure M;
end;
procedure dep_00402ECC(var P: Pointer; N: Integer);
implementation
procedure dep_00402ECC(var P: Pointer; N: Integer); begin end;
procedure TX.M;
begin
  dep_00402ECC(F34, F3C * 20);
end;
end.
