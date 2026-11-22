unit GB0057C600;
interface
type
RCE4 = packed record Pad: array[0..227] of Byte; F: Cardinal; end; PRCE4 = ^RCE4;
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_0057C600(A: Pointer; V: Cardinal);
implementation
procedure sub_0057C600(A: Pointer; V: Cardinal);
begin PRCE4(PRP30(A)^.F)^.F := V; end;
end.
