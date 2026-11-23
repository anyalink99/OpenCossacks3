unit GB0057E3A8;
interface
type
TD0057DEE0 = class(TObject) constructor dep_0057DEE0(A: TObject); end;
TD0057DEE0C = class of TD0057DEE0;
TP0057E3A8 = class(TObject) constructor Create(A: TObject); end;
TV0057E3A8 = class(TP0057E3A8) Pad0: array[0..7] of Byte; FC: TD0057DEE0; F10: AnsiString;  constructor Create(A: TObject); end;
var dep_0057D4EC: TD0057DEE0C;
implementation
constructor TD0057DEE0.dep_0057DEE0(A: TObject);
begin end;
constructor TP0057E3A8.Create(A: TObject);
begin end;
constructor TV0057E3A8.Create(A: TObject);
begin FC := dep_0057D4EC.dep_0057DEE0(nil); F10 := 'DefName'; inherited Create(A); end;
end.
