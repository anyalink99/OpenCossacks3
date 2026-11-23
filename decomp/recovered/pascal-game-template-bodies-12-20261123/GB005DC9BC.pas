unit GB005DC9BC;
interface
type
TP005DC9BC = class(TObject) constructor Create; end;
TV005DC9BC = class(TP005DC9BC) Pad0: array[0..7] of Byte; FC: AnsiString; F10: AnsiString;  constructor Create; end;
implementation
constructor TP005DC9BC.Create;
begin end;
constructor TV005DC9BC.Create;
begin inherited Create; FC := ''; F10 := ''; end;
end.
