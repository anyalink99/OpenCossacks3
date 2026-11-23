unit GB00858B44;
interface
type
TV00858B44 = class;
TW00858B44_1 = class;
TV00858B44 = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure sub_00858B44(A: TW00858B44_1);
end;
TW00858B44_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
implementation
procedure TW00858B44_1.V0;
begin end;
procedure TW00858B44_1.V1;
begin end;
procedure TW00858B44_1.V2;
begin end;
procedure TW00858B44_1.V3;
begin end;
procedure TW00858B44_1.V4(var P0; P1: Integer);
begin end;
procedure TV00858B44.sub_00858B44(A: TW00858B44_1);
begin
  if Pointer(A) = nil then Exit;
  A.V4(F4, 4);
  A.V4(F8, 64);
end;
end.
