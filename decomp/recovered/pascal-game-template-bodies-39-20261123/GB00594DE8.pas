unit GB00594DE8;
interface
type TD004A9B84 = class(TObject) constructor dep_004A9B84; end; TD004A9B84C = class of TD004A9B84;
type
TV00594DE8 = class;
TP00594DE8 = class(TObject) constructor Create; end;
TV00594DE8 = class(TP00594DE8)
  Pad0: array[0..111] of Byte;
  F74: TD004A9B84;
  constructor Create;
end;
var dep_004A89AC: TD004A9B84C;
implementation
constructor TD004A9B84.dep_004A9B84;
begin end;
constructor TP00594DE8.Create;
begin end;
constructor TV00594DE8.Create;
begin
  inherited Create;
  F74 := dep_004A89AC.dep_004A9B84;
end;
end.
