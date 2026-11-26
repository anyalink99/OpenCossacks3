unit GB00830F34;
interface
type
TP = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0082EB4C(A, B: Integer): Boolean;
  procedure Outer;
end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean;
implementation
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean; begin Result := False; end;
function TP.dep_0082EB4C(A, B: Integer): Boolean; begin Result := False; end;
procedure TP.Outer;
var X, Y: Integer;
  function sub_00830F34(var X, Y: Integer): Boolean;
  begin
    if dep_0082EB4C(X, Y) then
      Result := True
    else if dep_0050FBA0(X, -1, F4 * 2) and dep_0050FBA0(Y, -1, F8 * 2) then
    begin
      Result := True;
      if X = -1 then X := 0;
      if Y = -1 then Y := 0;
      if X = F4 * 2 then X := F4 * 2 - 1;
      if Y = F8 * 2 then Y := F8 * 2 - 1;
    end
    else
      Result := False;
  end;
begin
  sub_00830F34(X, Y);
end;
end.
