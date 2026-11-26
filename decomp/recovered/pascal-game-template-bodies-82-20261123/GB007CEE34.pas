unit GB007CEE34;
interface
type
TX = class(TObject)
  function dep_007C76A8: TObject;
  procedure dep_007CED58;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007CEE34(P: TObject);
end;
implementation
function TX.dep_007C76A8: TObject; begin Result := nil; end;
procedure TX.dep_007CED58; begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007CEE34(P: TObject);
var I: Integer;
begin
  if dep_007C76A8 = P then dep_007CED58;
  for I := 1 to dep_004C9D90 - 1 do
    dep_004C9D70(I).sub_007CEE34(P);
end;
end.
