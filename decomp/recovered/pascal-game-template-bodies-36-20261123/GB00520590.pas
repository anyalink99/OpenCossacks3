unit GB00520590;
interface
type
TV00520590 = class;
TW00520590_1 = class;
TV00520590 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..6] of Byte;
  F18: TW00520590_1;
  procedure dep_0051FBA8;
  procedure sub_00520590;
end;
TW00520590_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
end;
implementation
procedure TV00520590.dep_0051FBA8;
begin end;
procedure TW00520590_1.V0;
begin end;
procedure TW00520590_1.V1;
begin end;
procedure TW00520590_1.V2;
begin end;
procedure TW00520590_1.V3;
begin end;
procedure TW00520590_1.V4;
begin end;
procedure TW00520590_1.V5;
begin end;
procedure TW00520590_1.V6;
begin end;
procedure TW00520590_1.V7;
begin end;
procedure TW00520590_1.V8;
begin end;
procedure TV00520590.sub_00520590;
begin
  if (F10 and 4) <> 0 then Exit;
  dep_0051FBA8;
  if F18 = nil then Exit;
  F18.V8;
end;
end.
