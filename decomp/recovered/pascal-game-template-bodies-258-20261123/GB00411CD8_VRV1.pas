{$H+,I-,R-,O+,W-}
unit GB00411CD8_VRV1;
interface
uses Windows, SysUtils;
function dep_0040810C(Locale: LCID; dwCmpFlags: DWORD; lpString1: PChar;
  cchCount1: Integer; lpString2: PChar; cchCount2: Integer): Integer; stdcall;
function dep_0040D690(const Str: PChar): Cardinal;
function dep_0040D88C(const Str1, Str2: PChar): PChar;
function dep_00411804(Str: PChar; Index: Cardinal): TMbcsByteType;
function AnsiStrPos(Str, SubStr: PChar): PChar;
implementation
function dep_0040810C(Locale: LCID; dwCmpFlags: DWORD; lpString1: PChar;
  cchCount1: Integer; lpString2: PChar; cchCount2: Integer): Integer; stdcall;
begin
end;
function dep_0040D690(const Str: PChar): Cardinal;
begin
end;
function dep_0040D88C(const Str1, Str2: PChar): PChar;
begin
end;
function dep_00411804(Str: PChar; Index: Cardinal): TMbcsByteType;
begin
end;
function AnsiStrPos(Str, SubStr: PChar): PChar;
var
  L1, L2: Cardinal;
  ByteType : TMbcsByteType;
begin
  Result := nil;
  if (Str = nil) or (Str^ = #0) or (SubStr = nil) or (SubStr^ = #0) then Exit;
  L1 := dep_0040D690(Str);
  L2 := dep_0040D690(SubStr);
  Result := dep_0040D88C(Str, SubStr);
  while (Result <> nil) and ((L1 - Cardinal(Result - Str)) >= L2) do
  begin
    ByteType := dep_00411804(Str, Integer(Result-Str));
    if (ByteType <> mbTrailByte) and
      (dep_0040810C(LOCALE_USER_DEFAULT, 0, Result, L2, SubStr, L2) = 2) then Exit;
    if (ByteType = mbLeadByte) then Inc(Result);
    Inc(Result);
    Result := dep_0040D88C(Result, SubStr);
  end;
  Result := nil;
end;
end.
