unit GB007744C0;
interface
type
RP224 = packed record Pad: array[0..547] of Byte; F: Pointer; end; PRP224 = ^RP224;
procedure sub_007744C0(A: Pointer);
procedure dep_004AA680(A: Pointer);
implementation
procedure dep_004AA680(A: Pointer);
begin end;
procedure sub_007744C0(A: Pointer);
begin dep_004AA680(PRP224(A)^.F); end;
end.
