unit GB007CEDEC;
interface
type
TX = class(TObject)
  function dep_007C76A8: Integer;
  procedure dep_007CED34;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007CEDEC(P: Integer);
end;
implementation
function TX.dep_007C76A8: Integer; begin Result := 0; end;
procedure TX.dep_007CED34; begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007CEDEC(P: Integer);
var I: Integer;
begin
  if dep_007C76A8 = P then dep_007CED34;
  for I := 1 to dep_004C9D90 - 1 do
    dep_004C9D70(I).sub_007CEDEC(P);
end;
end.
