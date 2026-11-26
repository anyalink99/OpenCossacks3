unit GB00515C80;
interface
type
TS = set of 0..7;
TY = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  Pad1: array[0..$30-$20-1] of Byte;
  F30: TS;
end;
TX = class(TObject)
  procedure M(P: TY; V: Integer);
end;
implementation
procedure TX.M(P: TY; V: Integer);
begin
  P.F1C := V;
  P.F30 := P.F30 + [2];
end;
end.
