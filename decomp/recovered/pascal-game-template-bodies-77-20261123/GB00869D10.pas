unit GB00869D10;
interface
type
TC0086724C = class(TObject)
  Pad0: array[0..$174-$4-1] of Byte;
  F174: AnsiString;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
  function sub_00869D10(Path: AnsiString): TObject;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TC0086724C.dep_004C9D90: Integer; begin Result := 0; end;
function TC0086724C.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
function TC0086724C.sub_00869D10(Path: AnsiString): TObject;
var P, I: Integer;
  Rest: AnsiString;
begin
  P := Pos('.', Path);
  if P > 0 then
  begin
    Rest := Copy(Path, P + 1, Length(Path));
    Delete(Path, P, Length(Path));
  end;
  for I := 0 to dep_004C9D90 - 1 do
  begin
    Result := dep_004C9D70(I);
    if (Result is TC0086724C) and dep_0040BE30(TC0086724C(Result).F174, Path) then
    begin
      if P > 0 then
        Result := TC0086724C(Result).sub_00869D10(Rest);
      Exit;
    end;
  end;
  Result := nil;
end;
end.
