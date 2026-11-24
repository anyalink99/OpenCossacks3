unit GB008E8254;
interface
type
TW008E8254_0 = class;
TV008E8254 = class;
TW008E8254_2 = class;
TW008E8254_0 = class(TObject)

end;
TV008E8254 = class(TObject)
  F4: TW008E8254_2;
  function sub_008E8254(A: Integer): Integer;
end;
TW008E8254_2 = class(TObject)
  function dep_008990A4(P0: Integer): Integer;
end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
function dep_008959B0(P0: TObject): Integer;
function dep_00895D5C(P0: TObject; P1: Integer): Integer;
implementation
function TW008E8254_2.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
function dep_008959B0(P0: TObject): Integer;
begin Result := 0; end;
function dep_00895D5C(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function TV008E8254.sub_008E8254(A: Integer): Integer;
var L0: TW008E8254_0;
begin
  Result := 0;
  L0 := TW008E8254_0(dep_008959F8(F4.dep_008990A4(0), 'resource.form.visible'));
  if (L0 <> nil) and (A < dep_008959B0(L0)) and (A >= 0) then begin
Result := dep_00895D5C(L0, A);
end;
end;
end.
