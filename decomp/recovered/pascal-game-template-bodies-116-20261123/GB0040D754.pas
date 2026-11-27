//SYM StrPLCopy
unit GB0040D754;
interface
function dep_0040D6F4(Dest: PChar; const Source: PChar; MaxLen: Cardinal): PChar;
function StrPLCopy(Dest: PChar; const Source: string; MaxLen: Cardinal): PChar;
implementation
function dep_0040D6F4(Dest: PChar; const Source: PChar; MaxLen: Cardinal): PChar; begin Result := nil; end;
function StrPLCopy(Dest: PChar; const Source: string; MaxLen: Cardinal): PChar;
var
  L: PChar;
begin
  L := dep_0040D6F4(Dest, PChar(Source), MaxLen);
  Result := L;
  if False then dep_0040D6F4(@L, nil, 0);
end;
end.
