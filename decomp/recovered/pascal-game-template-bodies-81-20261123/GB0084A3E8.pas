unit GB0084A3E8;
interface
type
TD0085BE1C = class(TObject)
  F4: Integer;
  F8: TObject;
  constructor dep_0085BE1C;
end;
TD0085BE1CC = class of TD0085BE1C;
TX = class(TObject)
  F4: Single;
  F8: Single;
  FC: TD0085BE1C;
  Pad0: array[0..$20-$10-1] of Byte;
  F20: Single;
  Pad1: array[0..5] of Byte;
  F2A: Boolean;
  procedure dep_0084A4F8;
  constructor Create;
end;
var dep_0085BBAC: TD0085BE1CC;
implementation
constructor TD0085BE1C.dep_0085BE1C; begin end;
procedure TX.dep_0084A4F8; begin end;
constructor TX.Create;
begin
  F4 := 0;
  F8 := 0;
  FC := dep_0085BBAC.dep_0085BE1C;
  FC.F8 := Self;
  F20 := 1.0;
  F2A := False;
  dep_0084A4F8;
end;
end.
