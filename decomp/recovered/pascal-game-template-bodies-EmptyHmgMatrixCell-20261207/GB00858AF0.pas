unit GB00858AF0;
interface
uses GC00858AF0;
type
TX = class(TObject)
  F4: Integer;
  F8: THomogeneousMatrix;
  constructor Create;
end;
implementation
constructor TX.Create;
begin
  F4 := 0;
  F8 := EmptyHmgMatrix;
end;
end.
