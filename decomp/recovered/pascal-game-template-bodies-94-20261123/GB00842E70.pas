unit GB00842E70;
interface
type
TR12 = record A, B, C: Integer; end;
PR12 = ^TR12;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: TR12;
  F18, F19, F1A, F1B: Byte;
  F1C: Single;
  F20, F21: Byte;
  constructor Create;
end;
var
  dep_008FC308: PR12;
implementation
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  FC := dep_008FC308^;
  F18 := 0;
  F19 := 3;
  F1A := 0;
  F1B := 0;
  F1C := 1;
  F20 := 0;
  F21 := 0;
end;
end.
