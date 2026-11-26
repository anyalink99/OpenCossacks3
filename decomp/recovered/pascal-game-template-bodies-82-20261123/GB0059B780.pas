unit GB0059B780;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  function sub_0059B780(A, B: Integer): Boolean;
end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean;
implementation
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean; begin Result := False; end;
function TX.sub_0059B780(A, B: Integer): Boolean;
var W, H: Integer;
begin
  W := F4 div 2;
  H := F8 div 2;
  Result := dep_0050FBA0(A, -W, W) and dep_0050FBA0(B, -H, H);
end;
end.
