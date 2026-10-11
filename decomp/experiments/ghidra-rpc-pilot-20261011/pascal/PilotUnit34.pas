unit PilotUnit34;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
procedure sub_00516594(A, B: Cardinal);
procedure dep_00515C80(A, B, C: Cardinal);
implementation
procedure dep_00515C80(A, B, C: Cardinal);
begin  end;

procedure sub_00516594(A, B: Cardinal);

begin
  dep_00515C80(A, B, 0);
end;
end.
