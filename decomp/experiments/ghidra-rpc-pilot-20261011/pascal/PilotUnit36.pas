unit PilotUnit36;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
procedure sub_005AD258(A: Pointer);
procedure dep_005AD05C(A: Pointer; B: Boolean);
implementation
procedure dep_005AD05C(A: Pointer; B: Boolean);
begin  end;

procedure sub_005AD258(A: Pointer);

begin
  dep_005AD05C(A, True);
end;
end.
