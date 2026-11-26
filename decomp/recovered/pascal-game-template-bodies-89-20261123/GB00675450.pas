unit GB00675450;
interface
type
TC = class(TObject)
  class function dep_005A2374(W: Word): Word;
end;
TCC = class of TC;
TX = class(TObject)
  function sub_00675450(A, B: Integer; W: Word): Integer;
end;
var dep_005A2184: TCC;
implementation
class function TC.dep_005A2374(W: Word): Word; begin Result := 0; end;
function TX.sub_00675450(A, B: Integer; W: Word): Integer;
begin
  Result := dep_005A2184.dep_005A2374(W);
end;
end.
