unit GB005405D8;
interface
type
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  procedure sub_005405D8(A: Integer; var R: Integer);
end;
implementation

procedure TX.sub_005405D8(A: Integer; var R: Integer);
begin
  R := F10;
end;
end.
