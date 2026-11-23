unit GB007994DC;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV007994DC = class;
TW007994DC_1 = class;
TV007994DC = class(TObject)
  procedure dep_00799554(P0: Integer);
  procedure sub_007994DC(A: AnsiString; B: Integer);
end;
TW007994DC_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
function dep_008990CC(P0: TObject; const P1: AnsiString): Boolean;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV007994DC.dep_00799554(P0: Integer);
begin end;
function dep_008990CC(P0: TObject; const P1: AnsiString): Boolean;
begin Result := False; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV007994DC.sub_007994DC(A: AnsiString; B: Integer);
var L0: TD008986C0;
begin
  L0 := dep_00894E68.dep_008986C0;
  if dep_008990CC(L0, A) then begin
dep_00799554(dep_008990A4(L0, 0));
end;
  L0.Free;
end;
end.
