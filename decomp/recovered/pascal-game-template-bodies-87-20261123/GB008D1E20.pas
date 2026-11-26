unit GB008D1E20;
interface
type
IX = interface
  procedure M3; stdcall;
  procedure M4; stdcall;
  procedure M5; stdcall;
  procedure M6; stdcall;
  procedure M7; stdcall;
  procedure M8; stdcall;
  function M9(out D: Double): Integer; stdcall;
end;
TP = class(TObject)
  function dep_008D1C98: Double;
end;
TXVideoPlayer = class(TP)
  Pad0: array[0..$48-5] of Byte;
  F48: WideString;
  Pad1: array[0..$54-$4C-1] of Byte;
  F54: IX;
  function sub_008D1E20: Double;
end;
implementation
function TP.dep_008D1C98: Double; begin Result := 0; end;
function TXVideoPlayer.sub_008D1E20: Double;
begin
  dep_008D1C98;
  if (F48 <> '') and (F54 <> nil) then F54.M9(Result) else Result := 0;
end;
end.