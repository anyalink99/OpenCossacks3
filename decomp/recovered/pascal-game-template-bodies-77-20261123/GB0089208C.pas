unit GB0089208C;
{$G+}
interface
uses GC0089208C;
function sub_0089208C: AnsiString;
function dep_0040D1C0(const S: AnsiString): AnsiString;
var dep_008FB288: AnsiString;
implementation
function dep_0040D1C0(const S: AnsiString): AnsiString; begin end;
function sub_0089208C: AnsiString;
var I: Integer;
  C: Char;
begin
  if dep_008FB288 = '' then
  begin
    if dep_00900034 <> nil then
    begin
      dep_008FB288 := dep_0040D1C0(dep_00900034.dep_0047CF44);
      for I := Length(dep_008FB288) downto 1 do
      begin
        C := dep_008FB288[I];
        case C of
          '/', ':', '\': Exit;
        end;
        if C = '.' then
        begin
          Delete(dep_008FB288, I, Length(dep_008FB288));
          Break;
        end;
      end;
      dep_008FB288 := dep_008FB288 + '.ini';
    end
    else
      dep_008FB288 := 'cossacks.ini';
  end;
  Result := dep_008FB288;
end;
end.
