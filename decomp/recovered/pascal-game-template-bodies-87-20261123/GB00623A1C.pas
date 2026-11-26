unit GB00623A1C;
interface
type
TP = class(TObject)
  procedure dep_00620C94(const Name: AnsiString; var Value: AnsiString);
end;
TXThrowBehaviour = class(TP)
  Pad0: array[0..$68-5] of Byte;
  F68: AnsiString;
  F6C: AnsiString;
  procedure sub_00623A1C(const Name: AnsiString; var Value: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TP.dep_00620C94(const Name: AnsiString; var Value: AnsiString); begin end;
procedure TXThrowBehaviour.sub_00623A1C(const Name: AnsiString; var Value: AnsiString);
begin
  if dep_0040BE30(Name, 'OnTerrainCollideEvent') then Value := F68
  else if dep_0040BE30(Name, 'OnStopEvent') then Value := F6C
  else dep_00620C94(Name, Value);
end;
end.