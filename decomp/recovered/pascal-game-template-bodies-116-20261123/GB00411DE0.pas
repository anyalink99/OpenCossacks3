//SYM AnsiStrScan
unit GB00411DE0;
interface
type
  TMbcsByteType = (mbSingleByte, mbLeadByte, mbTrailByte);
function dep_0040D86C(const Str: PChar; Chr: Char): PChar;
function dep_00411804(Str: PChar; Index: Cardinal): TMbcsByteType;
function AnsiStrScan(Str: PChar; Chr: Char): PChar;
implementation
function dep_0040D86C(const Str: PChar; Chr: Char): PChar; begin Result := nil; end;
function dep_00411804(Str: PChar; Index: Cardinal): TMbcsByteType; begin Result := mbSingleByte; end;
function AnsiStrScan(Str: PChar; Chr: Char): PChar;
begin
  Result := dep_0040D86C(Str, Chr);
  while Result <> nil do
  begin
    case dep_00411804(Str, Integer(Result-Str)) of
      mbSingleByte: Exit;
      mbLeadByte: Inc(Result);
    end;
    Inc(Result);
    Result := dep_0040D86C(Result, Chr);
  end;
  if False then dep_0040D86C(@Result, #0);
end;
end.
