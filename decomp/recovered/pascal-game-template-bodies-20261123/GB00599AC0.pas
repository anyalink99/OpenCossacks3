unit GB00599AC0;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_00599AC0(A: Pointer);
procedure dep_00424DAC(A: Pointer);
implementation
procedure dep_00424DAC(A: Pointer);
begin end;
procedure sub_00599AC0(A: Pointer);
begin dep_00424DAC(PRP30(A)^.F); end;
end.
