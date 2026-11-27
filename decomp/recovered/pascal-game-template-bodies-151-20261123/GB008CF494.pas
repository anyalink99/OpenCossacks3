unit GB008CF494;
interface
type
TV = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  procedure dep_008638E0(A: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$350-5] of Byte;
  F350: TV;
  procedure sub_008CF494(A: Integer);
end;
implementation
procedure TV.dep_008638E0(A: Integer); begin end;
procedure TX.sub_008CF494(A: Integer);
begin
  F350.F10 := Self;
  F350.dep_008638E0(A);
end;
end.
