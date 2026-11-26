unit GB00820B2C;
//SYM TX.sub_00820B2C
interface
type
TR = record A, B, C, D: Single; end;
TX = class(TObject)
  function dep_008207F8: TR;
  function sub_00820B2C: Single;
end;
implementation
function TX.dep_008207F8: TR; begin end;
function TX.sub_00820B2C: Single;
var R: TR;
begin
  R := dep_008207F8;
  Result := R.C;
end;
end.
