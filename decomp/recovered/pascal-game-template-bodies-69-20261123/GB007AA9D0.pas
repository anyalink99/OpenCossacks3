unit GB007AA9D0;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW007AA9D0_0 = class;
TW007AA9D0_1 = class;
TV007AA9D0 = class;
TW007AA9D0_0 = class(TObject)
  function dep_004C3618: Boolean;
end;
TW007AA9D0_1 = class(TObject)

end;
TV007AA9D0 = class(TObject)
  procedure dep_007AAF10(P0: Integer; P1: Byte);
  procedure sub_007AA9D0(A: TW007AA9D0_0; B: Byte);
end;
var dep_00894E68: TD008986C0C;
procedure dep_008990CC(P0: TObject; P1: TObject);
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TW007AA9D0_0.dep_004C3618: Boolean;
begin Result := False; end;
procedure TV007AA9D0.dep_007AAF10(P0: Integer; P1: Byte);
begin end;
procedure dep_008990CC(P0: TObject; P1: TObject);
begin end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV007AA9D0.sub_007AA9D0(A: TW007AA9D0_0; B: Byte);
var L0: TD008986C0;
begin
  if not A.dep_004C3618 then Exit;
  L0 := dep_00894E68.dep_008986C0;
  dep_008990CC(L0, A);
  if dep_008990A4(L0, 0) <> 0 then begin
dep_007AAF10(dep_008990A4(L0, 0), B);
end;
  L0.Destroy;
end;
end.
