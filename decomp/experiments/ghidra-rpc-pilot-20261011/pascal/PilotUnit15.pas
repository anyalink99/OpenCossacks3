unit PilotUnit15;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
function sub_008DCD48(A: Word): AnsiChar;

implementation

function sub_008DCD48(A: Word): AnsiChar;

begin
  if A > 255 then Result := '*' else Result := AnsiChar(A);
end;
end.
