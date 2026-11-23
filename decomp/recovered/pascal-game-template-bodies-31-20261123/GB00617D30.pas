unit GB00617D30;
interface
type
TW00617D30_0 = class;
TV00617D30 = class;
TW00617D30_0 = class(TObject)
  function dep_00895430(const P0: AnsiString): Integer;
end;
TV00617D30 = class(TObject)
  function dep_00617E80: Integer;
  function dep_00617E14(P0: Integer): Integer;
  function sub_00617D30(A: TW00617D30_0): Boolean;
end;
procedure dep_00616BC0(P0: Integer; P1: Integer);
implementation
function TW00617D30_0.dep_00895430(const P0: AnsiString): Integer;
begin Result := 0; end;
function TV00617D30.dep_00617E80: Integer;
begin Result := 0; end;
function TV00617D30.dep_00617E14(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00616BC0(P0: Integer; P1: Integer);
begin end;
function TV00617D30.sub_00617D30(A: TW00617D30_0): Boolean;
var L0: Integer; I1: Integer; L2: Integer;
begin
  if A = nil then Exit;
  L0 := dep_00617E80;
  for I1 := 0 to (L0 - 1) do begin
L2 := A.dep_00895430('*');
dep_00616BC0(dep_00617E14(I1), L2);
end;
end;
end.
