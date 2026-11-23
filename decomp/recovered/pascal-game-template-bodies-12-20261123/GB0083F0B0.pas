unit GB0083F0B0;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP0083F0B0 = class(TObject) constructor Create; end;
TV0083F0B0 = class(TP0083F0B0) Pad0: array[0..7] of Byte; FC: TD0089DD0C;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0083F0B0.Create;
begin end;
constructor TV0083F0B0.Create;
begin inherited Create; FC := dep_0089D1DC.dep_0089DD0C; end;
end.
