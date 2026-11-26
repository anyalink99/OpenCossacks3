unit GB00512FCC;
interface
procedure sub_00512FCC(A1, A2, A3, A4, A5: Integer); stdcall;
procedure dep_00512970(A: Integer); stdcall;
implementation
procedure dep_00512970(A: Integer); stdcall; begin end;
procedure sub_00512FCC(A1, A2, A3, A4, A5: Integer); stdcall;
begin
  if A2 = $3BD then dep_00512970(A1);
end;
end.
