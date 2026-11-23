unit GB00842060;
interface
type
TW00842060_0 = class;
TV00842060 = class;
TW00842060_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV00842060 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..7] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  procedure dep_00839488(P0: TObject);
  procedure sub_00842060(A: TW00842060_0);
end;
implementation
procedure TW00842060_0.V0;
begin end;
procedure TW00842060_0.V1;
begin end;
procedure TW00842060_0.V2;
begin end;
procedure TW00842060_0.V3;
begin end;
procedure TW00842060_0.V4(var P0; P1: Integer);
begin end;
procedure TV00842060.dep_00839488(P0: TObject);
begin end;
procedure TV00842060.sub_00842060(A: TW00842060_0);
begin
  if A = nil then Exit;
  dep_00839488(A);
  A.V4(FC, 12);
  A.V4(F18, 1);
  A.V4(F1C, 4);
  A.V4(F20, 4);
  A.V4(F24, 4);
end;
end.
