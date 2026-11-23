unit GB00753814;
interface
type
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
procedure sub_00753814(A: Pointer);
procedure dep_007101EC(A: Pointer);
implementation
procedure dep_007101EC(A: Pointer);
begin end;
procedure sub_00753814(A: Pointer);
begin dep_007101EC(PRP14(A)^.F); end;
end.
