unit GB00843C00;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP00843C00 = class(TObject) constructor Create(A: TObject); end;
TV00843C00 = class(TP00843C00) Pad0: array[0..7] of Byte; FC: TD0089DD0C;  constructor Create(A: TObject); end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP00843C00.Create(A: TObject);
begin end;
constructor TV00843C00.Create(A: TObject);
begin FC := dep_0089D1DC.dep_0089DD0C; inherited Create(A); end;
end.
