unit GB004A9D04;
interface
type
TV = record X, Y, Z: Single end;
TVA = array[0..1000] of TV;
PVA = ^TVA;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  Pad: array[0..$24-$14-1] of Byte;
  F24: PVA;
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40(N: Integer); virtual;
  function sub_004A9D04(AX, AY, AZ: Single): Integer;
end;
implementation
procedure TX.V0; begin end;
procedure TX.V4; begin end;
procedure TX.V8; begin end;
procedure TX.VC; begin end;
procedure TX.V10; begin end;
procedure TX.V14; begin end;
procedure TX.V18; begin end;
procedure TX.V1C; begin end;
procedure TX.V20; begin end;
procedure TX.V24; begin end;
procedure TX.V28; begin end;
procedure TX.V2C; begin end;
procedure TX.V30; begin end;
procedure TX.V34; begin end;
procedure TX.V38; begin end;
procedure TX.V3C; begin end;
procedure TX.V40(N: Integer); begin end;
function TX.sub_004A9D04(AX, AY, AZ: Single): Integer;
begin
  Result := F8;
  Inc(F8);
  while FC < F8 do V40(FC + F10);
  with F24^[Result] do begin
    X := AX;
    Y := AY;
    Z := AZ;
  end;
end;
end.
