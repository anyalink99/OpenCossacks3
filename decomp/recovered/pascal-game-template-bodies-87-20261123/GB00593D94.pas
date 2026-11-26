unit GB00593D94;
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
  procedure V13; virtual;
end;
TOSWProcTextureNoise = class(TB)
  Pad0: array[0..$38-5] of Byte;
  F38: Single;
  procedure SetNoiseSharpness(Value: Single);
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
procedure TB.V13; begin end;
procedure TOSWProcTextureNoise.SetNoiseSharpness(Value: Single);
begin
  if Value <> F38 then begin
    F38 := Value;
    if F38 > 1.0 then F38 := 1.0;
    V13;
  end;
end;
end.