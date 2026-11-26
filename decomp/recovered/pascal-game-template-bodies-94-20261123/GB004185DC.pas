unit GB004185DC;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
function sub_004185DC(const A: WideString; B, C, D: Integer): Integer; stdcall;
function dep_0041050C(const S: AnsiString; D: Integer): TE;
var dep_008F2FB4: array[TE] of Integer;
implementation
function dep_0041050C(const S: AnsiString; D: Integer): TE; begin Result := e0; end;
function sub_004185DC(const A: WideString; B, C, D: Integer): Integer; stdcall;
begin
  if B <> $400 then
    Result := Integer($80004001)
  else begin
    Result := dep_008F2FB4[dep_0041050C(A, D)];
  end;
end;
end.
