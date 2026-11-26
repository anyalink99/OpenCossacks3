unit GB00418648;
interface
function sub_00418648(const A1: WideString; A2, A3, A4: Integer): Integer; stdcall;
function dep_0040EB80(const S: AnsiString; D: Integer): Integer;
var dep_008F2FB4: array[0..127] of Integer;
implementation
function dep_0040EB80(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
function sub_00418648(const A1: WideString; A2, A3, A4: Integer): Integer; stdcall;
begin
  if A2 <> $400 then
    Result := Integer($80004001)
  else
    Result := dep_008F2FB4[dep_0040EB80(A1, A4) and $7F];
end;
end.
