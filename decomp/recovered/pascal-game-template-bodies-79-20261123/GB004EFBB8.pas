unit GB004EFBB8;
interface
type
TP004EFBB8 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TP004EFBB8); virtual;
end;
TC004E8A78 = class(TP004EFBB8)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TP004EFBB8;
  F1C: TP004EFBB8;
  F20: Byte;
  Pad1: array[0..$24-$21-1] of Byte;
  F24: Integer;
  F28: Integer;
  Pad2: array[0..$30-$2C-1] of Byte;
  F30: TP004EFBB8;
  Pad3: array[0..$38-$34-1] of Byte;
  F38: Integer;
  F3C: Integer;
  F40: Byte;
  F41: Byte;
  Pad4: array[0..$48-$42-1] of Byte;
  F48: Byte;
  F49: Byte;
  function dep_004EF108: TP004EFBB8;
  function dep_004EF158: TP004EFBB8;
  function dep_004EF398: TP004EFBB8;
  procedure dep_004EF2C0(V: Integer);
  procedure dep_004EF1F0(V: Integer);
end;
TV004EFBB8 = class(TC004E8A78)
  procedure Assign(Source: TP004EFBB8); override;
end;
procedure dep_0089151C(var O);
implementation
procedure TP004EFBB8.V0; begin end;
procedure TP004EFBB8.V1; begin end;
procedure TP004EFBB8.Assign(Source: TP004EFBB8); begin end;
function TC004E8A78.dep_004EF108: TP004EFBB8; begin Result := nil; end;
function TC004E8A78.dep_004EF158: TP004EFBB8; begin Result := nil; end;
function TC004E8A78.dep_004EF398: TP004EFBB8; begin Result := nil; end;
procedure TC004E8A78.dep_004EF2C0(V: Integer); begin end;
procedure TC004E8A78.dep_004EF1F0(V: Integer); begin end;
procedure dep_0089151C(var O); begin end;
procedure TV004EFBB8.Assign(Source: TP004EFBB8);
begin
  if (Source <> nil) and (Source is TC004E8A78) then
  begin
    if TC004E8A78(Source).F1C <> nil then
      dep_004EF108.Assign(TC004E8A78(Source).dep_004EF108)
    else
      dep_0089151C(F1C);
    F18.Assign(TC004E8A78(Source).F18);
    F20 := TC004E8A78(Source).F20;
    F40 := TC004E8A78(Source).F40;
    if TC004E8A78(Source).F30 <> nil then
      dep_004EF158.Assign(TC004E8A78(Source).F30)
    else
      dep_0089151C(F30);
    F41 := TC004E8A78(Source).F41;
    F38 := TC004E8A78(Source).F38;
    dep_004EF2C0(TC004E8A78(Source).F3C);
    dep_004EF398.Assign(TC004E8A78(Source).dep_004EF398);
    F48 := TC004E8A78(Source).F48;
    F49 := TC004E8A78(Source).F49;
    F24 := TC004E8A78(Source).F24;
    dep_004EF1F0(TC004E8A78(Source).F28);
  end
  else
    inherited Assign(Source);
end;
end.
