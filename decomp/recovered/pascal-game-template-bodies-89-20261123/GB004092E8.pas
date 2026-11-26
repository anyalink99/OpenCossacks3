unit GB004092E8;
{$G+}
interface
uses GC004092E8;
var dep_008FD668: Integer;
procedure sub_004092E8(A: Integer);
procedure dep_004082AC(D, A, F: Integer); stdcall;
implementation
procedure dep_004082AC(D, A, F: Integer); stdcall; begin end;
procedure sub_004092E8(A: Integer);
var D: Integer;
begin
  if dep_008FD038 then D := dep_008FD668 else D := 0;
  dep_004082AC(D, A, $200);
end;
end.
