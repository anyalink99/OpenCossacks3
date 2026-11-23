unit GB0088EF80;
interface
procedure dep_004AFDC4(P: Pointer); stdcall;
procedure sub_0088EF80(A, B: Pointer);
implementation
procedure dep_004AFDC4(P: Pointer); stdcall;
begin end;
procedure sub_0088EF80(A, B: Pointer);
begin dep_004AFDC4(B); end;
end.
