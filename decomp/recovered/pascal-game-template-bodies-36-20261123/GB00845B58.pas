unit GB00845B58;
interface
type
TV00845B58 = class;
TW00845B58_1 = class;
TV00845B58 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00845B58_1;
  procedure dep_008394B8(P0: Integer);
  procedure sub_00845B58(A: Integer);
end;
TW00845B58_1 = class(TObject)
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
  procedure V11(P0: Integer); virtual;
end;
implementation
procedure TV00845B58.dep_008394B8(P0: Integer);
begin end;
procedure TW00845B58_1.V0;
begin end;
procedure TW00845B58_1.V1;
begin end;
procedure TW00845B58_1.V2;
begin end;
procedure TW00845B58_1.V3;
begin end;
procedure TW00845B58_1.V4;
begin end;
procedure TW00845B58_1.V5;
begin end;
procedure TW00845B58_1.V6;
begin end;
procedure TW00845B58_1.V7;
begin end;
procedure TW00845B58_1.V8;
begin end;
procedure TW00845B58_1.V9;
begin end;
procedure TW00845B58_1.V10;
begin end;
procedure TW00845B58_1.V11(P0: Integer);
begin end;
procedure TV00845B58.sub_00845B58(A: Integer);
begin
  if A = 0 then Exit;
  dep_008394B8(A);
  FC.V11(A);
end;
end.
