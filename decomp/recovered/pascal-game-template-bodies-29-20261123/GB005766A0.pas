unit GB005766A0;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW005766A0_0 = class;
TV005766A0 = class;
TW005766A0_2 = class;
TW005766A0_0 = class(TObject)
  function dep_004C3618: Boolean;
end;
TV005766A0 = class(TObject)
  procedure dep_005766F8(P0: Integer);
  procedure sub_005766A0(A: TW005766A0_0);
end;
TW005766A0_2 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
procedure dep_008990CC(P0: TObject; P1: TObject);
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TW005766A0_0.dep_004C3618: Boolean;
begin Result := False; end;
procedure TV005766A0.dep_005766F8(P0: Integer);
begin end;
procedure dep_008990CC(P0: TObject; P1: TObject);
begin end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV005766A0.sub_005766A0(A: TW005766A0_0);
var L0: TD008986C0;
begin
  if not A.dep_004C3618 then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_008990CC(L0, A);
  if dep_008990A4(L0, 0) <> 0 then begin
dep_005766F8(dep_008990A4(L0, 0));
end;
  L0.Destroy;
end;
end.
