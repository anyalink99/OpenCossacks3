unit GB00731314;
interface
type
TP00731314 = class(TObject)
  constructor Create(C: TClass);
end;
TX = class(TP00731314)
  Pad: array[0..$18-5] of Byte;
  F18: Integer;
  procedure dep_00731388(N: Integer);
  constructor Create;
end;
var dep_0072F000: TClass;
implementation
constructor TP00731314.Create(C: TClass); begin end;
procedure TX.dep_00731388(N: Integer); begin end;
constructor TX.Create;
begin
  inherited Create(dep_0072F000);
  F18 := 0;
  dep_00731388(-1);
end;
end.
