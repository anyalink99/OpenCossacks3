unit PilotUnit31;
interface
type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
TR = record Pad: array[0..143] of Byte; Values: TInts; end;
procedure sub_0088F8DC(var A: TR);

implementation

procedure sub_0088F8DC(var A: TR);
var I: Integer;
begin
  I := 0; repeat A.Values[I] := -1; Inc(I); until I = 8;
end;
end.
