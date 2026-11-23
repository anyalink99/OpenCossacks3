unit GB00891630;
interface
procedure dep_004083AC(P: Pointer); stdcall;
procedure sub_00891630(A, B: Pointer);
implementation
procedure dep_004083AC(P: Pointer); stdcall;
begin end;
procedure sub_00891630(A, B: Pointer);
begin dep_004083AC(A); end;
end.
