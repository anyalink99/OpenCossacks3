unit GB0064BAF4;
interface
function dep_0040BD3C(const S: AnsiString): AnsiString;
function dep_00405A04(const A, B: AnsiString): Integer;
function sub_0064BAF4(const A, B: AnsiString): Boolean; stdcall;
implementation
function dep_0040BD3C(const S: AnsiString): AnsiString; begin end;
function dep_00405A04(const A, B: AnsiString): Integer; begin Result := 0; end;
function sub_0064BAF4(const A, B: AnsiString): Boolean; stdcall;
begin
  Result := dep_00405A04(dep_0040BD3C(B), dep_0040BD3C(A)) > 0;
end;
end.
