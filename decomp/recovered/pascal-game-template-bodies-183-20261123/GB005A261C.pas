unit GB005A261C;
interface
type
TOpt = 0..7;
TOpts = set of TOpt;
TX = class(TObject)
  function sub_005A261C(S: string; var Opts: TOpts; var Key: Byte): Boolean;
end;
var
  dep_009039CC: array[0..255] of string;
function dep_0040BCEC(const S: string): string;
function dep_005A2574(var S: string; const Name: string): Boolean;
implementation
function dep_0040BCEC(const S: string): string; begin Result := ''; end;
function dep_005A2574(var S: string; const Name: string): Boolean; begin Result := False; end;
function TX.sub_005A261C(S: string; var Opts: TOpts; var Key: Byte): Boolean;
var
  I, Found: Word;
begin
  Key := 0;
  Opts := [];
  Result := False;
  S := dep_0040BCEC(S);
  repeat
    Found := 0;
    for I := 0 to 255 do
      if dep_005A2574(S, dep_009039CC[I]) then
      begin
        Found := I;
        Break;
      end;
    case Found of
      16: Opts := Opts + [0];
      17: Opts := Opts + [2];
      18: Opts := Opts + [1];
      1: Opts := Opts + [3];
      2: Opts := Opts + [4];
      4: Opts := Opts + [5];
    else
      Break;
    end;
    if Length(S) <= 1 then Break;
    if S[1] <> '+' then Exit;
    Delete(S, 1, 1);
  until False;
  Result := True;
  if Found <> 0 then Key := Found;
end;
end.
