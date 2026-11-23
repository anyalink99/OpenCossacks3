unit GB0061535C;
interface
type
TV0061535C = class;
TV0061535C = class(TObject)
  function dep_00615218: AnsiString;
  function dep_006152D8(const P0: AnsiString): Integer;
  function sub_0061535C(A: Integer; B: Integer): Integer;
end;
implementation
function TV0061535C.dep_00615218: AnsiString;
begin Result := ''; end;
function TV0061535C.dep_006152D8(const P0: AnsiString): Integer;
begin Result := 0; end;
function TV0061535C.sub_0061535C(A: Integer; B: Integer): Integer;
var L0: Integer;
begin
  L0 := dep_006152D8(dep_00615218);
  Result := L0;
end;
end.
