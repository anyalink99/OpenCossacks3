unit GB0057A098;
interface
type
TWMSize = record
  Msg: Cardinal;
  SizeType: Integer;
  Width: Word;
  Height: Word;
  Result: Longint;
end;
TG = class(TObject)
  procedure dep_004D1310(W: Integer; H: Integer);
end;
TP = class(TObject)
  procedure dep_00490910(var Message: TWMSize);
end;
TOSWSceneViewer = class(TP)
  Pad0: array[0..$208-5] of Byte;
  F208: TG;
  procedure WMSize(var Message: TWMSize);
end;
implementation
procedure TG.dep_004D1310(W: Integer; H: Integer); begin end;
procedure TP.dep_00490910(var Message: TWMSize); begin end;
procedure TOSWSceneViewer.WMSize(var Message: TWMSize);
begin
  dep_00490910(Message);
  F208.dep_004D1310(Message.Width, Message.Height);
end;
end.