unit GB007C8090;
interface
type
TQ = class(TObject) end;
TA = class(TObject)
  procedure dep_00569EB0;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA;
  function dep_007C7AB0(P: Pointer; B: Boolean): TQ;
  procedure dep_007CBEB4(V: Single);
  procedure sub_007C8090(P: Pointer; B: Boolean; C: Boolean);
end;
function dep_0086DFD4: Single;
implementation
function dep_0086DFD4: Single; begin Result := 0; end;
procedure TA.dep_00569EB0; begin end;
function TX.dep_007C7AB0(P: Pointer; B: Boolean): TQ; begin Result := nil; end;
procedure TX.dep_007CBEB4(V: Single); begin end;
procedure TX.sub_007C8090(P: Pointer; B: Boolean; C: Boolean);
begin
  if C then
    FA4.dep_00569EB0;
  dep_007C7AB0(P, True);
  if B then
    dep_007CBEB4(dep_0086DFD4);
end;
end.
