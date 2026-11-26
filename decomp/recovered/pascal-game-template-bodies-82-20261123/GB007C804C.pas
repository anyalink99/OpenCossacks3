unit GB007C804C;
interface
type
TA = class(TObject)
  procedure dep_00569EB0;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA;
  procedure dep_007C78B0(A: Integer);
  procedure dep_007CBEB4(V: Single);
  procedure sub_007C804C(A: Integer; B, C: Boolean);
end;
function dep_0086DFD4: Single;
implementation
procedure TA.dep_00569EB0; begin end;
procedure TX.dep_007C78B0(A: Integer); begin end;
procedure TX.dep_007CBEB4(V: Single); begin end;
function dep_0086DFD4: Single; begin Result := 0; end;
procedure TX.sub_007C804C(A: Integer; B, C: Boolean);
begin
  if C then FA4.dep_00569EB0;
  dep_007C78B0(A);
  if B then dep_007CBEB4(dep_0086DFD4);
end;
end.
