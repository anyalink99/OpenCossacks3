unit GB007691D0;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW007691D0_0 = class;
TV007691D0 = class;
TW007691D0_2 = class;
TW007691D0_0 = class(TObject)
  function dep_004C3618: Boolean;
end;
TV007691D0 = class(TObject)
  procedure dep_00769228(P0: Integer);
  procedure sub_007691D0(A: TW007691D0_0);
end;
TW007691D0_2 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
procedure dep_008990CC(P0: TObject; P1: TObject);
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TW007691D0_0.dep_004C3618: Boolean;
begin Result := False; end;
procedure TV007691D0.dep_00769228(P0: Integer);
begin end;
procedure dep_008990CC(P0: TObject; P1: TObject);
begin end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV007691D0.sub_007691D0(A: TW007691D0_0);
var L0: TD008986C0;
begin
  if not A.dep_004C3618 then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_008990CC(L0, A);
  if dep_008990A4(L0, 0) <> 0 then begin
dep_00769228(dep_008990A4(L0, 0));
end;
  L0.Destroy;
end;
end.
