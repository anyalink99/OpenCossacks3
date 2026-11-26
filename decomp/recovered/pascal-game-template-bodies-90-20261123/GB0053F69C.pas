unit GB0053F69C;
interface
type
TX = class(TObject)
  procedure dep_0053F068(P: Pointer; var A, B: Single);
  function M(P: Pointer): Single;
end;
implementation
procedure TX.dep_0053F068(P: Pointer; var A, B: Single); begin end;
function TX.M(P: Pointer): Single;
var X: Single;
begin
  dep_0053F068(P, X, Result);
end;
end.
