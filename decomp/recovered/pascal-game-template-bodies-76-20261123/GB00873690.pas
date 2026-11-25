unit GB00873690;
interface
type
TDayTable = array[1..12] of Word;
function SFEncodeDT(Year, Month, Day, Hour, Min, Sec, MSec: Word): Double; stdcall;
implementation
function SFEncodeDT(Year, Month, Day, Hour, Min, Sec, MSec: Word): Double; stdcall;
var Leap: Boolean; I: Integer; Date, Time: Double; DayTable: TDayTable; MonthDays: array[Boolean] of TDayTable; OK: Boolean;
begin
  Date := 0;
  MonthDays[True][1] := 31;
  MonthDays[False][1] := 31;
  MonthDays[True][2] := 29;
  MonthDays[False][2] := 28;
  MonthDays[True][3] := 31;
  MonthDays[False][3] := 31;
  MonthDays[True][4] := 30;
  MonthDays[False][4] := 30;
  MonthDays[True][5] := 31;
  MonthDays[False][5] := 31;
  MonthDays[True][6] := 30;
  MonthDays[False][6] := 30;
  MonthDays[True][7] := 31;
  MonthDays[False][7] := 31;
  MonthDays[True][8] := 31;
  MonthDays[False][8] := 31;
  MonthDays[True][9] := 30;
  MonthDays[False][9] := 30;
  MonthDays[True][10] := 31;
  MonthDays[False][10] := 31;
  MonthDays[True][11] := 30;
  MonthDays[False][11] := 30;
  MonthDays[True][12] := 31;
  MonthDays[False][12] := 31;
  Leap := (Year mod 4 = 0) and ((Year mod 100 <> 0) or (Year mod 400 = 0));
  OK := False;
  DayTable := MonthDays[Leap];
  if (Year >= 1) and (Year <= 9999) and (Month >= 1) and (Month <= 12) and
    (Day >= 1) and (Day <= DayTable[Month]) then begin
    for I := 1 to Month - 1 do
      Inc(Day, DayTable[I]);
    I := Year - 1;
    Date := I * 365 + I div 4 - I div 100 + I div 400 + Day - 693594;
    OK := True;
  end;
  if OK then begin
    OK := False;
    if (Hour < 24) and (Min < 60) and (Sec < 60) and (MSec < 1000) then begin
      Time := (Hour * 3600000 + Min * 60000 + Sec * 1000 + MSec) / 86400000;
      OK := True;
    end;
    if OK then
      Date := Date + Time;
  end;
  Result := Date;
end;
end.
