unit GB0054121C;
interface
type
TMsg = record Msg: Cardinal; end;
TP = class(TObject)
  procedure DefaultHandler(var Message);
end;
TOSWSpaceText = class(TP)
  procedure dep_005411DC(var Message);
  procedure DefaultHandler(var Message);
end;
var dep_00903034: Cardinal;
implementation
procedure TP.DefaultHandler(var Message); begin end;
procedure TOSWSpaceText.dep_005411DC(var Message); begin end;
procedure TOSWSpaceText.DefaultHandler(var Message);
begin
  if dep_00903034 = TMsg(Message).Msg then
    dep_005411DC(Message)
  else
    inherited DefaultHandler(Message);
end;
end.
