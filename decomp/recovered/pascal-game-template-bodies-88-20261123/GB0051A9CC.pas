unit GB0051A9CC;
interface
type
TS = set of 0..31;
TD0051D888 = class(TObject)
  constructor dep_0051D888(P: TObject; S: TS; O: TObject; B: Byte; X: Integer);
end;
TD0051D888C = class of TD0051D888;
TDSManager = class(TObject)
  function dep_0051FC68(P: TObject): TObject;
  procedure dep_005203DC(O: TD0051D888);
  function M16(P: TObject; B: Byte; X, Y: Integer): TD0051D888;
end;
var dep_0051D758: TD0051D888C;
implementation
constructor TD0051D888.dep_0051D888(P: TObject; S: TS; O: TObject; B: Byte; X: Integer); begin end;
function TDSManager.dep_0051FC68(P: TObject): TObject; begin Result := nil; end;
procedure TDSManager.dep_005203DC(O: TD0051D888); begin end;
function TDSManager.M16(P: TObject; B: Byte; X, Y: Integer): TD0051D888;
begin
  Result := nil;
  Result := Result;
  Self := Self; Self := Self; Self := Self; Self := Self;
  if (P = nil) or (dep_0051FC68(P) = nil) then begin
    Result := dep_0051D758.dep_0051D888(P, [7, 8], Self, B, X);
    if Result <> nil then dep_005203DC(Result);
  end;
end;
end.
