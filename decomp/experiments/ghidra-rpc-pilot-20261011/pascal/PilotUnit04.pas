unit PilotUnit04;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
TR = record Pad: array[0..47] of Byte; Values: TUInts; end; PR = ^TR;
function sub_004EB578(A: Pointer; B: Cardinal): Cardinal;

implementation

function sub_004EB578(A: Pointer; B: Cardinal): Cardinal;

begin
  Result := PR(A)^.Values[B and $7F];
end;
end.
