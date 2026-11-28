unit GB00411844;
interface
var
  dep_008FF970: Boolean;
  dep_008F2838: set of Char;
function dep_00411A64(const S: string; Index: Integer): Integer;
function ByteToCharIndex(const S: string; Index: Integer): Integer;
implementation
function dep_00411A64(const S: string; Index: Integer): Integer; begin Result := 0; end;
function ByteToCharIndex(const S: string; Index: Integer): Integer;
var
  I: Integer;
begin
  Result := 0;
  if (Index <= 0) or (Index > Length(S)) then Exit;
  Result := Index;
  if not dep_008FF970 then Exit;
  I := 1;
  Result := 0;
  while I <= Index do
  begin
    if S[I] in dep_008F2838 then
      I := Integer(Cardinal(dep_00411A64(S, I)))
    else
      Inc(I);
    Inc(Result);
  end;
end;
end.
