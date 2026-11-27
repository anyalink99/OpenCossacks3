unit GB008916C4;
interface
type
TST = record
  wYear, wMonth, wDayOfWeek, wDay, wHour, wMinute, wSecond, wMilliseconds: Word;
end;
var dep_00905300: Double; dep_00905308, dep_0090530C, dep_00905310, dep_00905314: Integer;
var GB: Double absolute dep_00905308; GC: Double absolute dep_00905310;
procedure dep_00408294(var ST: TST); stdcall;
function sub_008916C4: Double;
implementation
procedure dep_00408294(var ST: TST); stdcall; begin end;
function sub_008916C4: Double;
var ST: TST;
begin
  dep_00408294(ST);
  Result := (ST.wHour * 3600000 + ST.wMinute * 60000 + ST.wSecond * 1000 + ST.wMilliseconds) - dep_00905300;
  if Result - GB = 0 then begin
    Result := Result + GC;
    GC := GC + 0.1;
  end else begin
    GB := Result;
    GC := 0.1;
  end;

end;
initialization
  dep_0090530C := 0; dep_00905314 := 0;
end.
