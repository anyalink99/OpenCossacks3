unit GB0074B74C;
interface
type
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: array[0..2] of Integer;
  F20: array[0..2] of Integer;
  procedure M(P: Integer);
end;
procedure dep_00510528(var A, B; P: Integer);
implementation
procedure dep_00510528(var A, B; P: Integer); begin end;
procedure TX.M(P: Integer);
begin
  repeat dep_00510528(F14, F20, Integer(P) * 1); until True;
end;
end.
