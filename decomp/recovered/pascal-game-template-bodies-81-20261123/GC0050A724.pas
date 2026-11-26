unit GC0050A724;
interface
type
TEv = procedure(Sender: TObject) of object;
TApp = class(TObject) public
  FPad: array[0..$FB] of Byte; F100: TEv;
end;
var dep_00900034: TApp;
implementation
end.
