unit GB00845A24;
interface
type TD0084929C = class(TObject) constructor dep_0084929C; end; TD0084929CC = class of TD0084929C;
type
TV00845A24 = class;
TP00845A24 = class(TObject) constructor Create(P0: Integer); end;
TV00845A24 = class(TP00845A24)
  Pad0: array[0..7] of Byte;
  FC: TD0084929C;
  constructor Create(A: Integer);
end;
var dep_00848A44: TD0084929CC;
implementation
constructor TD0084929C.dep_0084929C;
begin end;
constructor TP00845A24.Create(P0: Integer);
begin end;
constructor TV00845A24.Create(A: Integer);
begin
  FC := dep_00848A44.dep_0084929C;
  inherited Create(A);
end;
end.
