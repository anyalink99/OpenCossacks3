unit GB00877DB0;
interface
type TD004AA724 = class(TObject) constructor dep_004AA724; end; TD004AA724C = class of TD004AA724;
type
TV00877DB0 = class;
TP00877DB0 = class(TObject) constructor Create; end;
TV00877DB0 = class(TP00877DB0)
  Pad0: array[0..251] of Byte;
  F100: Integer;
  F104: Byte;
  Pad1: array[0..2] of Byte;
  F108: Integer;
  F10C: Integer;
  F110: TD004AA724;
  constructor Create;
end;
var dep_004A8E2C: TD004AA724C;
implementation
constructor TD004AA724.dep_004AA724;
begin end;
constructor TP00877DB0.Create;
begin end;
constructor TV00877DB0.Create;
begin
  inherited Create;
  F100 := 10;
  F104 := 0;
  F110 := dep_004A8E2C.dep_004AA724;
  F108 := 0;
  F10C := 1112014848;
end;
end.
