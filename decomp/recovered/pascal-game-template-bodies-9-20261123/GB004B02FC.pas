unit GB004B02FC;
interface
procedure dep_004AFF3C(P: Pointer); stdcall;
procedure sub_004B02FC(A, B: Pointer);
implementation
procedure dep_004AFF3C(P: Pointer); stdcall;
begin end;
procedure sub_004B02FC(A, B: Pointer);
begin dep_004AFF3C(A); end;
end.
