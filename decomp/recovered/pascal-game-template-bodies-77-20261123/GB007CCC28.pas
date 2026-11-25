unit GB007CCC28;
interface
type
TV007CCC28 = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TV007CCC28;
  function dep_007C7DF4: AnsiString;
  function dep_007C7DB8: AnsiString;
  function sub_007CCC28(A, B: AnsiString; Flag: Boolean): TV007CCC28;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TV007CCC28.dep_004C9D90: Integer; begin Result := 0; end;
function TV007CCC28.dep_004C9D70(I: Integer): TV007CCC28; begin Result := nil; end;
function TV007CCC28.dep_007C7DF4: AnsiString; begin end;
function TV007CCC28.dep_007C7DB8: AnsiString; begin end;
function TV007CCC28.sub_007CCC28(A, B: AnsiString; Flag: Boolean): TV007CCC28;
var I: Integer;
begin
  Result := nil;
  for I := 1 to dep_004C9D90 - 1 do
  begin
    if ((A = '') or dep_0040BE30(dep_004C9D70(I).dep_007C7DF4, A))
      and dep_0040BE30(dep_004C9D70(I).dep_007C7DB8, B) then
    begin
      Result := dep_004C9D70(I);
      Break;
    end;
    if Flag then
    begin
      Result := dep_004C9D70(I).sub_007CCC28(A, B, Flag);
      if Result <> nil then Break;
    end;
  end;
end;
end.
