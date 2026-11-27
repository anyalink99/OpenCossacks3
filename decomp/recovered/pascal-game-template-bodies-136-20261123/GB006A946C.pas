unit GB006A946C;
interface
type
TQ = class(TObject)
  function dep_0084A958(Y, X: Integer): Boolean;
end;
procedure Outer;
implementation
function TQ.dep_0084A958(Y, X: Integer): Boolean; begin Result := False; end;
procedure Outer;
var Q: TQ;
  function sub_006A946C(X, Y: Integer): Boolean;
  begin
    Result := Q.dep_0084A958(Y * 2, X * 2) and Q.dep_0084A958(Y * 2 + 1, 2 * X)
      and Q.dep_0084A958(2 * Y, X * 2 + 1) and Q.dep_0084A958(Y * 2 + 1, 2 * X + 1);
  end;
begin
  Q := nil;
  sub_006A946C(0, 0);
end;
end.

