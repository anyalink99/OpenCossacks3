unit GB004C02CC;
interface
type
TV004C02CC = class;
TW004C02CC_1 = class;
TV004C02CC = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: TW004C02CC_1;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V5(P0: Integer): Boolean; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  function V10: Boolean; virtual;
  procedure dep_004C0250;
  procedure sub_004C02CC(A: Integer);
end;
TW004C02CC_1 = class(TObject)
  function dep_00424DAC(P0: Integer): Integer;
  procedure dep_00424BA4(P0: Integer);
end;
implementation
procedure TV004C02CC.V0;
begin end;
procedure TV004C02CC.V1;
begin end;
procedure TV004C02CC.V2;
begin end;
procedure TV004C02CC.V3;
begin end;
procedure TV004C02CC.V4;
begin end;
function TV004C02CC.V5(P0: Integer): Boolean;
begin Result := False; end;
procedure TV004C02CC.V6;
begin end;
procedure TV004C02CC.V7;
begin end;
procedure TV004C02CC.V8;
begin end;
procedure TV004C02CC.V9;
begin end;
function TV004C02CC.V10: Boolean;
begin Result := False; end;
procedure TV004C02CC.dep_004C0250;
begin end;
function TW004C02CC_1.dep_00424DAC(P0: Integer): Integer;
begin Result := 0; end;
procedure TW004C02CC_1.dep_00424BA4(P0: Integer);
begin end;
procedure TV004C02CC.sub_004C02CC(A: Integer);
begin
  if not V10 then Exit;
  if F3C.dep_00424DAC(A) >= 0 then Exit;
  if not V5(A) then Exit;
  F3C.dep_00424BA4(A);
  dep_004C0250;
end;
end.
