unit GB005F5674;
interface
type
TV005F5674 = class;
TV005F5674 = class(TObject)
  Pad0: array[0..623] of Byte;
  F274: Integer;
  F278: Integer;
  function dep_005F5AE4: Integer;
  procedure sub_005F5674(A: Integer);
end;
implementation
function TV005F5674.dep_005F5AE4: Integer;
begin Result := 0; end;
procedure TV005F5674.sub_005F5674(A: Integer);
begin
  F278 := A;
  if F278 > (dep_005F5AE4 - F274) then begin
F278 := (dep_005F5AE4 - F274);
end;
  if F278 >= 0 then Exit;
  F278 := 0;
end;
end.
