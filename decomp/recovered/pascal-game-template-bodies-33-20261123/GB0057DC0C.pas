unit GB0057DC0C;
interface
type
TV0057DC0C = class;
TW0057DC0C_1 = class;
TW0057DC0C_2 = class;
TW0057DC0C_3 = class;
TW0057DC0C_4 = class;
TV0057DC0C = class(TObject)
  F4: TW0057DC0C_1;
  F8: Integer;
  Pad0: array[0..19] of Byte;
  F20: TW0057DC0C_2;
  procedure sub_0057DC0C;
end;
TW0057DC0C_1 = class(TObject)
  function dep_0086C8C4: Integer;
end;
TW0057DC0C_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0057DC0C_4;
end;
TW0057DC0C_3 = class(TObject)
  Pad0: array[0..30] of Byte;
  F23: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
end;
TW0057DC0C_4 = class(TObject)
  function dep_004EF158: TW0057DC0C_3;
end;
function dep_004F20B4(P0: Integer; P1: Integer): Integer;
implementation
function TW0057DC0C_1.dep_0086C8C4: Integer;
begin Result := 0; end;
procedure TW0057DC0C_3.V0;
begin end;
procedure TW0057DC0C_3.V1;
begin end;
procedure TW0057DC0C_3.V2;
begin end;
procedure TW0057DC0C_3.V3;
begin end;
procedure TW0057DC0C_3.V4;
begin end;
procedure TW0057DC0C_3.V5;
begin end;
function TW0057DC0C_4.dep_004EF158: TW0057DC0C_3;
begin Result := nil; end;
function dep_004F20B4(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure TV0057DC0C.sub_0057DC0C;
var L0: TW0057DC0C_2;
begin
  if F20 = nil then begin
F20 := TW0057DC0C_2(dep_004F20B4(F4.dep_0086C8C4, F8));
end;
  L0 := F20;
  if L0 = nil then Exit;
  if L0.F18.dep_004EF158.F23 then Exit;
  F20.F18.dep_004EF158.V5;
end;
end.
