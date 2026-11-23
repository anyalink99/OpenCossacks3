unit GB00509CA0;
interface
type
TW00509CA0_0 = class;
TV00509CA0 = class;
TW00509CA0_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV00509CA0 = class(TObject)
  Pad0: array[0..207] of Byte;
  FD4: TW00509CA0_0;
  procedure sub_00509CA0(A: Integer);
end;
implementation
procedure TW00509CA0_0.V0;
begin end;
procedure TW00509CA0_0.V1;
begin end;
procedure TW00509CA0_0.V2(P0: Integer);
begin end;
procedure TV00509CA0.sub_00509CA0(A: Integer);
begin
  FD4.V2(A);
end;
end.
