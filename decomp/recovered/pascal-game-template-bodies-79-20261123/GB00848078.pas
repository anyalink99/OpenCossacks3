unit GB00848078;
interface
type
TV00848078 = class(TObject)
  function dep_00847FD0(A, B: Integer): AnsiString;
  function M(A, B: Integer): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_004B004C: Byte;
implementation
function TV00848078.dep_00847FD0(A, B: Integer): AnsiString; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_004B004C: Byte; begin Result := 0; end;
function TV00848078.M(A, B: Integer): Boolean;
var L: AnsiString;
begin
  L := dep_00847FD0(A, B);
  if dep_0040BE30(L, 'NVidia') and (dep_004B004C = 2) then
    Result := True
  else if dep_0040BE30(L, 'ATI') and (dep_004B004C = 1) then
    Result := True
  else if dep_0040BE30(L, 'Intel') and (dep_004B004C = 3) then
    Result := True
  else if dep_0040BE30(L, 'VMWare') and (dep_004B004C = 4) then
    Result := True
  else
    Result := False;
end;
end.
