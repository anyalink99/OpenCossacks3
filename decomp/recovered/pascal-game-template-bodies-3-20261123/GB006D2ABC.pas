unit GB006D2ABC;
interface
procedure sub_006D2ABC(A, B, C: Pointer);
procedure dep_006D1854(A, B: Pointer);
implementation
procedure dep_006D1854(A, B: Pointer);
begin end;
procedure sub_006D2ABC(A, B, C: Pointer);
begin dep_006D1854(A, C); end;
end.
