unit GB0072A0D8;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP0072A0D8 = class(TObject) constructor Create; end;
TV0072A0D8 = class(TP0072A0D8) Pad0: array[0..7] of Byte; FC: AnsiString; F10: TD0089DD0C;  constructor Create; end;
var dep_007289C0: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0072A0D8.Create;
begin end;
constructor TV0072A0D8.Create;
begin inherited Create; FC := ''; F10 := dep_007289C0.dep_0089DD0C; end;
end.
