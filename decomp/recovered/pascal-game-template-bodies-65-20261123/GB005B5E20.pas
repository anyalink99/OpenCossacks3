unit GB005B5E20;
interface
type
TV005B5E20 = class;
TW005B5E20_1 = class;
TW005B5E20_2 = class;
TV005B5E20 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005B5E20_2;
  Pad1: array[0..111] of Byte;
  F7C: TW005B5E20_1;
  F80: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: Byte); virtual;
  function dep_005B72C0: Boolean;
  procedure dep_005B58A4(P0: Integer);
  procedure sub_005B5E20;
end;
TW005B5E20_1 = class(TObject)

end;
TW005B5E20_2 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Double;
  Pad1: array[0..7] of Byte;
  F60: Double;
  Pad2: array[0..15] of Byte;
  F78: Double;
  procedure dep_005AD260;
end;
procedure dep_008CE250(P0: Boolean; P1: Integer);
implementation
procedure TV005B5E20.V0;
begin end;
procedure TV005B5E20.V1;
begin end;
procedure TV005B5E20.V2;
begin end;
procedure TV005B5E20.V3;
begin end;
procedure TV005B5E20.V4;
begin end;
procedure TV005B5E20.V5;
begin end;
procedure TV005B5E20.V6;
begin end;
procedure TV005B5E20.V7;
begin end;
procedure TV005B5E20.V8(P0: Byte);
begin end;
function TV005B5E20.dep_005B72C0: Boolean;
begin Result := False; end;
procedure TV005B5E20.dep_005B58A4(P0: Integer);
begin end;
procedure TW005B5E20_2.dep_005AD260;
begin end;
procedure dep_008CE250(P0: Boolean; P1: Integer);
begin end;
procedure TV005B5E20.sub_005B5E20;
begin
  if not dep_005B72C0 then Exit;
  dep_005B58A4(0);
  V8(10);
  dep_008CE250((F7C <> nil), 0);
  F7C.Free;
  F7C := nil;
  F8.dep_005AD260;
  F8.F50 := 0;
  F8.F60 := 0;
  F8.F78 := 0;
  F80 := 0;
end;
end.
