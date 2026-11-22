unit GB007C76DC;
interface
type
RCA8 = packed record Pad: array[0..167] of Byte; F: Cardinal; end; PRCA8 = ^RCA8;
RPA4 = packed record Pad: array[0..163] of Byte; F: Pointer; end; PRPA4 = ^RPA4;
procedure sub_007C76DC(A: Pointer; V: Cardinal);
implementation
procedure sub_007C76DC(A: Pointer; V: Cardinal);
begin PRCA8(PRPA4(A)^.F)^.F := V; end;
end.
