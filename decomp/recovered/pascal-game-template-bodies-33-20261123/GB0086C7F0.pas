unit GB0086C7F0;
interface
type
TW0086C7F0_0 = class;
TW0086C7F0_1 = class;
TV0086C7F0 = class;
TW0086C7F0_3 = class;
TW0086C7F0_4 = class;
TW0086C7F0_0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW0086C7F0_1;
end;
TW0086C7F0_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0086C7F0_4;
end;
TV0086C7F0 = class(TObject)
  Pad0: array[0..523] of Byte;
  F210: TW0086C7F0_0;
  procedure dep_00869ACC;
  procedure sub_0086C7F0;
end;
TW0086C7F0_3 = class(TObject)
  Pad0: array[0..30] of Byte;
  F23: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
end;
TW0086C7F0_4 = class(TObject)
  function dep_004EF158: TW0086C7F0_3;
end;
implementation
procedure TV0086C7F0.dep_00869ACC;
begin end;
procedure TW0086C7F0_3.V0;
begin end;
procedure TW0086C7F0_3.V1;
begin end;
procedure TW0086C7F0_3.V2;
begin end;
procedure TW0086C7F0_3.V3;
begin end;
procedure TW0086C7F0_3.V4;
begin end;
procedure TW0086C7F0_3.V5;
begin end;
function TW0086C7F0_4.dep_004EF158: TW0086C7F0_3;
begin Result := nil; end;
procedure TV0086C7F0.sub_0086C7F0;
var L0: TW0086C7F0_1;
begin
  L0 := F210.F44;
  if (L0 <> nil) and (not L0.F18.dep_004EF158.F23) then begin
F210.F44.F18.dep_004EF158.V5;
end;
  dep_00869ACC;
end;
end.
