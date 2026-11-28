unit GB004033B8;
interface
var
  dep_008F2008: LongInt;
function dep_00401450(var lpPerformanceCount: Int64): LongBool; stdcall;
function dep_00401458: LongWord; stdcall;
procedure Randomize;
implementation
function dep_00401450(var lpPerformanceCount: Int64): LongBool; stdcall; begin Result := False; end;
function dep_00401458: LongWord; stdcall; begin Result := 0; end;
procedure Randomize;
var
  Counter: Int64;
begin
  if dep_00401450(Counter) then
    dep_008F2008 := Counter
  else
    dep_008F2008 := dep_00401458;
end;
end.
