unit GB0050D6D0;
interface
function sub_0050D6D0(const D: TDateTime): Word;
procedure dep_0040EF78(const DateTime: TDateTime; var Year, Month, Day: Word);
implementation
procedure dep_0040EF78(const DateTime: TDateTime; var Year, Month, Day: Word); begin end;
function sub_0050D6D0(const D: TDateTime): Word;
var M, Y, Dd: Word;
begin
  dep_0040EF78(D, Y, M, Dd);
  Result := M;
end;
end.
