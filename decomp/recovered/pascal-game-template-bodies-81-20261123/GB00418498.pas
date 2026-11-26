unit GB00418498;
//sym sub_00418498
//size 105
interface
function sub_00418498(const A1: WideString; A2, A3: Integer; A4: Pointer): Integer; stdcall;
function dep_0040C9CC(const S: AnsiString; P: Pointer): Boolean;
var dep_008F2FB4: array[Boolean] of Integer;
implementation
function dep_0040C9CC(const S: AnsiString; P: Pointer): Boolean; begin Result := False; end;
function sub_00418498(const A1: WideString; A2, A3: Integer; A4: Pointer): Integer; stdcall;
begin
  if A2 <> 1024 then
    Result := Integer($80004001)
  else
    Result := dep_008F2FB4[dep_0040C9CC(A1, A4)];
end;
end.
