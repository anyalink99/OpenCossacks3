unit GB00541DF8;
interface
type
TP00541DF8 = class(TObject) constructor Create; end;
TV00541DF8 = class(TP00541DF8) Pad0: array[0..31] of Byte; F24: Single;  constructor Create; end;
implementation
constructor TP00541DF8.Create;
begin end;
constructor TV00541DF8.Create;
begin inherited Create; F24 := 0.10000000149011612; end;
end.
