unit GB0059B23C;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TV0059B23C = class;
TW0059B23C_1 = class;
TV0059B23C = class(TObject)
  procedure dep_0059B2B4(P0: Integer);
  procedure sub_0059B23C(A: AnsiString; B: Integer);
end;
TW0059B23C_1 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
function dep_008990CC(P0: TObject; const P1: AnsiString): Boolean;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV0059B23C.dep_0059B2B4(P0: Integer);
begin end;
function dep_008990CC(P0: TObject; const P1: AnsiString): Boolean;
begin Result := False; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure TV0059B23C.sub_0059B23C(A: AnsiString; B: Integer);
var L0: TD008986C0;
begin
  L0 := dep_00894E68.dep_008986C0;
  if dep_008990CC(L0, A) then begin
dep_0059B2B4(dep_008990A4(L0, 0));
end;
  L0.Free;
end;
end.
