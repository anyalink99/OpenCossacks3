unit GB004CA5E0;
//SYM TX.sub_004CA5E0
interface
type
TX = class(TObject)
  function dep_004CA480: Pointer;
  function sub_004CA5E0(P: Pointer): Single;
end;
function dep_004A396C(A: Pointer; B: Pointer): Single;
implementation
function TX.dep_004CA480: Pointer; begin Result := nil; end;
function dep_004A396C(A: Pointer; B: Pointer): Single; begin Result := 0; end;
function TX.sub_004CA5E0(P: Pointer): Single;
begin
  Result := dep_004A396C(P, dep_004CA480);
end;
end.
