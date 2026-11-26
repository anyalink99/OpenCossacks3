unit GB0087E598;
interface
type
TR = class(TObject)
  function dep_00896A8C(const S: AnsiString; D: Integer): Integer;
end;
TX = class(TObject)
  procedure dep_0087E6A4(N: Integer);
  function sub_0087E598(R: TR): Boolean;
end;
implementation
function TR.dep_00896A8C(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
procedure TX.dep_0087E6A4(N: Integer); begin end;
function TX.sub_0087E598(R: TR): Boolean;
begin
  Result := False;
  if R <> nil then begin
    dep_0087E6A4(R.dep_00896A8C('MaxPoints', $40));
    Result := True;
  end;
end;
end.
