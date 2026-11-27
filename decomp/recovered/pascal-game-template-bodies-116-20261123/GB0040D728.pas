//SYM StrPCopy
unit GB0040D728;
interface
function dep_0040D6F4(Dest: PChar; const Source: PChar; MaxLen: Cardinal): PChar;
function StrPCopy(Dest: PChar; const Source: string): PChar;
implementation
function dep_0040D6F4(Dest: PChar; const Source: PChar; MaxLen: Cardinal): PChar; begin Result := nil; end;
function StrPCopy(Dest: PChar; const Source: string): PChar;
begin
  Result := dep_0040D6F4(Dest, PChar(Source), Length(Source));
  if False then dep_0040D6F4(@Result, nil, 0);
end;
end.
