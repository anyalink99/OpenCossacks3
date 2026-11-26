unit GB0085C814;
interface
type
TX = class(TObject)
  function dep_0085BF50(P: Integer): Boolean;
  function dep_0085C398(P: Integer): Boolean;
  procedure sub_0085C814(P: Integer);
end;
implementation
function TX.dep_0085BF50(P: Integer): Boolean; begin Result := False; end;
function TX.dep_0085C398(P: Integer): Boolean; begin Result := False; end;
procedure TX.sub_0085C814(P: Integer);
begin
  while dep_0085BF50(P) or dep_0085C398(P) do ;
end;
end.
