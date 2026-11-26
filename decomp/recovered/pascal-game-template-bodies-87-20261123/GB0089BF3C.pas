unit GB0089BF3C;
interface
type
TX = class(TObject)
  function M(const S: AnsiString; var V: LongWord): Boolean;
end;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer;
implementation
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TX.M(const S: AnsiString; var V: LongWord): Boolean;
var X: Integer;
begin
  if S = '0' then begin
    Result := True;
    V := 0;
  end else begin
    X := dep_0040C9B4(S, 0);
    Result := X <> 0;
    if Result then V := X;
  end;
end;
end.
