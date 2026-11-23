unit GB0086422C;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_0086422C(A: Pointer);
procedure dep_00865418(A: Pointer);
implementation
procedure dep_00865418(A: Pointer);
begin end;
procedure sub_0086422C(A: Pointer);
begin dep_00865418(PRP18(A)^.F); end;
end.
