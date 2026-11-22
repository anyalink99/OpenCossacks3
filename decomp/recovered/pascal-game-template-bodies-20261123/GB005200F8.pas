unit GB005200F8;
interface
type
RP24 = packed record Pad: array[0..35] of Byte; F: Pointer; end; PRP24 = ^RP24;
procedure sub_005200F8(A: Pointer);
procedure dep_0089DF38(A: Pointer);
implementation
procedure dep_0089DF38(A: Pointer);
begin end;
procedure sub_005200F8(A: Pointer);
begin dep_0089DF38(PRP24(A)^.F); end;
end.
