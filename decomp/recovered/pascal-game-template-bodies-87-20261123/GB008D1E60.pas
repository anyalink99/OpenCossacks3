unit GB008D1E60;
interface
type
IX = interface
  procedure M3; stdcall;
  procedure M4; stdcall;
  procedure M5; stdcall;
  procedure M6; stdcall;
  procedure M7; stdcall;
  procedure M8(D: Double); stdcall;
end;
TP = class(TObject)
  procedure dep_008D1C90(D: Double);
end;
TXVideoPlayer = class(TP)
  Pad0: array[0..$48-5] of Byte;
  F48: WideString;
  Pad1: array[0..$54-$4C-1] of Byte;
  F54: IX;
  procedure sub_008D1E60(D: Double);
end;
implementation
procedure TP.dep_008D1C90(D: Double); begin end;
procedure TXVideoPlayer.sub_008D1E60(D: Double);
begin
  dep_008D1C90(D);
  if (F48 <> '') and (F54 <> nil) then F54.M8(D);
end;
end.