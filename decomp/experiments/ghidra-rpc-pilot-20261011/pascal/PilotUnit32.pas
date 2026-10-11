unit PilotUnit32;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
TVector = array[0..2] of Single;
procedure sub_007452B8(A: Pointer; var B: TVector);

implementation

procedure sub_007452B8(A: Pointer; var B: TVector);
var I: Integer;
begin
  for I := 0 to 2 do B[I] := 20000.0;
end;
end.
