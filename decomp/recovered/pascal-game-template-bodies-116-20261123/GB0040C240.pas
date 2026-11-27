//SIZE 332
//SYM AnsiQuotedStr
unit GB0040C240;
interface
function dep_00411DE0(Str: PChar; Chr: Char): PChar;
function dep_0040D6A8(Str: PChar): PChar;
function AnsiQuotedStr(const S: string; Quote: Char): string;
implementation
function dep_00411DE0(Str: PChar; Chr: Char): PChar; begin Result := nil; end;
function dep_0040D6A8(Str: PChar): PChar; begin Result := nil; end;
function AnsiQuotedStr(const S: string; Quote: Char): string;
var
  P, Src, Dest: PChar;
  AddCount: Integer;
begin
  AddCount := 0;
  P := dep_00411DE0(PChar(S), Quote);
  while P <> nil do
  begin
    Inc(P);
    Inc(AddCount);
    P := dep_00411DE0(P, Quote);
  end;
  if AddCount = 0 then
  begin
    Result := Quote + S + Quote;
    Exit;
  end;
  SetLength(Result, Length(S) + AddCount + 2);
  Dest := Pointer(Result);
  Dest^ := Quote;
  Inc(Dest);
  Src := Pointer(S);
  P := dep_00411DE0(Src, Quote);
  repeat
    Inc(P);
    Move(Src^, Dest^, P - Src);
    Inc(Dest, P - Src);
    Dest^ := Quote;
    Inc(Dest);
    Src := P;
    P := dep_00411DE0(Src, Quote);
  until P = nil;
  P := dep_0040D6A8(Src);
  Move(Src^, Dest^, P - Src);
  Inc(Dest, P - Src);
  Dest^ := Quote;
  if False then begin P := @S; P := @Result; P := @P; P := @Src; P := @Dest; end;
end;
end.
