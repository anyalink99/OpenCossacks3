unit GB007101E4;
interface
procedure sub_007101E4(A, B: Pointer);
procedure dep_00710080(A, B: Pointer; C: Boolean);
implementation
procedure dep_00710080(A, B: Pointer; C: Boolean);
begin end;
procedure sub_007101E4(A, B: Pointer);
begin dep_00710080(A, B, True); end;
end.
