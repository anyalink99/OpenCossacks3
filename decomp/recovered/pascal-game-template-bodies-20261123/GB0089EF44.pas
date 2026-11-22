unit GB0089EF44;
interface
procedure sub_0089EF44(A: Pointer);
procedure dep_0089EF04(A, B: Pointer);
implementation
procedure dep_0089EF04(A, B: Pointer);
begin end;
procedure sub_0089EF44(A: Pointer);
begin dep_0089EF04(A, A); end;
end.
