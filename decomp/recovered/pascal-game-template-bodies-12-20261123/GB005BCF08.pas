unit GB005BCF08;
interface
type
TP005BCF08 = class(TObject) constructor Create; end;
TV005BCF08 = class(TP005BCF08) Pad0: array[0..79] of Byte; F54: AnsiString; F58: AnsiString; F5C: AnsiString; F60: AnsiString;  constructor Create; end;
implementation
constructor TP005BCF08.Create;
begin end;
constructor TV005BCF08.Create;
begin inherited Create; F54 := ''; F58 := ''; F5C := ''; F60 := ''; end;
end.
