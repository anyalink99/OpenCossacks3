unit GB00867F78;
interface
type
TIt = class(TObject)
  function dep_004044C4: ShortString;
end;
TD00404544 = class(TObject)
  F4: Integer;
  F8: Integer;
  constructor dep_00404544;
  function dep_00424D50(I: Integer): TIt;
end;
TD00404544C = class of TD00404544;
TV00867F78 = class(TObject)
  function M(S: AnsiString): TIt;
end;
var
  dep_00422354: TD00404544C;
  dep_00905274: TD00404544;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function M00867F78(S: AnsiString): TIt;
implementation
function TIt.dep_004044C4: ShortString; begin end;
constructor TD00404544.dep_00404544; begin end;
function TD00404544.dep_00424D50(I: Integer): TIt; begin Result := nil; end;
function TV00867F78.M(S: AnsiString): TIt; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function M00867F78(S: AnsiString): TIt;
var I: Integer;
begin
  if dep_00905274 = nil then
    dep_00905274 := dep_00422354.dep_00404544;
  for I := 0 to dep_00905274.F8 - 1 do
  begin
    Result := dep_00905274.dep_00424D50(I);
    if dep_0040BE30(Result.dep_004044C4, S) then Exit;
  end;
  Result := nil;
end;
end.
