unit GB0080BDD8;
interface
type
TD008707F0 = class(TObject) constructor dep_008707F0(A: TObject); end;
TD008707F0C = class of TD008707F0;
TP0080BDD8 = class(TObject) constructor Create(C: TClass); end;
TV0080BDD8 = class(TP0080BDD8) Pad0: array[0..19] of Byte; F18: AnsiString; F1C: TD008707F0;  constructor Create; end;
var dep_008702A4: TD008707F0C;
var dep_00809B74: TClass;
implementation
constructor TD008707F0.dep_008707F0(A: TObject);
begin end;
constructor TP0080BDD8.Create(C: TClass);
begin end;
constructor TV0080BDD8.Create;
begin F18 := ''; F1C := dep_008702A4.dep_008707F0(nil); inherited Create(dep_00809B74); end;
end.
