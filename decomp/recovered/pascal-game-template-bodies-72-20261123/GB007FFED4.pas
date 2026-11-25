unit GB007FFED4;
//sym=TS.sub_007FFED4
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
  Pad0: array[0..$174-5] of Byte;
  F174: Integer;
  function dep_007C7E58: AnsiString;
  function dep_007C7D48: AnsiString;
end;
TQ = class(TObject)
  procedure dep_004E9AF0(W: TW);
  procedure dep_00890980(W: TW);
end;
TB = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TQ;
  Pad1: array[0..$64-$48-1] of Byte;
  F64: Boolean;
  Pad2: array[0..$B0-$65-1] of Byte;
  FB0: Integer;
  FB4: Byte;
  Pad3: array[0..2] of Byte;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  FC4: TQ;
  FC8: TQ;
  FCC: TObject;
end;
TA = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: AnsiString;
end;
TS = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TA;
  F14: TB;
  F18: Boolean;
  F19: Boolean;
  F1A: Boolean;
  procedure dep_004CC950(W: TW);
  procedure sub_007FFED4(W: TW);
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
procedure TS.sub_007FFED4(W: TW);
begin
  dep_004CC950(W);
  W.dep_0042C238(0);
  if F10 <> nil then W.dep_0042DA78(F10.F3C)
  else W.dep_0042DA78('');
  if (F14.FCC <> nil) and (F14.FCC is TC007C3160) then
  begin
    W.dep_0042C238(TC007C3160(F14.FCC).F174);
    W.dep_0042DA78(TC007C3160(F14.FCC).dep_007C7E58);
    W.dep_0042DA78(TC007C3160(F14.FCC).dep_007C7D48);
  end
  else
  begin
    W.dep_0042C238(0);
    W.dep_0042DA78('');
    W.dep_0042DA78('');
  end;
  W.dep_0042C238(F14.FB0);
  W.dep_0042C108(F14.FC0);
  W.dep_0042C108(F14.FBC);
  W.dep_0042C108(F14.FB8);
  F14.FC4.dep_004E9AF0(W);
  F14.FC8.dep_004E9AF0(W);
  W.dep_0042C238(F14.FB4);
  F14.F44.dep_00890980(W);
  W.dep_0042BA14(F14.F64);
  W.dep_0042BA14(F18);
  W.dep_0042BA14(F19);
  W.dep_0042BA14(F1A);
end;
end.
