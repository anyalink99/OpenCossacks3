unit GB004AA304;
interface
type
TP004AA304 = class(TObject) constructor Create; end;
TV004AA304 = class(TP004AA304) Pad0: array[0..11] of Byte; F10: Integer; Pad1: array[0..11] of Byte; F20: Integer;  constructor Create; end;
implementation
constructor TP004AA304.Create;
begin end;
constructor TV004AA304.Create;
begin F20 := 64; inherited Create; F10 := 16; end;
end.
