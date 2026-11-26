unit GB005400D4;
interface
type
TX = class(TObject)
  Pad: array[0..$BC-5] of Byte;
  FBC: Byte;
  FC0: Integer;
  FC4: Integer;
  procedure sub_005400D4(var Lo, Hi: Integer);
end;
implementation
procedure TX.sub_005400D4(var Lo, Hi: Integer);
begin
  case FBC of
    0: begin Lo := $20; Hi := $7F; end;
    1: begin Lo := $30; Hi := $39; end;
    3: begin Lo := FC0; Hi := FC4; end;
  else
    Lo := 0; Hi := $FF;
  end;
end;
end.
