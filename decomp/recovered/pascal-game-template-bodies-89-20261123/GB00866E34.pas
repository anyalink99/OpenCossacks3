unit GB00866E34;
interface
type
TX = class(TObject)
  function dep_00866D60(P: Pointer; A: Integer): Integer;
  function dep_00866DD0(P: Pointer; Q: Pointer; A: Integer): Integer;
  function sub_00866E34(P: Pointer; Q: Pointer; A: Integer): Integer;
end;
implementation
function TX.dep_00866D60(P: Pointer; A: Integer): Integer; begin Result := 0; end;
function TX.dep_00866DD0(P: Pointer; Q: Pointer; A: Integer): Integer; begin Result := 0; end;
function TX.sub_00866E34(P: Pointer; Q: Pointer; A: Integer): Integer;
var QA: Pointer absolute Q;
begin
  Result := dep_00866D60(P, A);
  if Result = -1 then Result := dep_00866DD0(P, Q, A);
end;
end.
