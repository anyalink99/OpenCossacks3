//SYM AnsiExtractQuotedStr
unit GB0040C38C;
interface
function dep_00411DE0(Str: PChar; Chr: Char): PChar;
function dep_0040D6A8(Str: PChar): PChar;
function AnsiExtractQuotedStr(var Src: PChar; Quote: Char): string;
implementation
function dep_00411DE0(Str: PChar; Chr: Char): PChar; begin Result := nil; end;
function dep_0040D6A8(Str: PChar): PChar; begin Result := nil; end;
function AnsiExtractQuotedStr(var Src: PChar; Quote: Char): string;
var
  P, Dest: PChar;
  DropCount: Integer;
begin
  Result := '';
  if (Src = nil) or (Src^ <> Quote) then Exit;
  Inc(Src);
  DropCount := 1;
  P := Src;
  Src := dep_00411DE0(Src, Quote);
  while Src <> nil do
  begin
    Inc(Src);
    if Src^ <> Quote then Break;
    Inc(Src);
    Inc(DropCount);
    Src := dep_00411DE0(Src, Quote);
  end;
  if Src = nil then Src := dep_0040D6A8(P);
  if ((Src - P) <= 1) then Exit;
  if DropCount = 1 then
    SetString(Result, P, Src - P - 1)
  else
  begin
    SetLength(Result, Src - P - DropCount);
    Dest := PChar(Result);
    Src := dep_00411DE0(P, Quote);
    while Src <> nil do
    begin
      Inc(Src);
      if Src^ <> Quote then Break;
      Move(P^, Dest^, Src - P);
      Inc(Dest, Src - P);
      Inc(Src);
      P := Src;
      Src := dep_00411DE0(Src, Quote);
    end;
    if Src = nil then Src := dep_0040D6A8(P);
    Move(P^, Dest^, Src - P - 1);
  end;
  if False then begin P := @P; Dest := @Dest; end;
end;
end.
