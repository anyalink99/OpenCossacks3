unit GB0087FF38;
//sym=TS.sub_0087FF38
//keep_classes=["TC007C3160"]
interface
type
TW = class(TObject)
  procedure dep_0042C238(V: Integer);
  procedure dep_0042DA78(const S: AnsiString);
  procedure dep_0042C108(V: Single);
  procedure dep_0042BA14(V: Boolean);
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$174-$A1-1] of Byte;
  F174: Integer;
  function dep_007C7E58: AnsiString;
  function dep_007C7D48: AnsiString;
end;
TQ = class(TObject)
  procedure dep_004E9AF0(W: TW);
  procedure dep_00890980(W: TW);
end;
TA = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: AnsiString;
end;
TS = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TA;
  F14: TQ;
  F18: TObject;
  F1C: TQ;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: TQ;
  F34: TQ;
  F38: TQ;
  F3C: Boolean;
  F3D: Boolean;
  F3E: Boolean;
  F3F: Boolean;
  Pad1: array[0..7] of Byte;
  F48: Byte;
  F49: Byte;
  Pad2: array[0..1] of Byte;
  F4C: AnsiString;
  procedure dep_004CC950(W: TW);
  procedure sub_0087FF38(W: TW);
end;
implementation
procedure TW.dep_0042C238(V: Integer); begin end;
procedure TW.dep_0042DA78(const S: AnsiString); begin end;
procedure TW.dep_0042C108(V: Single); begin end;
procedure TW.dep_0042BA14(V: Boolean); begin end;
function TC007C3160.dep_007C7E58: AnsiString; begin Result := ''; end;
function TC007C3160.dep_007C7D48: AnsiString; begin Result := ''; end;
procedure TQ.dep_004E9AF0(W: TW); begin end;
procedure TQ.dep_00890980(W: TW); begin end;
procedure TS.dep_004CC950(W: TW); begin end;
procedure TS.sub_0087FF38(W: TW);
begin
  dep_004CC950(W);
  W.dep_0042C238(0);
  if F10 <> nil then W.dep_0042DA78(F10.F48)
  else W.dep_0042DA78('');
  if (F18 <> nil) and (F18 is TC007C3160) then
  begin
    W.dep_0042BA14(not TC007C3160(F18).FA0);
    W.dep_0042C238(TC007C3160(F18).F174);
    W.dep_0042DA78(TC007C3160(F18).dep_007C7D48);
    W.dep_0042DA78(TC007C3160(F18).dep_007C7E58);
  end
  else
  begin
    W.dep_0042BA14(False);
    W.dep_0042C238(0);
    W.dep_0042DA78('');
    W.dep_0042DA78('');
  end;
  F14.dep_00890980(W);
  F1C.dep_00890980(W);
  W.dep_0042C108(F20);
  W.dep_0042C108(F24);
  W.dep_0042C108(F28);
  W.dep_0042C108(F2C);
  F30.dep_004E9AF0(W);
  F34.dep_004E9AF0(W);
  F38.dep_004E9AF0(W);
  W.dep_0042BA14(F3C);
  W.dep_0042BA14(F3D);
  W.dep_0042BA14(F3E);
  W.dep_0042BA14(F3F);
  W.dep_0042DA78(F4C);
  W.dep_0042C238(F48);
  W.dep_0042C238(F49);
end;
end.
