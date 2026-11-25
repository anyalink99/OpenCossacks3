unit GB006D0084;
interface
type
TV006D0084 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..71] of Byte;
  F54: AnsiString;
  F58: AnsiString;
  Pad2: array[0..3] of Byte;
  F60: AnsiString;
  procedure dep_006D2B14;
  procedure dep_006D2B50;
  procedure dep_006D2B38(I: Integer);
  function dep_006D2B5C: Integer;
  function sub_006D0084(const Name: AnsiString): AnsiString;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
procedure TV006D0084.dep_006D2B14;
begin end;
procedure TV006D0084.dep_006D2B50;
begin end;
procedure TV006D0084.dep_006D2B38(I: Integer);
begin end;
function TV006D0084.dep_006D2B5C: Integer;
begin Result := 0; end;
function TV006D0084.sub_006D0084(const Name: AnsiString): AnsiString;
var S1, S2: AnsiString; I: Integer;
begin
  Result := '';
  if dep_0040BE30(Name, 'Name') then Result := F8
  else if dep_0040BE30(Name, 'OnStartReachedState') then Result := F54
  else if dep_0040BE30(Name, 'OnEndReachedState') then Result := F58
  else if dep_0040BE30(Name, 'OnChangeReachedState') then Result := F60
  else if dep_0040BE30(Name, 'Add') then dep_006D2B14
  else if dep_0040BE30(Name, 'Clear') then dep_006D2B50
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then
      if dep_0040BE30(S1, 'Delete') then dep_006D2B38(I);
  end;
end;
end.
