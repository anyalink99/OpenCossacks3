unit PilotUnit33;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
function sub_004C084C: Cardinal;
function dep_004AFD0C(Count: Integer): Cardinal; stdcall;
implementation
function dep_004AFD0C(Count: Integer): Cardinal; stdcall; begin Result := 0; end;
function sub_004C084C: Cardinal;

begin
  Result := dep_004AFD0C(1);
end;
end.
