unit GB007CEDB4;
interface
type
TX = class(TObject)
  procedure dep_007CED58;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007CEDB4;
end;
implementation
procedure TX.dep_007CED58; begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007CEDB4;
var I: Integer;
begin
  dep_007CED58;
  for I := 1 to dep_004C9D90 - 1 do
    dep_004C9D70(I).sub_007CEDB4;
end;
end.
