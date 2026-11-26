unit GB00858AF0;
interface
type
TR64 = record A: array[0..15] of Integer; end;
PR64 = ^TR64;
TX = class(TObject)
  F4: Integer;
  F8: TR64;
  constructor Create;
end;
var dep_008FCCEC: PR64;
implementation
constructor TX.Create;
begin
  F4 := 0;
  F8 := dep_008FCCEC^;
end;
end.
