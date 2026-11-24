unit GB004EA268I0;
interface
type
TV004EA268 = class;
TW004EA268_1 = class;
TV004EA268 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW004EA268_1;
  procedure sub_004EA268(A: Integer);
end;
TW004EA268_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9(P0: Integer); virtual;
end;
implementation
procedure TW004EA268_1.V0;
begin end;
procedure TW004EA268_1.V1;
begin end;
procedure TW004EA268_1.V2;
begin end;
procedure TW004EA268_1.V3;
begin end;
procedure TW004EA268_1.V4;
begin end;
procedure TW004EA268_1.V5;
begin end;
procedure TW004EA268_1.V6;
begin end;
procedure TW004EA268_1.V7;
begin end;
procedure TW004EA268_1.V8;
begin end;
procedure TW004EA268_1.V9(P0: Integer);
begin end;
procedure TV004EA268.sub_004EA268(A: Integer);
begin
  if (F28) = nil then Exit;
  (F28).V9(A);
end;
end.
