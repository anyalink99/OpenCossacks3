unit GB007AEA0C;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV007AEA0C = class;
TW007AEA0C_1 = class;
TV007AEA0C = class(TObject)
  procedure dep_007AB704(P0: Integer);
  procedure sub_007AEA0C(A: Integer);
end;
TW007AEA0C_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
function dep_008990CC(P0: TObject; P1: Integer): Boolean;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV007AEA0C.dep_007AB704(P0: Integer);
begin end;
function dep_008990CC(P0: TObject; P1: Integer): Boolean;
begin Result := False; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV007AEA0C.sub_007AEA0C(A: Integer);
var L0: TD008986C0;
begin
  L0 := dep_00894E68.dep_008986C0;
  if dep_008990CC(L0, A) then begin
dep_007AB704(dep_008990A4(L0, 0));
end;
  L0.Free;
end;
end.
