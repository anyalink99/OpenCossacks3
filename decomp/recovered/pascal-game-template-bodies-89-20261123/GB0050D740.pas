unit GB0050D740;
interface
procedure dep_0040EC90(const DateTime: TDateTime; var Hour, Min, Sec, MSec: Word);
function sub_0050D740(D: TDateTime): Word;
implementation
procedure dep_0040EC90(const DateTime: TDateTime; var Hour, Min, Sec, MSec: Word); begin end;
function sub_0050D740(D: TDateTime): Word;
var M, H, S, MS: Word;
begin
  dep_0040EC90(D, H, M, S, MS);
  Result := M;
end;
end.
