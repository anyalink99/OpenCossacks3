unit GB00836070;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP00836070 = class(TObject) constructor Create; end;
TV00836070 = class(TP00836070) Pad0: array[0..3] of Byte; F8: Byte; Pad1: array[0..2] of Byte; FC: TD0089DD0C;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP00836070.Create;
begin end;
constructor TV00836070.Create;
begin inherited Create; FC := dep_0089D1DC.dep_0089DD0C; F8 := 0; end;
end.
