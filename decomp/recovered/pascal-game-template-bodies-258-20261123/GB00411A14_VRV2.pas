{$H+}
unit GB00411A14_VRV2;
interface
function dep_004087FC(P: PChar): PChar; stdcall;
function StrNextChar(const Str: PChar): PChar;
implementation
function dep_004087FC(P: PChar): PChar; stdcall; begin Result := nil; end;
function StrNextChar(const Str: PChar): PChar;
begin
  Result := dep_004087FC(Str);
end;
end.
