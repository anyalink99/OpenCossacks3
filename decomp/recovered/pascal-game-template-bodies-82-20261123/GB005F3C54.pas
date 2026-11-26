unit GB005F3C54;
interface
type
TQ = class(TObject)
  procedure dep_004AA1CC(X, Y, Z, W: Single);
end;
TX = class(TObject)
  Pad: array[0..$1B0-5] of Byte;
  F1B0: TQ;
  procedure sub_005F3C54(A, B, C: Integer);
end;
implementation
procedure TQ.dep_004AA1CC(X, Y, Z, W: Single); begin end;
procedure TX.sub_005F3C54(A, B, C: Integer);
begin
  F1B0.dep_004AA1CC(A, B, C, 3);
end;
end.
