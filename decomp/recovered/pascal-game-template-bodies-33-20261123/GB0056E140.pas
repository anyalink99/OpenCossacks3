unit GB0056E140;
{$G+}
interface
uses GC0056E140;
type
TV0056E140 = class;
TV0056E140 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure sub_0056E140;
end;
function dep_0056D69C: Boolean;
implementation
function dep_0056D69C: Boolean;
begin Result := False; end;
procedure TV0056E140.sub_0056E140;
begin
  if (F8 <> 0) and (dep_0056D69C) then begin
dep_00903164(F8);
end;
  F8 := 0;
end;
end.
