unit GB0081F088;
interface
type
TR = record A: array[0..5] of Single; end;
TX = class(TObject)
  function dep_0081F858: TR;
  procedure sub_0081F088(P: TX);
end;
procedure dep_004C5454(const A, B: TR);
implementation
function TX.dep_0081F858: TR; begin end;
procedure dep_004C5454(const A, B: TR); begin end;
procedure TX.sub_0081F088(P: TX);
begin
  dep_004C5454(dep_0081F858, P.dep_0081F858);
end;
end.
