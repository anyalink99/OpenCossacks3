unit GB005F3C98;
interface
type
TQ = class(TObject)
  procedure dep_004AA1CC(A, B, C, D: Single);
end;
TX = class(TObject)
  Pad0: array[0..$1B0-5] of Byte;
  F1B0: TQ;
  procedure sub_005F3C98(X, Y: Integer; Z: Integer);
end;
implementation
procedure TQ.dep_004AA1CC(A, B, C, D: Single); begin end;
procedure TX.sub_005F3C98(X, Y: Integer; Z: Integer);
begin
  F1B0.dep_004AA1CC(X, Y, Z, 0);
end;
end.
