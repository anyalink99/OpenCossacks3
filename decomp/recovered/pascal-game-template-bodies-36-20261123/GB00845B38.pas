unit GB00845B38;
interface
type
TV00845B38 = class;
TW00845B38_1 = class;
TV00845B38 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00845B38_1;
  procedure dep_00839488(P0: Integer);
  procedure sub_00845B38(A: Integer);
end;
TW00845B38_1 = class(TObject)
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
  procedure V10(P0: Integer); virtual;
end;
implementation
procedure TV00845B38.dep_00839488(P0: Integer);
begin end;
procedure TW00845B38_1.V0;
begin end;
procedure TW00845B38_1.V1;
begin end;
procedure TW00845B38_1.V2;
begin end;
procedure TW00845B38_1.V3;
begin end;
procedure TW00845B38_1.V4;
begin end;
procedure TW00845B38_1.V5;
begin end;
procedure TW00845B38_1.V6;
begin end;
procedure TW00845B38_1.V7;
begin end;
procedure TW00845B38_1.V8;
begin end;
procedure TW00845B38_1.V9;
begin end;
procedure TW00845B38_1.V10(P0: Integer);
begin end;
procedure TV00845B38.sub_00845B38(A: Integer);
begin
  if A = 0 then Exit;
  dep_00839488(A);
  FC.V10(A);
end;
end.
