unit GB004F7BC8;
interface
type
TW = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(I: Integer); virtual;
  procedure V3; virtual;
  procedure V4(I: Integer); virtual;
end;
TO1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(W: TW); virtual;
end;
TP = class(TObject)
  procedure dep_0089D868(W: TW);
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: TO1;
  F14: TO1;
  F18: TO1;
  F1C: Integer;
  F20: Byte;
  procedure sub_004F7BC8(W: TW);
end;
implementation
procedure TW.V0; begin end;
procedure TW.V1; begin end;
procedure TW.V2(I: Integer); begin end;
procedure TW.V3; begin end;
procedure TW.V4(I: Integer); begin end;
procedure TO1.V0; begin end;
procedure TO1.V1; begin end;
procedure TO1.V2; begin end;
procedure TO1.V3; begin end;
procedure TO1.V4; begin end;
procedure TO1.V5; begin end;
procedure TO1.V6; begin end;
procedure TO1.V7; begin end;
procedure TO1.V8(W: TW); begin end;
procedure TP.dep_0089D868(W: TW); begin end;
procedure TX.sub_004F7BC8(W: TW);
begin
  dep_0089D868(W);
  W.V2(1);
  W.V4(FC);
  F10.V8(W);
  F14.V8(W);
  F18.V8(W);
  W.V2(F20);
end;
end.