unit GB004C159C;
interface
procedure dep_004AFB7C(P: Pointer); stdcall;
procedure sub_004C159C(A, B: Pointer);
implementation
procedure dep_004AFB7C(P: Pointer); stdcall;
begin end;
procedure sub_004C159C(A, B: Pointer);
begin dep_004AFB7C(B); end;
end.
