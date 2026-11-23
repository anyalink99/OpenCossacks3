unit GB0057E52C;
interface
type
TD008707F0 = class(TObject) constructor dep_008707F0(A: TObject); end;
TD008707F0C = class of TD008707F0;
TP0057E52C = class(TObject) constructor Create(C: TClass); end;
TV0057E52C = class(TP0057E52C) Pad0: array[0..19] of Byte; F18: AnsiString; F1C: TD008707F0;  constructor Create; end;
var dep_008702A4: TD008707F0C;
var dep_0057D6DC: TClass;
implementation
constructor TD008707F0.dep_008707F0(A: TObject);
begin end;
constructor TP0057E52C.Create(C: TClass);
begin end;
constructor TV0057E52C.Create;
begin F18 := ''; F1C := dep_008702A4.dep_008707F0(nil); inherited Create(dep_0057D6DC); end;
end.
