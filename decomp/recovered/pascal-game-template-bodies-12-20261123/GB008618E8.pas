unit GB008618E8;
interface
type
TP008618E8 = class(TObject) constructor Create; end;
TV008618E8 = class(TP008618E8) Pad0: array[0..47] of Byte; F34: AnsiString; F38: AnsiString;  constructor Create; end;
implementation
constructor TP008618E8.Create;
begin end;
constructor TV008618E8.Create;
begin inherited Create; F34 := ''; F38 := ''; end;
end.
