unit GB00593D14;
interface
type
TW00593D14_0 = class;
TW00593D14_0 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Byte;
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
procedure sub_00593D14(A: TW00593D14_0; B: Byte);
implementation
procedure TW00593D14_0.V0;
begin end;
procedure TW00593D14_0.V1;
begin end;
procedure TW00593D14_0.V2;
begin end;
procedure TW00593D14_0.V3;
begin end;
procedure TW00593D14_0.V4;
begin end;
procedure TW00593D14_0.V5;
begin end;
procedure TW00593D14_0.V6;
begin end;
procedure TW00593D14_0.V7;
begin end;
procedure TW00593D14_0.V8;
begin end;
procedure TW00593D14_0.V9;
begin end;
procedure TW00593D14_0.V10;
begin end;
procedure TW00593D14_0.V11;
begin end;
procedure TW00593D14_0.V12;
begin end;
procedure TW00593D14_0.V13;
begin end;
procedure sub_00593D14(A: TW00593D14_0; B: Byte);
begin
  if B = A.F40 then Exit;
  A.F40 := B;
  A.V13;
end;
end.
