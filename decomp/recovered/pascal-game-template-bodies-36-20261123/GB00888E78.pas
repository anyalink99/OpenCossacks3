unit GB00888E78;
interface
type
TV00888E78 = class;
TW00888E78_1 = class;
TW00888E78_2 = class;
TV00888E78 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00888E78_2;
  procedure dep_0089D868(P0: TObject);
  procedure sub_00888E78(A: TW00888E78_1);
end;
TW00888E78_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW00888E78_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: TObject); virtual;
end;
implementation
procedure TV00888E78.dep_0089D868(P0: TObject);
begin end;
procedure TW00888E78_1.V0;
begin end;
procedure TW00888E78_1.V1;
begin end;
procedure TW00888E78_1.V2(P0: Integer);
begin end;
procedure TW00888E78_2.V0;
begin end;
procedure TW00888E78_2.V1;
begin end;
procedure TW00888E78_2.V2;
begin end;
procedure TW00888E78_2.V3;
begin end;
procedure TW00888E78_2.V4;
begin end;
procedure TW00888E78_2.V5;
begin end;
procedure TW00888E78_2.V6;
begin end;
procedure TW00888E78_2.V7;
begin end;
procedure TW00888E78_2.V8(P0: TObject);
begin end;
procedure TV00888E78.sub_00888E78(A: TW00888E78_1);
begin
  dep_0089D868(A);
  A.V2(0);
  FC.V8(A);
end;
end.
