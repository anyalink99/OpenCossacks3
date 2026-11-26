unit GB00820B4C;
interface
type
TR16 = record A, B, C, D: Single; end;
TX = class(TObject)
  function dep_008207F8: TR16;
  function sub_00820B4C: Single;
end;
implementation
function TX.dep_008207F8: TR16; begin end;
function TX.sub_00820B4C: Single;
var R: TR16;
begin
  R := dep_008207F8;
  Result := R.B;
end;
end.
