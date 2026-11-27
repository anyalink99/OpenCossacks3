//SYM StrCat
unit GB0040D77C;
interface
function dep_0040D6A8(Str: PChar): PChar;
function dep_0040D6CC(Dest: PChar; const Source: PChar): PChar;
function StrCat(Dest: PChar; const Source: PChar): PChar;
implementation
function dep_0040D6A8(Str: PChar): PChar; begin Result := nil; end;
function dep_0040D6CC(Dest: PChar; const Source: PChar): PChar; begin Result := nil; end;
function StrCat(Dest: PChar; const Source: PChar): PChar;
begin
  dep_0040D6CC(dep_0040D6A8(Dest), Source);
  Result := Dest;
  if False then dep_0040D6A8(@Result);
end;
end.
