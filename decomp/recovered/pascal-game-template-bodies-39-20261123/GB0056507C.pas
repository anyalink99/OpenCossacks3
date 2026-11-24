unit GB0056507C;
interface
type
TV0056507C = class;
TV0056507C = class(TObject)
  function dep_005656C0: Integer;
  procedure dep_005099C4(P0: Integer);
  procedure sub_0056507C(A: Integer);
end;
procedure dep_00562470(P0: Integer; P1: Integer);
implementation
function TV0056507C.dep_005656C0: Integer;
begin Result := 0; end;
procedure TV0056507C.dep_005099C4(P0: Integer);
begin end;
procedure dep_00562470(P0: Integer; P1: Integer);
begin end;
procedure TV0056507C.sub_0056507C(A: Integer);
begin
  if dep_005656C0 <> 0 then begin
dep_00562470(dep_005656C0, A);
Exit;
end;
  dep_005099C4(A);
end;
end.
