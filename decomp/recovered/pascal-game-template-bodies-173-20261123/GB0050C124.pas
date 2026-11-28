unit GB0050C124;
interface
type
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
  procedure Changed(Sender: TObject); virtual;
end;
TX = class(TB)
  Pad0: array[0..$10C-5] of Byte;
  FNoiseSeed: Integer;
  procedure SetNoiseSeed(Value: Integer);
end;
implementation
procedure TB.V0; begin end; procedure TB.V1; begin end; procedure TB.V2; begin end; procedure TB.V3; begin end;
procedure TB.V4; begin end; procedure TB.V5; begin end; procedure TB.V6; begin end; procedure TB.V7; begin end;
procedure TB.V8; begin end; procedure TB.V9; begin end; procedure TB.V10; begin end; procedure TB.V11; begin end;
procedure TB.V12; begin end;
procedure TB.Changed(Sender: TObject); begin end;
procedure TX.SetNoiseSeed(Value: Integer);
var S: TObject;
begin
  S := Self;
  if TX(S).FNoiseSeed <> Value then
  begin
    TX(S).FNoiseSeed := Value;
    TX(S).Changed(TX(S));
  end;
end;
end.
