unit PilotUnit35;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
procedure sub_0057A978(A, B: Integer);
procedure dep_00408D74(A, B: Integer); stdcall;
implementation
procedure dep_00408D74(A, B: Integer); stdcall;
begin  end;

procedure sub_0057A978(A, B: Integer);

begin
  dep_00408D74(A, B);
end;
end.
