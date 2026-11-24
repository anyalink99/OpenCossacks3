unit GB008446EC;
interface
type TD004E9988 = class(TObject) constructor dep_004E9988(P0: Integer); end; TD004E9988C = class of TD004E9988;
type TD004EED98 = class(TObject) constructor dep_004EED98(P0: Integer); end; TD004EED98C = class of TD004EED98;
type
TV008446EC = class;
TP008446EC = class(TObject) constructor Create; end;
TV008446EC = class(TP008446EC)
  Pad0: array[0..27] of Byte;
  F20: TD004E9988;
  Pad1: array[0..7] of Byte;
  F2C: TD004EED98;
  constructor Create;
end;
var dep_004E6CA4: TD004E9988C;
var dep_004E8A78: TD004EED98C;
implementation
constructor TD004EED98.dep_004EED98(P0: Integer);
begin end;
constructor TD004E9988.dep_004E9988(P0: Integer);
begin end;
constructor TP008446EC.Create;
begin end;
constructor TV008446EC.Create;
begin
  inherited Create;
  F20 := dep_004E6CA4.dep_004E9988(0);
  F2C := dep_004E8A78.dep_004EED98(0);
end;
end.
