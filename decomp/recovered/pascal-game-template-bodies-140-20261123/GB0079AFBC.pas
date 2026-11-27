unit GB0079AFBC;
interface
type
TX = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: array of Integer;
  procedure sub_0079AFBC(N: Integer);
end;
implementation
procedure TX.sub_0079AFBC(N: Integer);
begin
  if N > 32 then N := 32
  else if N < 1 then N := 1;
  SetLength(FC, N);
end;
end.
