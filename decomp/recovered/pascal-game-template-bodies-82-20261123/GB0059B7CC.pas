unit GB0059B7CC;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  function sub_0059B7CC(A: Integer; B: Integer): Boolean;
end;
function dep_0050FBA0(V: Integer; Lo: Integer; Hi: Integer): Boolean;
implementation
function dep_0050FBA0(V: Integer; Lo: Integer; Hi: Integer): Boolean; begin Result := False; end;
function TX.sub_0059B7CC(A: Integer; B: Integer): Boolean;
begin
  Result := dep_0050FBA0(A, 0, F4 * 2 - 1) and dep_0050FBA0(B, 0, F8 * 2 - 1);
end;
end.
