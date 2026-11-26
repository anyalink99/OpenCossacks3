unit GB0050D824;
interface
procedure dep_0040EF78(const D: Double; var Y, M, Dd: Word);
procedure dep_0040EC90(const D: Double; var H, Mi, S, MS: Word);
procedure sub_0050D824(const AValue: Double; out AYear, AMonth, ADay, AHour, AMinute, ASecond, AMilliSecond: Word);
implementation
procedure dep_0040EF78(const D: Double; var Y, M, Dd: Word); begin end;
procedure dep_0040EC90(const D: Double; var H, Mi, S, MS: Word); begin end;
procedure sub_0050D824(const AValue: Double; out AYear, AMonth, ADay, AHour, AMinute, ASecond, AMilliSecond: Word);
begin
  dep_0040EF78(AValue, AYear, AMonth, ADay);
  dep_0040EC90(AValue, AHour, AMinute, ASecond, AMilliSecond);
end;
end.
