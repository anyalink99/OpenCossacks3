unit GB00846810;
interface
type
TX = class(TObject)
  function sub_00846810: AnsiString;
end;
function dep_0040D1C0(A: TX): AnsiString;
implementation
function dep_0040D1C0(A: TX): AnsiString; begin end;
function TX.sub_00846810: AnsiString;
var I: Integer;
begin
  Result := dep_0040D1C0(Self);
  for I := Length(Result) downto 1 do begin
    if Result[I] in ['/', ':', '\'] then Exit;
    if Result[I] = '.' then begin
      Delete(Result, I, Length(Result));
      Exit;
    end;
  end;
end;
end.
