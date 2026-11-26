unit GB006D8380;
interface
type
TXHighlightEffect = class(TObject)
  procedure dep_006D7FBC(var V: AnsiString);
  procedure sub_006D8380(const Name: AnsiString; var Value: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TXHighlightEffect.dep_006D7FBC(var V: AnsiString); begin end;
procedure TXHighlightEffect.sub_006D8380(const Name: AnsiString; var Value: AnsiString);
begin
  if dep_0040BE30(Name, 'MaterialName') then dep_006D7FBC(Value) else Value := '';
end;
end.