unit GB005BA098;
interface
type
TV005BA098 = class;
TV005BA098 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: Byte;
  procedure dep_005BA0AC;
  procedure sub_005BA098(A: Byte);
end;
implementation
procedure TV005BA098.dep_005BA0AC;
begin end;
procedure TV005BA098.sub_005BA098(A: Byte);
begin
  if A = FC8 then Exit;
  FC8 := A;
  dep_005BA0AC;
end;
end.
