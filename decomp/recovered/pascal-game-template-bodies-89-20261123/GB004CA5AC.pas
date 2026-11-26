unit GB004CA5AC;
interface
type
TX = class(TObject)
  function dep_004CA480: Pointer;
  function sub_004CA5AC(P: TX): Single;
end;
function dep_004A396C(A, B: Pointer): Single;
implementation
function dep_004A396C(A, B: Pointer): Single; begin Result := 0; end;
function TX.dep_004CA480: Pointer; begin Result := nil; end;
function TX.sub_004CA5AC(P: TX): Single;
begin
  if P <> nil then Result := dep_004A396C(dep_004CA480, P.dep_004CA480)
  else Result := 0;
end;
end.
