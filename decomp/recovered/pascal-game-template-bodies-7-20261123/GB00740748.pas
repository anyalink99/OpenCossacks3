unit GB00740748;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_00740748(A: Pointer);
procedure dep_007101F0(A: Pointer);
implementation
procedure dep_007101F0(A: Pointer);
begin end;
procedure sub_00740748(A: Pointer);
begin dep_007101F0(PRP4(A)^.F); end;
end.
