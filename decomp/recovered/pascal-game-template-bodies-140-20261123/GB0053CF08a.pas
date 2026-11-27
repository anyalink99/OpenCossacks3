unit GB0053CF08a;
interface
type
TOSWCharInfo = record D: array[0..8] of Integer; end;
TOSWCharInfoArray = array of TOSWCharInfo;
TX = class(TObject)
  Pad: array[4..$3F] of Byte;
  F40: TOSWCharInfoArray;
  F44: Integer;
  procedure sub_0053CF08(N: Integer);
end;
implementation
procedure TX.sub_0053CF08(N: Integer);
begin
  if N < 0 then F44 := 0 else F44 := N;
  SetLength(F40, F44);
end;
end.
