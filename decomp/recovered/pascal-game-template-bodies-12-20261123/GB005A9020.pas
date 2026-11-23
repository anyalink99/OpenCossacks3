unit GB005A9020;
interface
type
TP005A9020 = class(TObject) constructor Create; end;
TV005A9020 = class(TP005A9020) Pad0: array[0..171] of Byte; FB0: Integer; Pad1: array[0..435] of Byte; F268: Integer; F26C: Integer; F270: Integer; F274: Integer; F278: Byte;  constructor Create; end;
implementation
constructor TP005A9020.Create;
begin end;
constructor TV005A9020.Create;
begin inherited Create; F268 := 0; F26C := 0; F270 := 0; FB0 := 0; F274 := 0; F278 := 0; end;
end.
