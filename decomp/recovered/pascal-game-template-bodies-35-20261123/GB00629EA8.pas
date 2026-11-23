unit GB00629EA8;
interface
type
TV00629EA8 = class;
TV00629EA8 = class(TObject)
  function dep_00629DF8(const P0: AnsiString): Integer;
  function dep_00629E8C(P0: Integer): Integer;
  function sub_00629EA8(A: AnsiString; B: Integer): Integer;
end;
implementation
function TV00629EA8.dep_00629DF8(const P0: AnsiString): Integer;
begin Result := 0; end;
function TV00629EA8.dep_00629E8C(P0: Integer): Integer;
begin Result := 0; end;
function TV00629EA8.sub_00629EA8(A: AnsiString; B: Integer): Integer;
var L0: Integer;
begin
  L0 := dep_00629E8C(dep_00629DF8(A));
  Result := L0;
end;
end.
