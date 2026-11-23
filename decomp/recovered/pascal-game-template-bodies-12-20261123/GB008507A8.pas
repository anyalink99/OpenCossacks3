unit GB008507A8;
interface
type
TD008707F0 = class(TObject) constructor dep_008707F0(A: TObject); end;
TD008707F0C = class of TD008707F0;
TP008507A8 = class(TObject) constructor Create; end;
TV008507A8 = class(TP008507A8) Pad0: array[0..19] of Byte; F18: Pointer; F1C: TD008707F0; F20: Integer; procedure dep_00850984; constructor Create(A: TObject); end;
var dep_008702A4: TD008707F0C;
implementation
constructor TD008707F0.dep_008707F0(A: TObject);
begin end;
constructor TP008507A8.Create;
begin end;
procedure TV008507A8.dep_00850984;
begin end;
constructor TV008507A8.Create(A: TObject);
begin inherited Create; F18 := A; F1C := dep_008702A4.dep_008707F0(nil); F20 := 0; dep_00850984; end;
end.
