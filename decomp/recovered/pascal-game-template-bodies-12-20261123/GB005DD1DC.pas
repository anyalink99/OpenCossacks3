unit GB005DD1DC;
interface
type
TP005DD1DC = class(TObject) constructor Create; end;
TV005DD1DC = class(TP005DD1DC) Pad0: array[0..7] of Byte; FC: Single; F10: Single; F14: Integer;  constructor Create; end;
implementation
constructor TP005DD1DC.Create;
begin end;
constructor TV005DD1DC.Create;
begin inherited Create; FC := 0; F10 := 0; F14 := 0; end;
end.
