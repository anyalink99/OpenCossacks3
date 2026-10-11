unit PilotUnit22;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
procedure sub_005B3E08(A: Pointer; B: Cardinal);

implementation

procedure sub_005B3E08(A: Pointer; B: Cardinal);

begin
  A := PP(A)^[2]; if A <> nil then PField6(A)^.Value := B;
end;
end.
