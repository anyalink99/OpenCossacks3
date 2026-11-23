unit GB007E6064;
interface
type
TP007E6064 = class(TObject) constructor Create; end;
TV007E6064 = class(TP007E6064) Pad0: array[0..99] of Byte; F68: Integer; F6C: Integer; F70: Byte;  constructor Create; end;
implementation
constructor TP007E6064.Create;
begin end;
constructor TV007E6064.Create;
begin inherited Create; F68 := 0; F6C := 0; F70 := 0; end;
end.
