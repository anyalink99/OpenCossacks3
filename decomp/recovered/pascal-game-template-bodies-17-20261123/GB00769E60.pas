unit GB00769E60;
interface
type
TV00769E60 = class;
TV00769E60 = class(TObject)
  Pad0: array[0..643] of Byte;
  F288: Integer;
  Pad1: array[0..0] of Byte;
  F28D: Boolean;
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
  procedure V14(P0: Integer); virtual;
  procedure sub_00769E60;
end;
implementation
procedure TV00769E60.V0;
begin end;
procedure TV00769E60.V1;
begin end;
procedure TV00769E60.V2;
begin end;
procedure TV00769E60.V3;
begin end;
procedure TV00769E60.V4;
begin end;
procedure TV00769E60.V5;
begin end;
procedure TV00769E60.V6;
begin end;
procedure TV00769E60.V7;
begin end;
procedure TV00769E60.V8;
begin end;
procedure TV00769E60.V9;
begin end;
procedure TV00769E60.V10;
begin end;
procedure TV00769E60.V11;
begin end;
procedure TV00769E60.V12;
begin end;
procedure TV00769E60.V13;
begin end;
procedure TV00769E60.V14(P0: Integer);
begin end;
procedure TV00769E60.sub_00769E60;
begin
  if not F28D then Exit;
  F288 := (F288 - 1);
  if F288 > 0 then Exit;
  V14(0);
  F288 := 0;
end;
end.
