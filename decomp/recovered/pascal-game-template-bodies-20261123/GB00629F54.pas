unit GB00629F54;
interface
type
TP00629F54 = class(TObject) constructor Create; end;
TV00629F54 = class(TP00629F54) Pad0: array[0..7] of Byte; FC: Pointer; constructor Create; end;
implementation
constructor TP00629F54.Create; begin end;
constructor TV00629F54.Create;
begin inherited Create; FC := nil; end;
end.
