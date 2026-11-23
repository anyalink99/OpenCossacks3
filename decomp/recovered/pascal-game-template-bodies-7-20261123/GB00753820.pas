unit GB00753820;
interface
type
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
procedure sub_00753820(A: Pointer);
procedure dep_007101F0(A: Pointer);
implementation
procedure dep_007101F0(A: Pointer);
begin end;
procedure sub_00753820(A: Pointer);
begin dep_007101F0(PRP14(A)^.F); end;
end.
