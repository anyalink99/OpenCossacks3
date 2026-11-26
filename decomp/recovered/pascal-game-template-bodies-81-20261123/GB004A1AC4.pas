unit GB004A1AC4;
//SYM sub_004A1AC4
interface
procedure dep_0040A340(var Buf);
function sub_004A1AC4: Integer;
implementation
procedure dep_0040A340(var Buf); begin end;
function sub_004A1AC4: Integer;
var Buf: array[0..$FFFF] of Byte; Max, Run, I: Integer;
begin
  dep_0040A340(Buf);
  Max := 0;
  Run := 0;
  for I := 0 to $7FFF do
    if Buf[I] = 0 then
      Inc(Run)
    else begin
      if Run > Max then
        Max := Run;
      Run := 0;
    end;
  Max := Max * $10000;
  if (Max div 1024) div 1024 > 1 then
    Result := $100000
  else
    Result := Max;
end;
end.
