unit XWideTable;
{ Source revision of GB005DEA50 (game-template-bodies-133-20261123): the real unit XWideTable and its class
  TXWideStack (VMT 0x5DE7BC, size 8, parent TObject, InitTable: one dynamic array at 4). The field type is the
  source of the unit's anonymous dynamic-array TypeInfo `.2` (0x5DE74C, element TXWideStackItem 0x5DE71C). }

interface

type
  TXWideStackItem = record
    Name: AnsiString;
    Value: WideString;
  end;

  TXWideStack = class(TObject)
    F4: array of TXWideStackItem;     { 04 }
    function dep_005DE9A4(const Name: AnsiString): Integer;
    procedure sub_005DEA50(const Name: AnsiString; const Value: WideString);
  end;

implementation

function TXWideStack.dep_005DE9A4(const Name: AnsiString): Integer; begin Result := 0; end;

procedure TXWideStack.sub_005DEA50(const Name: AnsiString; const Value: WideString);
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
