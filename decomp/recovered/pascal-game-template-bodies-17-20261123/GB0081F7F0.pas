unit GB0081F7F0;
interface
type
TW0081F7F0_0 = class;
TV0081F7F0 = class;
TW0081F7F0_2 = class;
TW0081F7F0_0 = class(TObject)
  Pad0: array[0..335] of Byte;
  F154: Integer;
end;
TV0081F7F0 = class(TObject)
  F4: TW0081F7F0_0;
  Pad0: array[0..3] of Byte;
  FC: TW0081F7F0_2;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  procedure sub_0081F7F0(A: Integer);
end;
TW0081F7F0_2 = class(TObject)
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
  procedure V12(P0: Integer); virtual;
end;
implementation
procedure TW0081F7F0_2.V0;
begin end;
procedure TW0081F7F0_2.V1;
begin end;
procedure TW0081F7F0_2.V2;
begin end;
procedure TW0081F7F0_2.V3;
begin end;
procedure TW0081F7F0_2.V4;
begin end;
procedure TW0081F7F0_2.V5;
begin end;
procedure TW0081F7F0_2.V6;
begin end;
procedure TW0081F7F0_2.V7;
begin end;
procedure TW0081F7F0_2.V8;
begin end;
procedure TW0081F7F0_2.V9;
begin end;
procedure TW0081F7F0_2.V10;
begin end;
procedure TW0081F7F0_2.V11;
begin end;
procedure TW0081F7F0_2.V12(P0: Integer);
begin end;
procedure TV0081F7F0.sub_0081F7F0(A: Integer);
begin
  if F4.F154 = F14 then Exit;
  FC.V12(A);
  F14 := F4.F154;
end;
end.
