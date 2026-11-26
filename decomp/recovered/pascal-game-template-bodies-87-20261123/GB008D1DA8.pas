unit GB008D1DA8;
interface
type
TNotifyEvent = procedure(Sender: TObject) of object;
TB = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  function V13: Double; virtual;
  function V14: Double; virtual;
end;
TXVideoPlayer = class(TB)
  Pad0: array[0..$60-5] of Byte;
  F60: TNotifyEvent;
  procedure dep_008D1C6C;
  procedure sub_008D1DA8;
end;
implementation
procedure TB.V0; begin end;
procedure TB.V1; begin end;
procedure TB.V2; begin end;
procedure TB.V3; begin end;
procedure TB.V4; begin end;
procedure TB.V5; begin end;
procedure TB.V6; begin end;
procedure TB.V7; begin end;
procedure TB.V8; begin end;
procedure TB.V9; begin end;
procedure TB.V10; begin end;
procedure TB.V11; begin end;
procedure TB.V12; begin end;
function TB.V13: Double; begin Result := 0; end;
function TB.V14: Double; begin Result := 0; end;
procedure TXVideoPlayer.dep_008D1C6C; begin end;
procedure TXVideoPlayer.sub_008D1DA8;
begin
  dep_008D1C6C;
  if (V14 >= V13) and Assigned(F60) then F60(Self);
end;
end.