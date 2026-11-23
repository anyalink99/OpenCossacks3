unit GB0051186C;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV0051186C = class;
TW0051186C_1 = class;
TV0051186C = class(TObject)
  procedure dep_005118E4(P0: Integer);
  procedure sub_0051186C(A: AnsiString; B: Integer);
end;
TW0051186C_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
function dep_008990CC(P0: TObject; const P1: AnsiString): Boolean;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV0051186C.dep_005118E4(P0: Integer);
begin end;
function dep_008990CC(P0: TObject; const P1: AnsiString): Boolean;
begin Result := False; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV0051186C.sub_0051186C(A: AnsiString; B: Integer);
var L0: TD008986C0;
begin
  L0 := dep_00894E68.dep_008986C0;
  if dep_008990CC(L0, A) then begin
dep_005118E4(dep_008990A4(L0, 0));
end;
  L0.Free;
end;
end.
