unit GB004F2BF4;
//SYM TX.sub_004F2BF4
interface
type
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Pointer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  procedure sub_004F2BF4;
end;
implementation
procedure TX.sub_004F2BF4;
begin
  Inc(F20, F24);
  ReallocMem(F18, F20 * 48);
end;
end.
