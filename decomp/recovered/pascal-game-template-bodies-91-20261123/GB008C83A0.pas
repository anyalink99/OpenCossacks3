unit GB008C83A0;
{$G+}
interface
uses GC008C83A0;
type
TStr = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  function V1C: AnsiString; virtual;
end;
TItem = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..$14-$C-1] of Byte;
  F14: AnsiString;
  F18: Boolean;
  Pad2: array[0..$20-$19-1] of Byte;
  F20: TStr;
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  function V24: Boolean; virtual;
  function dep_00864888: Boolean;
end;
TMemo = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C(const S: AnsiString); virtual;
end;
TForm2 = class(TObject)
  Pad0: array[0..$244-5] of Byte;
  F244: TMemo;
end;
TCur = class(TObject)
  F4: TItem;
  F8: TForm2;
end;
TCaption = type AnsiString;
TCtl = class(TObject)
  function dep_0048BB34: TCaption;
end;
TAIXEditor = class(TObject)
  Pad0: array[0..$494-5] of Byte;
  F494: TCtl;
  Pad1: array[0..$500-$498-1] of Byte;
  F500: Boolean;
  Pad2: array[0..2] of Byte;
  F504: TObject;
  function dep_008C70D8: TCur;
  procedure dep_008C3EF0;
  procedure EditUsedFileNameChange(Sender: TObject);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure TStr.V00; begin end;
procedure TStr.V04; begin end;
procedure TStr.V08; begin end;
procedure TStr.V0C; begin end;
procedure TStr.V10; begin end;
procedure TStr.V14; begin end;
procedure TStr.V18; begin end;
function TStr.V1C: AnsiString; begin Result := ''; end;
procedure TItem.V00; begin end;
procedure TItem.V04; begin end;
procedure TItem.V08; begin end;
procedure TItem.V0C; begin end;
procedure TItem.V10; begin end;
procedure TItem.V14; begin end;
procedure TItem.V18; begin end;
procedure TItem.V1C; begin end;
procedure TItem.V20; begin end;
function TItem.V24: Boolean; begin Result := False; end;
function TItem.dep_00864888: Boolean; begin Result := False; end;
procedure TMemo.V00; begin end;
procedure TMemo.V04; begin end;
procedure TMemo.V08; begin end;
procedure TMemo.V0C; begin end;
procedure TMemo.V10; begin end;
procedure TMemo.V14; begin end;
procedure TMemo.V18; begin end;
procedure TMemo.V1C; begin end;
procedure TMemo.V20; begin end;
procedure TMemo.V24; begin end;
procedure TMemo.V28; begin end;
procedure TMemo.V2C(const S: AnsiString); begin end;
function TCtl.dep_0048BB34: TCaption; begin Result := ''; end;
function TAIXEditor.dep_008C70D8: TCur; begin Result := nil; end;
procedure TAIXEditor.dep_008C3EF0; begin end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TAIXEditor.EditUsedFileNameChange(Sender: TObject);
begin
  if (F504 <> nil) and (dep_008C70D8 <> nil) then
  begin
    dep_008C70D8.F4.F14 := F494.dep_0048BB34;
    dep_008C70D8.F4.F18 := True;
    if dep_008C70D8.F4.dep_00864888 then
      if dep_004C3618(dep_008C70D8.F4.F14) then
        if dep_00900034.dep_0047CA14(PChar('Try to load from ' + dep_008C70D8.F4.F14 + ' to state ' + dep_008C70D8.F4.F8 + ' ?'), 'Used source file', 4) = 6 then
          if dep_008C70D8.F4.V24 then
          begin
            dep_008C70D8.F8.F244.V2C(dep_008C70D8.F4.F20.V1C);
            dep_008C70D8.F4.F18 := False;
          end;
    F500 := True;
    dep_008C3EF0;
  end;
end;
end.
