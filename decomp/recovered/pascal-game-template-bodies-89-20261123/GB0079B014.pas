//@TS.sub_0079B014
unit GB0079B014;
interface
type
TS = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): Integer;
  function sub_0079B014(X: Integer): Integer;
end;
implementation
function TS.dep_0079AF6C: Integer; begin Result := 0; end;
function TS.dep_0079AF38(I: Integer): Integer; begin Result := 0; end;
function TS.sub_0079B014(X: Integer): Integer;
var I: Integer;
label Found;
begin
  for I := dep_0079AF6C - 1 downto 0 do
    if dep_0079AF38(I) = X then goto Found;
  I := -1;
Found:
  Result := I;
end;
end.
