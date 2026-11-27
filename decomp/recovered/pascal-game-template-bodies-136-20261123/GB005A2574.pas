unit GB005A2574;
interface
function dep_0040BF44(const Str1, Str2: PChar; MaxLen: Cardinal): Integer;
function sub_005A2574(var S: AnsiString; const P: AnsiString): Boolean;
implementation
function dep_0040BF44(const Str1, Str2: PChar; MaxLen: Cardinal): Integer; begin Result := 0; end;
function sub_005A2574(var S: AnsiString; const P: AnsiString): Boolean;
var T: AnsiString;
begin
    Result := False;
    if Length(S) >= Length(P) then
      if dep_0040BF44(PChar(S), PChar(P), Length(P)) = 0 then
        if (Length(P) = Length(S)) or (S[Length(P) + 1] = '+') then
        begin
          Result := True;
          Delete(S, 1, Length(P));
        end;
end;
end.
