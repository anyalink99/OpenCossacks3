unit GB005F60B8;
interface
type
TW005F60B8_0 = class;
TW005F60B8_1 = class;
TV005F60B8 = class;
TW005F60B8_3 = class;
TW005F60B8_4 = class;
TW005F60B8_5 = class;
TW005F60B8_6 = class;
TW005F60B8_7 = class;
TW005F60B8_8 = class;
TW005F60B8_0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW005F60B8_1;
end;
TW005F60B8_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW005F60B8_4;
end;
TV005F60B8 = class(TObject)
  Pad0: array[0..611] of Byte;
  F268: TW005F60B8_0;
  F26C: TW005F60B8_5;
  procedure dep_0086C7F0;
  procedure sub_005F60B8;
end;
TW005F60B8_3 = class(TObject)
  Pad0: array[0..30] of Byte;
  F23: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
end;
TW005F60B8_4 = class(TObject)
  function dep_004EF158: TW005F60B8_3;
end;
TW005F60B8_5 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW005F60B8_6;
end;
TW005F60B8_6 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW005F60B8_8;
end;
TW005F60B8_7 = class(TObject)
  Pad0: array[0..30] of Byte;
  F23: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
end;
TW005F60B8_8 = class(TObject)
  function dep_004EF158: TW005F60B8_7;
end;
implementation
procedure TV005F60B8.dep_0086C7F0;
begin end;
procedure TW005F60B8_3.V0;
begin end;
procedure TW005F60B8_3.V1;
begin end;
procedure TW005F60B8_3.V2;
begin end;
procedure TW005F60B8_3.V3;
begin end;
procedure TW005F60B8_3.V4;
begin end;
procedure TW005F60B8_3.V5;
begin end;
function TW005F60B8_4.dep_004EF158: TW005F60B8_3;
begin Result := nil; end;
procedure TW005F60B8_7.V0;
begin end;
procedure TW005F60B8_7.V1;
begin end;
procedure TW005F60B8_7.V2;
begin end;
procedure TW005F60B8_7.V3;
begin end;
procedure TW005F60B8_7.V4;
begin end;
procedure TW005F60B8_7.V5;
begin end;
function TW005F60B8_8.dep_004EF158: TW005F60B8_7;
begin Result := nil; end;
procedure TV005F60B8.sub_005F60B8;
var L0: TW005F60B8_1; L1: TW005F60B8_6;
begin
  L0 := F268.F44;
  if (L0 <> nil) and (not L0.F18.dep_004EF158.F23) then begin
F268.F44.F18.dep_004EF158.V5;
end;
  L1 := F26C.F44;
  if (L1 <> nil) and (not L1.F18.dep_004EF158.F23) then begin
F26C.F44.F18.dep_004EF158.V5;
end;
  dep_0086C7F0;
end;
end.
