unit GB005DEA50;
interface
type
TXWideStackItem = record Name: AnsiString; Value: WideString; end;
TX = class(TObject)
  F4: array of TXWideStackItem;
  function dep_005DE9A4(const Name: AnsiString): Integer;
  procedure sub_005DEA50(const Name: AnsiString; const Value: WideString);
end;
implementation
function TX.dep_005DE9A4(const Name: AnsiString): Integer; begin Result := 0; end;
procedure TX.sub_005DEA50(const Name: AnsiString; const Value: WideString);
var I: Integer;
begin
  if Length(Name) > 0 then
  begin
    I := dep_005DE9A4(Name);
    if I >= 0 then
      F4[I].Value := Value
    else
    begin
      SetLength(F4, High(F4) + 2);
      F4[High(F4)].Name := Name;
      F4[High(F4)].Value := Value;
    end;
  end
  else
  begin
    SetLength(F4, High(F4) + 2);
    F4[High(F4)].Name := Name;
    F4[High(F4)].Value := Value;
  end;
end;
end.
