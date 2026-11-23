unit GB00736A88;
interface
type
TD0043C67C = class(TObject) constructor dep_0043C67C; end;
TD0043C67CC = class of TD0043C67C;
TP00736A88 = class(TObject) constructor Create(A: TObject); end;
TV00736A88 = class(TP00736A88) Pad0: array[0..231] of Byte; FEC: TD0043C67C;  constructor Create(A: TObject); end;
var dep_0043C4E4: TD0043C67CC;
implementation
constructor TD0043C67C.dep_0043C67C;
begin end;
constructor TP00736A88.Create(A: TObject);
begin end;
constructor TV00736A88.Create(A: TObject);
begin FEC := dep_0043C4E4.dep_0043C67C; inherited Create(A); end;
end.
