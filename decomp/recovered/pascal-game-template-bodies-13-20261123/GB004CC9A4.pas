unit GB004CC9A4;
interface
type
TP004CC9A4 = class(TObject) constructor Create; end;
TV004CC9A4 = class(TP004CC9A4) Pad0: array[0..7] of Byte; FC: Byte;  constructor Create; end;
implementation
constructor TP004CC9A4.Create;
begin end;
constructor TV004CC9A4.Create;
begin inherited Create; FC := 0; end;
end.
