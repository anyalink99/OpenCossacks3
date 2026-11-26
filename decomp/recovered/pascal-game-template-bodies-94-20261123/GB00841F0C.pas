unit GB00841F0C;
interface
type
TR = record A, B, C: Integer; end;
PR = ^TR;
TP = class(TObject)
  constructor Create(X: Integer);
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: TR;
  constructor Create(X: Integer);
end;
var dep_008FBA84: PR;
implementation
constructor TP.Create(X: Integer); begin end;
constructor TX.Create(X: Integer);
begin
  FC := dep_008FBA84^;
  inherited Create(X);
end;
end.
