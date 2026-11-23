unit GB004C15B0;
interface
procedure dep_004AFC1C(P: Pointer); stdcall;
procedure sub_004C15B0(A, B: Pointer);
implementation
procedure dep_004AFC1C(P: Pointer); stdcall;
begin end;
procedure sub_004C15B0(A, B: Pointer);
begin dep_004AFC1C(B); end;
end.
