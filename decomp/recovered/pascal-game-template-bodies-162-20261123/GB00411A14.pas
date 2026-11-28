unit GB00411A14;
interface
function dep_004087FC(P: PChar): PChar; stdcall;
function StrNextChar(const Str: PChar): PChar;
implementation
function dep_004087FC(P: PChar): PChar; stdcall; begin Result := nil; end;
function StrNextChar(const Str: PChar): PChar;
begin
  Result := dep_004087FC(Str);
  while False and (@Result = nil) do ;
end;
end.
