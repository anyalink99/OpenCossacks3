unit GB008D21A8;
interface
type
IV = interface(IUnknown)
  procedure M3; stdcall;
  procedure M4; stdcall;
  procedure M5; stdcall;
  procedure M6; stdcall;
  procedure M7; stdcall;
  procedure M8; stdcall;
end;
TXVideoPlayer = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Byte;
  Pad1: array[0..6] of Byte;
  F48: WideString;
  Pad2: array[0..3] of Byte;
  F50: IV;
  procedure dep_008D1D10;
  procedure M20;
end;
implementation
procedure TXVideoPlayer.dep_008D1D10; begin end;
procedure TXVideoPlayer.M20;
begin
  if (F40 <> 1) and (F48 <> '') and (F50 <> nil) then begin
    dep_008D1D10;
    F50.M8;
  end;
end;
end.
