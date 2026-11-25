unit GB0062A834;
interface
type
TW1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TObject;
end;
TV0062A834 = class(TObject)
  procedure dep_0062B5DC(V: TObject);
  procedure dep_0062B604(V: TObject);
  procedure dep_0062B620(V: TObject);
  procedure dep_0062B644(V: TObject);
  procedure dep_0062B660(V: TObject);
  procedure dep_0062B6B4;
  procedure dep_0062B6C0;
  function dep_0062B77C: Integer;
  function dep_0062B754(I: Integer): TW1;
  procedure sub_0062A834(const Name: AnsiString; Value: TObject);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
procedure TV0062A834.dep_0062B5DC(V: TObject); begin end;
procedure TV0062A834.dep_0062B604(V: TObject); begin end;
procedure TV0062A834.dep_0062B620(V: TObject); begin end;
procedure TV0062A834.dep_0062B644(V: TObject); begin end;
procedure TV0062A834.dep_0062B660(V: TObject); begin end;
procedure TV0062A834.dep_0062B6B4; begin end;
procedure TV0062A834.dep_0062B6C0; begin end;
function TV0062A834.dep_0062B77C: Integer; begin Result := 0; end;
function TV0062A834.dep_0062B754(I: Integer): TW1; begin Result := nil; end;
procedure TV0062A834.sub_0062A834(const Name: AnsiString; Value: TObject);
var I: Integer; S1, S2: AnsiString;
begin
  if dep_0040BE30(Name, 'Add') then dep_0062B5DC(Value)
  else if dep_0040BE30(Name, 'Remove') then dep_0062B604(Value)
  else if dep_0040BE30(Name, 'Delete') then dep_0062B620(Value)
  else if dep_0040BE30(Name, 'RemoveDestroy') then dep_0062B644(Value)
  else if dep_0040BE30(Name, 'DeleteDestroy') then dep_0062B660(Value)
  else if dep_0040BE30(Name, 'Clear') then dep_0062B6B4
  else if dep_0040BE30(Name, 'Clean') then dep_0062B6C0
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_0062B77C) then
      if dep_0040BE30(S1, 'Set') or dep_0040BE30(S1, 'Object') then
        dep_0062B754(I).F8 := Value;
  end;
end;
end.
