unit GB0059BC80;
interface
type
TX = class(TObject)
  function dep_0059B8FC: Single;
  function M: Single;
end;
implementation
function TX.dep_0059B8FC: Single; begin Result := 0; end;
function TX.M: Single;
begin
  Result := dep_0059B8FC;
end;
end.
