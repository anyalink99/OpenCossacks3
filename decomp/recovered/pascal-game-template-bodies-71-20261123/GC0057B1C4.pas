unit GC0057B1C4;
interface
type
TMode = packed record W0, W2: Word; B4, B5: Byte; Pad: array[0..3] of Byte; end;
TModes = array[0..1023] of TMode;
PModes = ^TModes;
TWs = class(TObject)
  function dep_0047A1D0: Integer;
  function dep_0047A1C4: Integer;
end;
var dep_00900038: TWs; dep_00903874: PModes;
implementation
function TWs.dep_0047A1D0: Integer; begin Result := 0; end;
function TWs.dep_0047A1C4: Integer; begin Result := 0; end;
end.
