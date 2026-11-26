unit GB005A2340;
interface
type
TX = class(TObject)
  function sub_005A2340(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
var dep_009039CC: array[0..255] of AnsiString;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005A2340(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to 255 do
    if dep_0040BE30(S, dep_009039CC[I]) then begin
      Result := I;
      Break;
    end;
end;
end.
