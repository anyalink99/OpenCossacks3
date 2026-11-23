unit GB007C776C;
interface
type
RPA4 = packed record Pad: array[0..163] of Byte; F: Pointer; end; PRPA4 = ^RPA4;
RSB8 = packed record Pad: array[0..183] of Byte; F: Single; end; PRSB8 = ^RSB8;
procedure sub_007C776C(A: Pointer; V: Single);
implementation
procedure sub_007C776C(A: Pointer; V: Single);
begin PRSB8(PRPA4(A)^.F)^.F := V; end;
end.
