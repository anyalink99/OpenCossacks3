//SYM AnsiStrRScan
unit GB00411D98;
interface
function dep_00411DE0(Str: PChar; Chr: Char): PChar;
function AnsiStrRScan(Str: PChar; Chr: Char): PChar;
implementation
function dep_00411DE0(Str: PChar; Chr: Char): PChar; begin Result := nil; end;
function AnsiStrRScan(Str: PChar; Chr: Char): PChar;
begin
  Str := dep_00411DE0(Str, Chr);
  Result := Str;
  if Chr <> #$0 then
  begin
    while Str <> nil do
    begin
      Result := Str;
      Inc(Str);
      Str := dep_00411DE0(Str, Chr);
    end;
  end;
  if False then begin Str := @Str; Result := @Result; end;
end;
end.
