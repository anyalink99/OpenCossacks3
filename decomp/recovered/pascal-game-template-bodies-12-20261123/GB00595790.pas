unit GB00595790;
interface
type
TD004A9B84 = class(TObject) constructor dep_004A9B84; end;
TD004A9B84C = class of TD004A9B84;
TD00595648 = class(TObject) constructor dep_00595648; end;
TD00595648C = class of TD00595648;
TP00595790 = class(TObject) constructor Create(A: TObject); end;
TV00595790 = class(TP00595790) Pad0: array[0..179] of Byte; FB8: TD00595648; Pad1: array[0..3] of Byte; FC0: TD004A9B84;  constructor Create(A: TObject); end;
var dep_004A89AC: TD004A9B84C;
var dep_005948B0: TD00595648C;
implementation
constructor TD004A9B84.dep_004A9B84;
begin end;
constructor TD00595648.dep_00595648;
begin end;
constructor TP00595790.Create(A: TObject);
begin end;
constructor TV00595790.Create(A: TObject);
begin FC0 := dep_004A89AC.dep_004A9B84; FB8 := dep_005948B0.dep_00595648; inherited Create(A); end;
end.
