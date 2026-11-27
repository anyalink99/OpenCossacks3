unit GB0050D674;
{$G+}
interface
uses GC0050D674;
function dep_0040ECEC(Year: Word): Boolean;
function sub_0050D674(const AYear, AMonth: Word): Word;
implementation
function dep_0040ECEC(Year: Word): Boolean; begin Result := False; end;
function sub_0050D674(const AYear, AMonth: Word): Word;
begin
  Result := dep_008F2808[(AMonth = 2) and dep_0040ECEC(AYear), AMonth];
end;
end.
