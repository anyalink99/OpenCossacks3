unit GB0051DFCC;
interface
function sub_0051DFCC(const S: AnsiString; I: Integer): Char; stdcall;
implementation
function sub_0051DFCC(const S: AnsiString; I: Integer): Char; stdcall;
begin
  if (I > 0) and (I < Length(S)) then Result := S[I] else Result := #0;
end;
end.
