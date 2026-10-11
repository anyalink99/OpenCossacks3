unit PilotUnit14;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
function sub_007FFEBC(A: Pointer; B: Integer): Boolean;

implementation

function sub_007FFEBC(A: Pointer; B: Integer): Boolean;

begin
  Result := False; if B <> 0 then Result := True;
end;
end.
