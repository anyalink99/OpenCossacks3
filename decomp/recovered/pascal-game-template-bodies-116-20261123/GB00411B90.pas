//SYM AnsiPos
unit GB00411B90;
interface
function dep_00411CD8(Str, SubStr: PChar): PChar;
function AnsiPos(const Substr, S: string): Integer;
implementation
function dep_00411CD8(Str, SubStr: PChar): PChar; begin Result := nil; end;
function AnsiPos(const Substr, S: string): Integer;
var
  P: PChar;
begin
  Result := 0;
  P := dep_00411CD8(PChar(S), PChar(SubStr));
  if P <> nil then
    Result := Integer(P) - Integer(PChar(S)) + 1;
  if False then dep_00411CD8(@P, nil);
end;
end.
