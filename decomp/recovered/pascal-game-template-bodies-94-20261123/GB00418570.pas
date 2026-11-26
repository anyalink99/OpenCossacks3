unit GB00418570;
//va=418570
//size=105
//sym=sub_00418570
//keep=@sub_00418570
interface
var dep_008F2FB4: array[0..127] of Integer;
function dep_0040EB28(const S: string; D: Integer): Integer;
function sub_00418570(const A: WideString; B, C, D: Integer): Integer; stdcall;
implementation
function dep_0040EB28(const S: string; D: Integer): Integer; begin Result := 0; end;
function sub_00418570(const A: WideString; B, C, D: Integer): Integer; stdcall;
begin
  if B <> $400 then
    Result := Integer($80004001)
  else
    Result := dep_008F2FB4[dep_0040EB28(A, D) and $7F];
end;
end.
