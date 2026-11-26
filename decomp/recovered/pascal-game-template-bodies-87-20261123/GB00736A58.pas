unit GB00736A58;
interface
type
TS = class(TObject)
  procedure dep_005B4620(var Buf; Count: Integer);
end;
TP = class(TObject)
  procedure dep_005B4D70(S: TS);
end;
TXLanClientInfo = class(TP)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Boolean;
  F1D: Boolean;
  procedure sub_00736A58(S: TS);
end;
implementation
procedure TS.dep_005B4620(var Buf; Count: Integer); begin end;
procedure TP.dep_005B4D70(S: TS); begin end;
procedure TXLanClientInfo.sub_00736A58(S: TS);
begin
  dep_005B4D70(S);
  S.dep_005B4620(F1C, 1);
  S.dep_005B4620(F1D, 1);
end;
end.