unit GB0050D854;
//! TryEncodeDateTime @TryEncodeDateTime
interface
function dep_0040ED28(const Year, Month, Day: Word; out Date: TDateTime): Boolean;
function dep_0040EBE0(const Hour, Min, Sec, MSec: Word; out Time: TDateTime): Boolean;
function TryEncodeDateTime(const AYear, AMonth, ADay, AHour, AMinute, ASecond,
  AMilliSecond: Word; out AValue: TDateTime): Boolean;
implementation
function dep_0040ED28(const Year, Month, Day: Word; out Date: TDateTime): Boolean; begin Result := False; end;
function dep_0040EBE0(const Hour, Min, Sec, MSec: Word; out Time: TDateTime): Boolean; begin Result := False; end;
function TryEncodeDateTime(const AYear, AMonth, ADay, AHour, AMinute, ASecond,
  AMilliSecond: Word; out AValue: TDateTime): Boolean;
var
  LTime: TDateTime;
begin
  Result := dep_0040ED28(AYear, AMonth, ADay, AValue);
  if Result then
  begin
    Result := dep_0040EBE0(AHour, AMinute, ASecond, AMilliSecond, LTime);
    if Result then
      AValue := AValue + LTime;
  end;
end;
end.
