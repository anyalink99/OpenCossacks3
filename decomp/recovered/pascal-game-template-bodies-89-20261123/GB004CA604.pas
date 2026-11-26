unit GB004CA604;
interface
type
TX = class(TObject)
  function dep_004CA480: Pointer;
  function sub_004CA604(P: TX): Single;
end;
function dep_004A3930(A, B: Pointer): Single;
implementation
function dep_004A3930(A, B: Pointer): Single; begin Result := 0; end;
function TX.dep_004CA480: Pointer; begin Result := nil; end;
function TX.sub_004CA604(P: TX): Single;
begin
  if P <> nil then Result := dep_004A3930(dep_004CA480, P.dep_004CA480)
  else Result := 0;
end;
end.
