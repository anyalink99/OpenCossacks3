unit GB005F3CDC;
interface
type
TB = class(TObject)
  procedure dep_004AA1CC(A, B, C, D: Single);
end;
TX = class(TObject)
  Pad0: array[0..$1B0-5] of Byte;
  F1B0: TB;
  procedure sub_005F3CDC(A, B, C: Integer);
end;
implementation
procedure TB.dep_004AA1CC(A, B, C, D: Single); begin end;
procedure TX.sub_005F3CDC(A, B, C: Integer);
begin
  F1B0.dep_004AA1CC(A, B, C, 2);
end;
end.
