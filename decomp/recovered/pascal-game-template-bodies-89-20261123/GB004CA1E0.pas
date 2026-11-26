unit GB004CA1E0;
interface
type
TV3 = record X, Y, Z: Single; end;
TV4 = record X, Y, Z, W: Single; end;
TQ = class(TObject) end;
TX = class(TObject)
  function dep_004CA218: TV4;
  function dep_004CA154: TQ;
  procedure sub_004CA1E0(P: Pointer);
end;
function dep_004A215C(const A: TV4): TV3;
procedure dep_004A859C(Q: TQ; const A: TV3; P: Pointer);
implementation
function TX.dep_004CA218: TV4; begin end;
function TX.dep_004CA154: TQ; begin Result := nil; end;
function dep_004A215C(const A: TV4): TV3; begin end;
procedure dep_004A859C(Q: TQ; const A: TV3; P: Pointer); begin end;
procedure TX.sub_004CA1E0(P: Pointer);
begin
  dep_004A859C(dep_004CA154, dep_004A215C(dep_004CA218), P);
end;
end.
