unit GB006CF0FC;
interface
type
TV006CF0FC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..71] of Byte;
  F54: AnsiString;
  F58: AnsiString;
  Pad2: array[0..3] of Byte;
  F60: AnsiString;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  procedure dep_006D2B14;
  procedure dep_006D2B50;
  procedure dep_006D2B38(I: Integer);
  function dep_006D2B5C: Integer;
  procedure sub_006CF0FC(const Name: AnsiString; Value: AnsiString);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
procedure TV006CF0FC.V0;
begin end;
procedure TV006CF0FC.V1;
begin end;
procedure TV006CF0FC.V2;
begin end;
procedure TV006CF0FC.V3(const P0: AnsiString);
begin end;
procedure TV006CF0FC.dep_006D2B14;
begin end;
procedure TV006CF0FC.dep_006D2B50;
begin end;
procedure TV006CF0FC.dep_006D2B38(I: Integer);
begin end;
function TV006CF0FC.dep_006D2B5C: Integer;
begin Result := 0; end;
procedure TV006CF0FC.sub_006CF0FC(const Name: AnsiString; Value: AnsiString);
var S1, S2: AnsiString; I: Integer;
begin
  if dep_0040BE30(Name, 'Name') then V3(Value)
  else if dep_0040BE30(Name, 'OnStartReachedState') then F54 := Value
  else if dep_0040BE30(Name, 'OnEndReachedState') then F58 := Value
  else if dep_0040BE30(Name, 'OnChangeReachedState') then F60 := Value
  else if dep_0040BE30(Name, 'Add') then dep_006D2B14
  else if dep_0040BE30(Name, 'Clear') then dep_006D2B50
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then
      if dep_0040BE30(S1, 'Delete') then dep_006D2B38(I);
  end;
end;
end.
