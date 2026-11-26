unit GB005DDFD0;
interface
type
TR = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: AnsiString;
  procedure dep_005DDC04(const S: AnsiString; A: Integer);
  procedure dep_005DDB20(const S: AnsiString; A: Integer);
  procedure dep_005DDA5C(const S: AnsiString);
end;
TV005DDFD0 = class(TObject)
  function dep_005DDF5C: TR;
  function M(const A, B: AnsiString): TR;
end;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_008467EC(const S: AnsiString): AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
procedure TR.dep_005DDC04(const S: AnsiString; A: Integer); begin end;
procedure TR.dep_005DDB20(const S: AnsiString; A: Integer); begin end;
procedure TR.dep_005DDA5C(const S: AnsiString); begin end;
function TV005DDFD0.dep_005DDF5C: TR; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_008467EC(const S: AnsiString): AnsiString; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TV005DDFD0.M(const A, B: AnsiString): TR;
begin
  Result := dep_005DDF5C;
  Result.FC := A;
  Result.F8 := B;
  if dep_004C3618(B) then
    if dep_0040BE30(dep_008467EC(B), 'txt') then
      Result.dep_005DDC04(B, 0)
    else if dep_0040BE30(dep_008467EC(B), 'csv') then
      Result.dep_005DDB20(B, 0)
    else
      Result.dep_005DDA5C(B);
end;
end.
