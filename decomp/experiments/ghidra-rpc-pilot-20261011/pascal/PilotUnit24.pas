unit PilotUnit24;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
procedure sub_007D75C8(var A: TPtrs; B: Cardinal; C: Pointer);

implementation

procedure sub_007D75C8(var A: TPtrs; B: Cardinal; C: Pointer);

begin
  C := A[22]; if C <> nil then PU(C)^[22] := B;
end;
end.
