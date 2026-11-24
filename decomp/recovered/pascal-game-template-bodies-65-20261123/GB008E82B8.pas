unit GB008E82B8;
interface
type
TW008E82B8_0 = class;
TV008E82B8 = class;
TW008E82B8_2 = class;
TW008E82B8_0 = class(TObject)

end;
TV008E82B8 = class(TObject)
  F4: TW008E82B8_2;
  function sub_008E82B8(A: Integer): Integer;
end;
TW008E82B8_2 = class(TObject)
  function dep_008990A4(P0: Integer): Integer;
end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
function dep_008959B0(P0: TObject): Integer;
function dep_00895D5C(P0: TObject; P1: Integer): Integer;
implementation
function TW008E82B8_2.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
function dep_008959B0(P0: TObject): Integer;
begin Result := 0; end;
function dep_00895D5C(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function TV008E82B8.sub_008E82B8(A: Integer): Integer;
var L0: TW008E82B8_0;
begin
  Result := 0;
  L0 := TW008E82B8_0(dep_008959F8(F4.dep_008990A4(0), 'engine.config'));
  if (L0 <> nil) and (A < dep_008959B0(L0)) and (A >= 0) then begin
Result := dep_00895D5C(L0, A);
end;
end;
end.
