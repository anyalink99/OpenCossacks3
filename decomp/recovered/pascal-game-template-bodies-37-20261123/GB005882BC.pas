unit GB005882BC;
interface
type
TV005882BC = class;
TV005882BC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  procedure sub_005882BC(A: Integer);
end;
implementation
procedure TV005882BC.sub_005882BC(A: Integer);
begin
  F34 := A;
end;
end.
