unit GB00571A30;
interface
type
TP00571A30 = class(TObject) constructor Create; end;
TV00571A30 = class(TP00571A30) Pad0: array[0..3] of Byte; F8: Pointer; constructor Create; end;
implementation
constructor TP00571A30.Create; begin end;
constructor TV00571A30.Create;
begin inherited Create; F8 := nil; end;
end.
