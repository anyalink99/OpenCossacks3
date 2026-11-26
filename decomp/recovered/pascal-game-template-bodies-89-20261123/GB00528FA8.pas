unit GB00528FA8;
interface
procedure sub_00528FA8(var S: AnsiString; I: Integer; C: Char); stdcall;
implementation
procedure sub_00528FA8(var S: AnsiString; I: Integer; C: Char); stdcall;
begin
  if (I > 0) and (I <= Length(S)) then S[I] := C;
end;
end.
